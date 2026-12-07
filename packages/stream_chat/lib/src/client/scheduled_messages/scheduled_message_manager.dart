import 'dart:async';

import 'package:clock/clock.dart';
import 'package:stream_core/stream_core.dart'
    show
        Failure,
        InFlightCache,
        PatternMatching,
        Result,
        StreamClientException,
        StreamException,
        StreamLogger,
        StreamNetworkException,
        Success;

import '../../core/error/stream_chat_exception.dart';
import '../../core/models/attachment_file.dart';
import '../../core/models/channel_state.dart';
import '../../core/models/events/chat_event.dart';
import '../../core/models/events/connection_events.dart';
import '../../core/models/message.dart';
import '../../core/models/request/scheduled_messages_query.dart';
import '../../core/models/response/delete_scheduled_message_response.dart';
import '../../core/models/response/query_scheduled_messages_response.dart';
import '../../core/models/response/schedule_message_response.dart';
import '../../core/models/response/send_scheduled_message_now_response.dart';
import '../../core/models/response/update_scheduled_message_response.dart';
import '../../core/models/scheduled_message.dart';
import '../../core/util/scheduled_message_rules.dart';
import '../../event_type.dart';
import '../../repository/scheduled_messages_repository.dart';
import '../attachment/attachment_uploader.dart';
import '../attachment/message_attachment_uploader.dart';
import '../attachment/scheduled_message_attachment_uploader.dart';
import '../client.dart';
import 'scheduled_message_event_handler.dart';
import 'scheduled_message_list_state.dart';

// What scheduling a message answered with, and the message sent, with its
// attachments uploaded.
typedef _Scheduling = ({ScheduleMessageResponse response, Message sent});

// The scheduled copy a message scheduled again resolves to, and the message
// sent, with its attachments uploaded.
typedef _ScheduledAgain = ({ScheduledMessage scheduled, Message sent});

/// The runner of the current user's scheduled message requests.
///
/// Its requests update its [state] as they go, and the scheduled message
/// events the server sends update it too.
class ScheduledMessageManager {
  /// Creates a manager for the scheduled messages of `client`, requested
  /// through `repository`.
  ScheduledMessageManager(this._client, this._repository) {
    _eventsSubscription = _client.eventStream.listen(_onEvent);
  }

  static const _pageSize = 100;

  final StreamChatClient _client;
  final ScheduledMessagesRepository _repository;
  static const _logger = StreamLogger('SCh:ScheduledMessages');

  final _stateNotifier = ScheduledMessageListStateNotifier();
  late final _eventHandler = ScheduledMessageEventHandler(state: _stateNotifier);
  late final StreamSubscription<ChatEvent> _eventsSubscription;

  // The load of the complete list, shared while it runs.
  var _loadCache = InFlightCache<String, Result<ScheduledMessageListState>>();

  // Whether the complete list was loaded when the connection was lost.
  var _wasLoadedBeforeConnectionLost = false;

  // Bumped by clear(), so a request that completes afterwards writes nothing.
  var _generation = 0;

  // The attachment uploaders, one per channel cid.
  final _uploaders = <String, ChannelAttachmentUploader>{};

  // The attachment upload of each scheduled message waiting for it.
  final _uploads = <String, MessageAttachmentsUpload>{};

  /// The scheduled messages, and whether the complete list is loaded.
  ScheduledMessageListState get state => _stateNotifier.state;

  /// The [state], emitted on listen and again each time it changes.
  Stream<ScheduledMessageListState> get stream => _stateNotifier.stream;

  /// Forgets the scheduled messages.
  ///
  /// Used when the user disconnects.
  void clear() {
    _generation++;
    for (final upload in _uploads.values) {
      upload.cancel();
    }
    _uploads.clear();
    _loadCache = InFlightCache<String, Result<ScheduledMessageListState>>();
    _wasLoadedBeforeConnectionLost = false;
    _stateNotifier.clear();
  }

  /// Stops following the events and updating the [state].
  Future<void> dispose() async {
    await _eventsSubscription.cancel();
    await _stateNotifier.dispose();
  }

  /// Replaces the scheduled messages of each channel in [channelStates] with
  /// its [ChannelState.scheduledMessages].
  ///
  /// A channel whose state has none is left as it is. The ones still being
  /// scheduled, or whose request failed, are kept.
  void onChannelsQueried(List<ChannelState> channelStates) {
    final channels = <ChannelScheduledMessages>[];
    for (final channelState in channelStates) {
      final cid = channelState.channel?.cid;
      final scheduledMessages = channelState.scheduledMessages;
      if (cid == null || scheduledMessages == null) continue;

      channels.add((cid: cid, scheduledMessages: scheduledMessages));
    }

    if (channels.isEmpty) return;
    _stateNotifier.onChannelsQueried(channels);
  }

  void _onEvent(ChatEvent event) {
    _eventHandler.handleEvent(event);

    if (event case ConnectionChangedEvent(online: false)) {
      _onConnectionLost();
    }

    if (event case ConnectionRecoveredEvent()) {
      _onConnectionRecovered().ignore();
    }
  }

  // Changes may be missed while the connection is down.
  void _onConnectionLost() {
    _wasLoadedBeforeConnectionLost |= state.hasLoadedAll;
    _stateNotifier.onConnectionLost();
  }

  Future<void> _onConnectionRecovered() async {
    if (!_wasLoadedBeforeConnectionLost) return;

    final result = await loadMessages();
    switch (result) {
      case Success():
        _wasLoadedBeforeConnectionLost = false;
      case Failure(:final error, :final stackTrace):
        _logger.w(() => 'Failed to reload the scheduled messages', error: error, stackTrace: stackTrace);
    }
  }

  /// {@template scheduledMessages.query}
  /// Queries one page of the current user's scheduled messages.
  ///
  /// Adds the page [query] picks to the list, without removing any.
  ///
  /// Returns a failure if the request fails.
  /// {@endtemplate}
  Future<Result<QueryScheduledMessagesResponse>> queryMessages(ScheduledMessagesQuery query) {
    return _run(() => _queryMessages(query), failureMessage: 'Failed to query the scheduled messages');
  }

  Future<Result<QueryScheduledMessagesResponse>> _queryMessages(ScheduledMessagesQuery query) async {
    final generation = _generation;
    final result = await _repository.queryScheduledMessages(query);

    return result.onSuccess((response) {
      if (_isCurrent(generation)) _stateNotifier.onQueried(response.scheduledMessages);
    });
  }

  /// {@template scheduledMessages.load}
  /// Loads all of the current user's scheduled messages.
  ///
  /// The list then holds all of them, and
  /// [ScheduledMessageListState.hasLoadedAll] is true. Succeeds with the list's
  /// state. Calling this again while it runs returns the same result.
  ///
  /// Returns a failure if a request fails; the ones loaded before it stay
  /// listed.
  /// {@endtemplate}
  Future<Result<ScheduledMessageListState>> loadMessages() {
    return _run(_loadMessages, failureMessage: 'Failed to load the scheduled messages');
  }

  Future<Result<ScheduledMessageListState>> _loadMessages() {
    return _loadCache.run('all', () async {
      final generation = _generation;
      final loaded = <ScheduledMessage>[];

      String? next;
      do {
        final page = await _queryMessages(ScheduledMessagesQuery(limit: _pageSize, next: next));
        switch (page) {
          case Success(data: final response):
            loaded.addAll(response.scheduledMessages);
            next = response.next;
          case final Failure failure:
            return failure;
        }
      } while (next != null && next.isNotEmpty && _isCurrent(generation));

      if (_isCurrent(generation)) {
        _stateNotifier.onLoaded(loaded);
      }

      return Result.success(state);
    });
  }

  /// {@template scheduledMessages.schedule}
  /// Schedules [message] to be sent at [scheduledAt].
  ///
  /// It goes to the channel [channelId] of [channelType], and is listed right
  /// away. If the request fails in a way that can be retried, it stays listed
  /// as failed. If [scheduledAt] has passed by then, it is sent right away and
  /// [ScheduleMessageResponse.scheduledMessage] is null.
  ///
  /// Its attachments not uploaded yet are uploaded first, and the listed
  /// message carries their progress. If one fails, the message stays listed as
  /// failed, with that attachment's [Attachment.uploadState] failed.
  ///
  /// Returns a failure if the request fails, if an attachment fails to
  /// upload, or if its upload is stopped, such as by deleting the message. The
  /// failure is a [ScheduledMessageRefusedError] if it can't be scheduled in
  /// that channel or sending it right away is refused.
  ///
  /// Throws an [ArgumentError] if [scheduledAt] isn't in the future, and a
  /// [StateError] if no user is connected.
  /// {@endtemplate}
  Future<Result<ScheduleMessageResponse>> scheduleMessage(
    Message message,
    String channelId,
    String channelType, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) {
    return _run(
      () => _scheduleMessage(
        message,
        channelId,
        channelType,
        scheduledAt: scheduledAt,
        skipPush: skipPush,
        skipEnrichUrl: skipEnrichUrl,
      ),
      failureMessage: 'Failed to schedule the message',
    );
  }

  Future<Result<ScheduleMessageResponse>> _scheduleMessage(
    Message message,
    String channelId,
    String channelType, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    if (!scheduledAt.isAfter(clock.now())) {
      throw ArgumentError.value(
        scheduledAt,
        'scheduledAt',
        'Must be in the future. To send the message now, use sendMessage.',
      );
    }

    final scheduling = await _schedule(
      message,
      channelId,
      channelType,
      scheduledAt: scheduledAt,
      skipPush: skipPush,
      skipEnrichUrl: skipEnrichUrl,
    );

    return scheduling.map((it) => it.response);
  }

  /// {@template scheduledMessages.update}
  /// Edits the scheduled message [id].
  ///
  /// Replaces its message with [message] and, if given, moves it to
  /// [scheduledAt]. The edit is listed right away and saved once its
  /// attachments not uploaded yet are uploaded. One whose scheduling failed is
  /// scheduled again with the edit.
  ///
  /// If an upload or the save fails, the edit stays listed as failed.
  ///
  /// Returns a failure if the request fails, such as with
  /// [ScheduledMessageErrorReason.scheduledAtTooSoon] for a time that isn't in
  /// the future, or if an attachment fails to upload or its upload is stopped.
  /// The failure is a [ScheduledMessageRefusedError] if the edit can't be
  /// scheduled, or once sending the message failed.
  ///
  /// Throws an [ArgumentError] if [id] isn't listed and an attachment of
  /// [message] isn't uploaded, and a [StateError] while it is still being
  /// scheduled or its attachments upload.
  /// {@endtemplate}
  Future<Result<UpdateScheduledMessageResponse>> updateMessage(
    String id,
    Message message, {
    DateTime? scheduledAt,
  }) {
    return _run(
      () => _updateMessage(id, message, scheduledAt: scheduledAt),
      failureMessage: 'Failed to update the scheduled message',
    );
  }

  Future<Result<UpdateScheduledMessageResponse>> _updateMessage(
    String id,
    Message message, {
    DateTime? scheduledAt,
  }) async {
    Future<Result<UpdateScheduledMessageResponse>> request(Message message) {
      return _repository.updateScheduledMessage(id, message: message, scheduledAt: scheduledAt);
    }

    final scheduledMessage = _listed(id);
    if (scheduledMessage == null) {
      // Unlisted, so there is no channel to upload its attachments to.
      if (message.hasPendingAttachments) {
        throw ArgumentError.value(message, 'message', 'Attachments must be uploaded before updating');
      }

      return _updateUnlisted(() => request(message));
    }

    if (_changeRefusal(scheduledMessage) case final refusal?) return Result.failure(refusal);
    _refuseWhileUploading(scheduledMessage);

    if (scheduledMessage.isSchedulingFailed) {
      final time = scheduledAt ?? scheduledMessage.scheduledAt;
      if (_timePassedRefusal(time) case final refusal?) return Result.failure(refusal);

      final again = await _scheduleAgain(scheduledMessage, message: message, scheduledAt: scheduledAt);
      return again.flatMapAsync((it) async {
        final (:scheduled, :sent) = it;
        if (scheduled.status == .sent || _listed(id) == null) {
          return Result.success(UpdateScheduledMessageResponse(duration: '0ms', scheduledMessage: scheduled));
        }

        // Its attachments were uploaded to schedule it.
        final edited = scheduled.copyWith(message: sent, scheduledAt: scheduledAt);
        return _saveChange(scheduled, edited, request);
      });
    }

    if (_unschedulableRefusal(scheduledMessage.cid, message) case final refusal?) return Result.failure(refusal);

    final edited = scheduledMessage.copyWith(message: message, scheduledAt: scheduledAt);
    return _saveChange(scheduledMessage, edited, request);
  }

  /// {@template scheduledMessages.reschedule}
  /// Moves the scheduled message [id] to [scheduledAt].
  ///
  /// It is listed at its new time right away, and stays listed with a
  /// [ScheduledMessageUpdatingFailed] if saving the move fails. An edit that
  /// failed to save is saved with it.
  ///
  /// Returns a failure if the request fails, such as with
  /// [ScheduledMessageErrorReason.scheduledAtTooSoon] for a time that isn't in
  /// the future. The failure is a [ScheduledMessageRefusedError] if it can't be
  /// scheduled, or once sending it failed.
  ///
  /// Throws a [StateError] while it is still being scheduled or its
  /// attachments upload.
  /// {@endtemplate}
  Future<Result<UpdateScheduledMessageResponse>> rescheduleMessage(
    String id, {
    required DateTime scheduledAt,
  }) {
    return _run(
      () => _rescheduleMessage(id, scheduledAt: scheduledAt),
      failureMessage: 'Failed to reschedule the scheduled message',
    );
  }

  Future<Result<UpdateScheduledMessageResponse>> _rescheduleMessage(
    String id, {
    required DateTime scheduledAt,
  }) async {
    Future<Result<UpdateScheduledMessageResponse>> request() {
      return _repository.updateScheduledMessage(id, scheduledAt: scheduledAt);
    }

    final scheduledMessage = _listed(id);
    if (scheduledMessage == null) return _updateUnlisted(request);
    if (_changeRefusal(scheduledMessage) case final refusal?) return Result.failure(refusal);
    _refuseWhileUploading(scheduledMessage);

    if (scheduledMessage.isSchedulingFailed) {
      if (_timePassedRefusal(scheduledAt) case final refusal?) return Result.failure(refusal);

      final again = await _scheduleAgain(scheduledMessage, scheduledAt: scheduledAt);
      return again.flatMapAsync((it) async {
        final scheduled = it.scheduled;
        if (scheduled.status == .sent || _listed(id) == null) {
          return Result.success(UpdateScheduledMessageResponse(duration: '0ms', scheduledMessage: scheduled));
        }

        return _saveChange(scheduled, scheduled.copyWith(scheduledAt: scheduledAt), (_) => request());
      });
    }

    if (scheduledMessage.isUpdatingFailed) {
      return _updateMessage(id, scheduledMessage.message, scheduledAt: scheduledAt);
    }

    final isMoved = !scheduledAt.isAtSameMomentAs(scheduledMessage.scheduledAt);
    if (isMoved) {
      final refusal = _unschedulableRefusal(scheduledMessage.cid, scheduledMessage.message);
      if (refusal != null) return Result.failure(refusal);
    }

    final moved = scheduledMessage.copyWith(scheduledAt: scheduledAt);
    return _saveChange(scheduledMessage, moved, (_) => request());
  }

  /// {@template scheduledMessages.sendNow}
  /// Sends the scheduled message [id] right away.
  ///
  /// It is listed as [ScheduledMessageStatus.preparingToSchedule] until the
  /// request completes, and as it was if the request fails. One whose edit
  /// failed is sent as last saved, and one whose scheduling failed is
  /// scheduled first. An [EventType.scheduledMessageSent] event follows once
  /// it has been sent.
  ///
  /// Returns a failure if the request fails. The failure is a
  /// [ScheduledMessageRefusedError] if it quotes a deleted message or sending
  /// it already failed.
  ///
  /// Throws a [StateError] while it is still being scheduled or its
  /// attachments upload.
  /// {@endtemplate}
  Future<Result<SendScheduledMessageNowResponse>> sendMessageNow(String id) {
    return _run(() => _sendMessageNow(id), failureMessage: 'Failed to send the scheduled message now');
  }

  Future<Result<SendScheduledMessageNowResponse>> _sendMessageNow(String id) async {
    final scheduledMessage = _listed(id);
    if (scheduledMessage == null) return _repository.sendScheduledMessageNow(id);
    if (_changeRefusal(scheduledMessage) case final refusal?) return Result.failure(refusal);
    _refuseWhileUploading(scheduledMessage);

    if (!scheduledMessage.isSchedulingFailed) return _sendNow(scheduledMessage);

    final again = await _scheduleAgain(scheduledMessage);
    return again.flatMapAsync((it) async {
      final scheduled = it.scheduled;
      if (scheduled.status == .sent || _listed(id) == null) {
        return Result.success(SendScheduledMessageNowResponse(duration: '0ms', scheduledMessage: scheduled));
      }

      return _sendNow(scheduled);
    });
  }

  /// {@template scheduledMessages.delete}
  /// Deletes the scheduled message [id] before it is sent.
  ///
  /// It stops being listed right away, and is listed again if the request
  /// fails, unless it no longer exists. One still being scheduled is deleted
  /// once scheduling it ends. One whose scheduling failed is only removed from
  /// the list; a later load lists it again if it was scheduled after all.
  /// Returns it with the status it had when it was deleted.
  ///
  /// Its attachment uploads are canceled.
  ///
  /// Returns a failure if the request fails, including when it no longer
  /// exists or was already sent.
  /// {@endtemplate}
  Future<Result<DeleteScheduledMessageResponse>> deleteMessage(String id) {
    return _run(() => _deleteMessage(id), failureMessage: 'Failed to delete the scheduled message');
  }

  Future<Result<DeleteScheduledMessageResponse>> _deleteMessage(String id) async {
    final scheduledMessage = _listed(id);
    if (scheduledMessage == null) return _repository.deleteScheduledMessage(id);

    final generation = _generation;
    final canceled = scheduledMessage.asCanceled();
    _remove(scheduledMessage.id, generation);
    final wasUploading = _cancelUploads(id);

    // One being scheduled is deleted once scheduling it ends, and one whose
    // scheduling failed only leaves the list.
    if (scheduledMessage.isNotScheduledYet) {
      return Result.success(DeleteScheduledMessageResponse(duration: '0ms', scheduledMessage: canceled));
    }

    // An edit stopped mid-upload is relisted as failed, to resend or delete.
    ScheduledMessage relisted(Object _) {
      if (!wasUploading) return scheduledMessage;

      return scheduledMessage.copyWith(
        message: scheduledMessage.message.withPendingAttachmentsFailed(),
        status: .failed,
        failure: const ScheduledMessageFailure.updatingFailed(isRetriable: true),
        localUpdatedAt: clock.now(),
      );
    }

    return _request(
      scheduledMessage,
      generation,
      () => _repository.deleteScheduledMessage(id),
      relistOnFailure: relisted,
      relistIfUnlisted: true,
    );
  }

  /// {@template scheduledMessages.resend}
  /// Makes the failed request of the scheduled message [id] again.
  ///
  /// Schedules one whose scheduling failed, or saves the edit of one whose edit
  /// failed. Succeeds with the scheduled message, or with null when its time
  /// had passed and it was sent right away. One that is refused stays listed
  /// as failed.
  ///
  /// Its attachments that failed to upload are uploaded again.
  ///
  /// Returns a failure if the request fails or an attachment fails to upload
  /// again. The failure is a [ScheduledMessageRefusedError] if it is refused.
  ///
  /// Throws a [StateError] if [id] isn't listed with a failure that can be
  /// resent, or no user is connected.
  /// {@endtemplate}
  Future<Result<ScheduledMessage?>> resendMessage(String id) {
    return _run(() => _resendMessage(id), failureMessage: 'Failed to resend the scheduled message');
  }

  Future<Result<ScheduledMessage?>> _resendMessage(String id) async {
    final scheduledMessage = _listed(id);
    if (scheduledMessage == null) throw StateError('No scheduled message $id to resend.');

    if (scheduledMessage.isUpdatingFailed) {
      final result = await _updateMessage(
        id,
        scheduledMessage.message,
        scheduledAt: scheduledMessage.scheduledAt,
      );

      return result.map((it) => it.scheduledMessage);
    }

    if (!scheduledMessage.isSchedulingFailed) {
      throw StateError('Only a scheduled message whose request failed can be resent.');
    }

    final again = await _scheduleAgain(scheduledMessage);
    return again.map((it) => it.scheduled.status == .sent ? null : it.scheduled);
  }

  // Schedules [message] at [scheduledAt], which can have passed: it is then
  // sent right away. If it is refused, [restoreOnRefusal] is listed in its
  // place, if given.
  Future<Result<_Scheduling>> _schedule(
    Message message,
    String channelId,
    String channelType, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
    ScheduledMessage? restoreOnRefusal,
  }) async {
    final user = _client.state.currentUser;
    if (user == null) throw StateError('Connect a user before scheduling messages.');

    final cid = '$channelType:$channelId';
    if (_unschedulableRefusal(cid, message) case final refusal?) return Result.failure(refusal);

    final generation = _generation;

    final now = clock.now();
    var local = ScheduledMessage(
      cid: cid,
      user: user,
      message: message.withPendingAttachmentsPreparing(),
      scheduledAt: scheduledAt,
      status: .preparingToSchedule,
      localCreatedAt: now,
      localUpdatedAt: now,
    );

    // Stops the attachment upload of an earlier call for the message.
    _cancelUploads(local.id);
    _upsert(local, generation);

    // A list cleared by a disconnect doesn't mean it was deleted.
    bool wasDeletedMeanwhile() {
      if (!_isCurrent(generation)) return false;
      return _listed(local.id) == null;
    }

    if (local.message.hasPendingAttachments) {
      final upload = await _uploadAttachments(local, generation);
      switch (upload) {
        case final Failure failure:
          return failure;
        case Success(data: final result):
          local = local.copyWith(message: result.message);

          if (result is MessageAttachmentsUploadFailed) {
            final failed = local.copyWith(
              status: .failed,
              failure: const ScheduledMessageFailure.schedulingFailed(),
              localUpdatedAt: clock.now(),
            );

            _upsert(failed, generation);
            return const Result.failure(StreamClientException(message: 'Failed to upload one or more attachments'));
          }
      }
    }

    final result = await _repository.scheduleMessage(
      channelId,
      channelType,
      local.message,
      scheduledAt,
      skipPush: skipPush,
      skipEnrichUrl: skipEnrichUrl,
    );

    final Object error;
    final StackTrace? stackTrace;
    switch (result) {
      case Success(data: final response):
        if (response.scheduledMessage case final created?) {
          await _upsertUnlessDeleted(created, generation, wasDeletedMeanwhile: wasDeletedMeanwhile());
          return Result.success((response: response, sent: local.message));
        }

        // Its time had passed, so it was sent right away.
        if (response.message.type != MessageType.error) {
          _remove(local.id, generation);
          return Result.success((response: response, sent: local.message));
        }

        // Its time had passed, but sending it right away was refused, for
        // example in a frozen channel.
        error = ScheduledMessageRefusedError(
          .scheduledMessageSendRefused,
          response.message.text ?? 'Sending the message right away was refused',
        );
        stackTrace = null;
      case Failure(error: final failure, stackTrace: final failureStackTrace):
        error = failure;
        stackTrace = failureStackTrace;
    }

    return _failScheduling(
      local,
      error,
      stackTrace,
      generation,
      restoreOnRefusal: restoreOnRefusal,
      wasDeletedMeanwhile: wasDeletedMeanwhile,
    );
  }

  // Lists [local], whose scheduling failed with [error], as the error calls
  // for, and returns the failure.
  //
  // One sent or deleted, as found on a retry whose first attempt went through,
  // stops being listed. One that can't be retried is taken out of the list,
  // or [restoreOnRefusal] is listed in its place. Any other is listed as
  // failed, to retry.
  Future<Result<T>> _failScheduling<T>(
    ScheduledMessage local,
    Object error,
    StackTrace? stackTrace,
    int generation, {
    required ScheduledMessage? restoreOnRefusal,
    required bool Function() wasDeletedMeanwhile,
  }) async {
    final failure = Result<T>.failure(error, stackTrace);

    if (error is! StreamChatException) {
      _undoRefused(local, restoreOnRefusal, generation, wasDeletedMeanwhile: wasDeletedMeanwhile());
      return failure;
    }

    if (error.isGone || error.isMessageAlreadyExistsError) {
      _remove(local.id, generation);
      return failure;
    }

    if (!error.isRetriable) {
      _undoRefused(local, restoreOnRefusal, generation, wasDeletedMeanwhile: wasDeletedMeanwhile());
      return failure;
    }

    final failed = local.copyWith(
      status: .failed,
      failure: const ScheduledMessageFailure.schedulingFailed(),
      localUpdatedAt: clock.now(),
    );

    // It may have been stored all the same.
    await _upsertUnlessDeleted(failed, generation, wasDeletedMeanwhile: wasDeletedMeanwhile());
    return failure;
  }

  // Takes [local], refused, out of the list, or lists [restored] in its place,
  // unless [local] was deleted meanwhile.
  void _undoRefused(
    ScheduledMessage local,
    ScheduledMessage? restored,
    int generation, {
    required bool wasDeletedMeanwhile,
  }) {
    if (restored != null && !wasDeletedMeanwhile) {
      _upsert(restored, generation);
    } else {
      _remove(local.id, generation);
    }
  }

  // Lists [scheduledMessage], unless the user deleted it meanwhile and
  // deleting it again succeeds, so one still there can be deleted again.
  Future<void> _upsertUnlessDeleted(
    ScheduledMessage scheduledMessage,
    int generation, {
    required bool wasDeletedMeanwhile,
  }) async {
    if (wasDeletedMeanwhile && await _deleteOnServer(scheduledMessage.id)) return;
    _upsert(scheduledMessage, generation);
  }

  // Deletes the scheduled message [id], deleted while it was being scheduled,
  // and returns whether it is gone, including when it was already sent or
  // deleted.
  Future<bool> _deleteOnServer(String id) async {
    final result = await _repository.deleteScheduledMessage(id);
    switch (result) {
      case Success():
        return true;
      case Failure(:final error, :final stackTrace):
        final isGone = error is StreamChatException && error.isGone;
        if (!isGone) {
          _logger.w(() => 'Failed to delete the scheduled message $id', error: error, stackTrace: stackTrace);
        }
        return isGone;
    }
  }

  // Schedules [scheduledMessage], whose scheduling failed, again with its ID,
  // with [message] and at [scheduledAt], if given. Succeeds with the scheduled
  // copy, which can be the one an earlier attempt stored, without the change;
  // or it marked sent when its time had passed and it was sent right away.
  Future<Result<_ScheduledAgain>> _scheduleAgain(
    ScheduledMessage scheduledMessage, {
    Message? message,
    DateTime? scheduledAt,
  }) async {
    final [channelType, channelId] = scheduledMessage.cid.split(':');
    final scheduling = await _schedule(
      (message ?? scheduledMessage.message).copyWith(id: scheduledMessage.id),
      channelId,
      channelType,
      scheduledAt: scheduledAt ?? scheduledMessage.scheduledAt,
      restoreOnRefusal: scheduledMessage,
    );

    return scheduling.map(
      (it) => (scheduled: it.response.scheduledMessage ?? scheduledMessage.asSent(), sent: it.sent),
    );
  }

  // Lists [edited] as being saved while its attachments upload and [request]
  // saves it over [scheduledMessage], then the saved copy. If an upload or the
  // request fails, [edited] stays listed as failed, unless the message is
  // being sent or is gone.
  Future<Result<UpdateScheduledMessageResponse>> _saveChange(
    ScheduledMessage scheduledMessage,
    ScheduledMessage edited,
    Future<Result<UpdateScheduledMessageResponse>> Function(Message message) request,
  ) async {
    final generation = _generation;
    final preparing = edited.asPreparing();
    var saving = preparing.copyWith(message: preparing.message.withPendingAttachmentsPreparing());
    _upsert(saving, generation);

    if (saving.message.hasPendingAttachments) {
      final upload = await _uploadAttachments(saving, generation);
      switch (upload) {
        case final Failure failure:
          return failure;
        case Success(data: final result):
          saving = saving.copyWith(message: result.message);

          if (result is MessageAttachmentsUploadFailed) {
            final failed = saving.copyWith(
              status: .failed,
              failure: const ScheduledMessageFailure.updatingFailed(isRetriable: true),
              localUpdatedAt: clock.now(),
            );

            if (_listed(failed.id) != null) _upsert(failed, generation);
            return const Result.failure(StreamClientException(message: 'Failed to upload one or more attachments'));
          }
      }
    }

    final edit = saving;
    final result = await _request(
      scheduledMessage,
      generation,
      () => request(edit.message),
      relistOnFailure: (error) => edit.copyWith(
        status: .failed,
        failure: _updatingFailureOf(error),
      ),
    );

    return result.onSuccess((response) => _upsertAnswer(scheduledMessage, response.scheduledMessage, generation));
  }

  // Sends [scheduledMessage], which is scheduled, right away.
  Future<Result<SendScheduledMessageNowResponse>> _sendNow(ScheduledMessage scheduledMessage) async {
    final refusal = _deletedQuoteRefusal(scheduledMessage.cid, scheduledMessage.message);
    if (refusal != null) return Result.failure(refusal);

    final generation = _generation;
    _upsert(scheduledMessage.asPreparing(), generation);

    final result = await _request(
      scheduledMessage,
      generation,
      () => _repository.sendScheduledMessageNow(scheduledMessage.id),
      relistOnFailure: (_) => scheduledMessage.asLocallyNewer(),
    );

    return result.onSuccess((response) => _upsertAnswer(scheduledMessage, response.scheduledMessage, generation));
  }

  // Uploads the attachments of [scheduledMessage] not uploaded yet, with
  // their progress on it, and succeeds with how the upload ended.
  //
  // Fails with a canceled [StreamNetworkException] if [_cancelUploads] stops
  // them, even once they have finished.
  Future<Result<MessageAttachmentsUploadResult>> _uploadAttachments(
    ScheduledMessage scheduledMessage,
    int generation,
  ) async {
    // A message sent or deleted meanwhile stays out of the list.
    void onUpdated(ScheduledMessage updated) {
      if (_listed(updated.id) == null) return;
      _upsert(updated.asLocallyNewer(), generation);
    }

    final uploader = _uploaderFor(scheduledMessage.cid);
    final upload = uploader.uploadScheduledMessageAttachments(
      scheduledMessage,
      onUpdated: onUpdated,
    );

    final id = scheduledMessage.id;
    _uploads[id] = upload;
    final result = await upload.result;

    // Deleted, replaced or cleared while it waited.
    if (!identical(_uploads[id], upload)) {
      return const Result.failure(
        StreamNetworkException(message: 'The attachment uploads were canceled', isCancelled: true),
      );
    }
    _uploads.remove(id);

    return Result.success(result);
  }

  // Cancels the attachment uploads of the scheduled message [id], so what
  // waits for them fails.
  //
  // Returns whether it was waiting for them.
  bool _cancelUploads(String id) {
    final upload = _uploads.remove(id);
    upload?.cancel();
    return upload != null;
  }

  // Only deleting [scheduledMessage] is allowed while its attachments upload.
  void _refuseWhileUploading(ScheduledMessage scheduledMessage) {
    if (_uploads.containsKey(scheduledMessage.id)) {
      throw StateError(
        'The scheduled message ${scheduledMessage.id} is uploading attachments; it can only be deleted.',
      );
    }
  }

  // The uploader of attachments to the channel [cid].
  ChannelAttachmentUploader _uploaderFor(String cid) {
    return _uploaders.putIfAbsent(cid, () {
      final [channelType, channelId] = cid.split(':');
      return ChannelAttachmentUploader(
        client: _client,
        channelId: channelId,
        channelType: channelType,
      );
    });
  }

  // Makes [request] on [scheduledMessage]. If it fails, one found sent or gone
  // stops being listed. Otherwise, if it is still listed or [relistIfUnlisted]
  // is true, it is listed as [relistOnFailure] returns, or as it was when it
  // can no longer be changed.
  Future<Result<T>> _request<T>(
    ScheduledMessage scheduledMessage,
    int generation,
    Future<Result<T>> Function() request, {
    required ScheduledMessage Function(Object error) relistOnFailure,
    bool relistIfUnlisted = false,
  }) async {
    final result = await request();
    if (result case Failure(:final error)) {
      _relistAfterFailure(
        scheduledMessage,
        error,
        generation,
        relistOnFailure: relistOnFailure,
        relistIfUnlisted: relistIfUnlisted,
      );
    }

    return result;
  }

  // Lists [scheduledMessage] after a request on it failed with [error], as
  // [_request] describes.
  void _relistAfterFailure(
    ScheduledMessage scheduledMessage,
    Object error,
    int generation, {
    required ScheduledMessage Function(Object error) relistOnFailure,
    required bool relistIfUnlisted,
  }) {
    final apiError = error is StreamChatException ? error : null;
    if (apiError != null && apiError.isGone) {
      _remove(scheduledMessage.id, generation);
      return;
    }

    final isListed = _listed(scheduledMessage.id) != null;
    if (!isListed && !relistIfUnlisted) return;

    if (apiError == null || !apiError.isNotEditable) {
      _upsert(relistOnFailure(error), generation);
      return;
    }

    // One taken out of the list may be sent by now.
    if (isListed) {
      _upsert(scheduledMessage.asLocallyNewer(), generation);
    }
  }

  // Makes [request] to change a scheduled message that isn't listed, so
  // nothing is listed before it, then lists the copy it answers with.
  Future<Result<UpdateScheduledMessageResponse>> _updateUnlisted(
    Future<Result<UpdateScheduledMessageResponse>> Function() request,
  ) async {
    final generation = _generation;
    final result = await request();
    return result.onSuccess((response) => _upsert(response.scheduledMessage, generation));
  }

  // Why a change to [scheduledMessage] is refused, if it is: once sending it
  // failed, it can only be deleted.
  //
  // Throws a [StateError] while it is first scheduled, which ends by listing
  // the answer.
  static ScheduledMessageRefusedError? _changeRefusal(ScheduledMessage scheduledMessage) {
    if (scheduledMessage.isBeingScheduled) {
      throw StateError('The scheduled message ${scheduledMessage.id} is still being scheduled.');
    }

    if (scheduledMessage.failure is ScheduledMessageSendingFailed) {
      return const ScheduledMessageRefusedError(
        .scheduledMessageNotEditable,
        "A message that couldn't be sent can't be changed",
      );
    }

    return null;
  }

  // Why scheduling a failed message again at [scheduledAt] is refused, if it
  // is: once the time has passed, it would be sent right away.
  static ScheduledMessageRefusedError? _timePassedRefusal(DateTime scheduledAt) {
    if (scheduledAt.isAfter(clock.now())) return null;

    return const ScheduledMessageRefusedError(.scheduledAtTooSoon, 'The time has passed');
  }

  // Why scheduling [message] in the channel [cid] is refused, if it is: when
  // it quotes a deleted message or is a command.
  ScheduledMessageRefusedError? _unschedulableRefusal(String cid, Message message) {
    if (_deletedQuoteRefusal(cid, message) case final refusal?) return refusal;

    final channel = _client.state.channels[cid];
    if (ScheduledMessageRules.isCommand(message, channel)) {
      return const ScheduledMessageRefusedError(.scheduledMessageIsCommand, "Commands can't be scheduled");
    }

    return null;
  }

  // Why sending [message] in the channel [cid] is refused, if it is: when it
  // quotes a deleted message. Sending now checks only this, as a deleted quote
  // would fail it once sent.
  ScheduledMessageRefusedError? _deletedQuoteRefusal(String cid, Message message) {
    final channel = _client.state.channels[cid];
    if (ScheduledMessageRules.quotesDeletedMessage(message, channel)) {
      return const ScheduledMessageRefusedError(.scheduledMessageQuoteDeleted, "Can't quote a deleted message");
    }

    return null;
  }

  // The failure a change that failed with [error] is listed with. One stopped
  // by a temporary error, or by a change made at the same time, can be
  // retried.
  static ScheduledMessageFailure _updatingFailureOf(Object error) {
    final reason = error is StreamChatException ? error.scheduledMessageErrorReason : null;
    final isRetriable = switch (error) {
      StreamChatException(isRetriable: true) => true,
      StreamChatException() => reason == .scheduledMessageConflict,
      _ => true,
    };

    return .updatingFailed(reason: reason, isRetriable: isRetriable);
  }

  // The scheduled message with [id] in the client's list, if it is listed.
  ScheduledMessage? _listed(String id) {
    return state.scheduledMessages.where((it) => it.id == id).firstOrNull;
  }

  // Lists [answered] in place of the copy being prepared, unless
  // [scheduledMessage] was sent or deleted meanwhile. An answer of the same
  // version is marked changed, so it still replaces that copy.
  void _upsertAnswer(
    ScheduledMessage scheduledMessage,
    ScheduledMessage answered,
    int generation,
  ) {
    if (_listed(scheduledMessage.id) == null) return;

    final isSameVersion = answered.remoteUpdatedAt == scheduledMessage.remoteUpdatedAt;
    final listed = isSameVersion ? answered.asLocallyNewer() : answered;
    _upsert(listed, generation);
  }

  // Runs [block]. A failure whose error isn't a [StreamException], or any
  // exception [block] throws, becomes a [StreamClientException] with
  // [failureMessage]. An [Error], such as the [StateError] of a misuse, is
  // thrown on.
  static Future<Result<T>> _run<T>(
    Future<Result<T>> Function() block, {
    required String failureMessage,
  }) async {
    try {
      final result = await block();
      if (result case Failure(:final error, :final stackTrace) when error is! StreamException) {
        return Result.failure(StreamClientException(message: failureMessage, cause: error), stackTrace);
      }

      return result;
    } catch (error, stackTrace) {
      if (error is Error) rethrow;
      return Result.failure(StreamClientException(message: failureMessage, cause: error), stackTrace);
    }
  }

  // Whether the user is the one who was connected at [generation].
  bool _isCurrent(int generation) => generation == _generation;

  // Lists [scheduledMessage], unless the user changed since [generation].
  void _upsert(ScheduledMessage scheduledMessage, int generation) {
    if (!_isCurrent(generation)) return;
    _stateNotifier.onScheduledMessageUpserted(scheduledMessage);
  }

  // Stops listing the scheduled message [id], unless the user changed since
  // [generation].
  void _remove(String id, int generation) {
    if (!_isCurrent(generation)) return;
    _stateNotifier.onScheduledMessageRemoved(id);
  }
}

// Why a request on a scheduled message was refused.
extension on StreamChatException {
  /// Whether the scheduled message was already sent.
  bool get isAlreadySent => scheduledMessageErrorReason == .scheduledMessageAlreadySent;

  /// Whether the scheduled message is not found, already sent, or deleted.
  bool get isGone {
    if (isAlreadySent || isScheduledMessageNotFound) return true;
    return scheduledMessageErrorReason == .scheduledMessageCanceled;
  }

  /// Whether the scheduled message is being sent, or can no longer change.
  bool get isNotEditable => switch (scheduledMessageErrorReason) {
    .scheduledMessageSending || .scheduledMessageNotEditable => true,
    _ => false,
  };
}

extension on ScheduledMessage {
  /// This copy, marked as being prepared.
  ScheduledMessage asPreparing() => copyWith(
    status: .preparingToSchedule,
    failure: null,
    localUpdatedAt: clock.now(),
  );

  /// This copy, marked sent.
  ScheduledMessage asSent() => copyWith(
    status: .sent,
    localUpdatedAt: clock.now(),
  );

  /// A copy with a newer local time, so it replaces one being prepared that
  /// has the same remote version.
  ScheduledMessage asLocallyNewer() => copyWith(
    localUpdatedAt: clock.now(),
  );

  /// This copy, marked canceled.
  ScheduledMessage asCanceled() => copyWith(
    status: .canceled,
    failure: null,
    localUpdatedAt: clock.now(),
  );
}

extension on Message {
  /// Whether an attachment isn't uploaded yet.
  bool get hasPendingAttachments => attachments.any((it) => !it.uploadState.isSuccess);

  /// This message, with its attachments not uploaded yet marked as preparing.
  Message withPendingAttachmentsPreparing() {
    if (!hasPendingAttachments) return this;

    final preparing = attachments.map((it) {
      if (it.uploadState.isSuccess) return it;
      return it.copyWith(uploadState: const UploadState.preparing());
    });

    return copyWith(attachments: preparing.toList());
  }

  /// This message, with its attachments not uploaded yet marked as failed.
  Message withPendingAttachmentsFailed() {
    if (!hasPendingAttachments) return this;

    final failed = attachments.map((it) {
      if (it.uploadState.isSuccess) return it;
      return it.copyWith(uploadState: const UploadState.failed(error: 'The upload was stopped'));
    });

    return copyWith(attachments: failed.toList());
  }
}
