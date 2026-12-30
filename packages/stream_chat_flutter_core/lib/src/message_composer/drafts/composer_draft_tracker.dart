import 'dart:async';

import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../../keep_latest_runner.dart';
import '../../paged_value_notifier.dart' show DisposeAwareChangeNotifier;
import '../message_composer_value.dart';
import '../stream_message_composer_config.dart';

/// Keeps a composer's saved draft in sync with the message being written.
///
/// [start] restores the saved draft once, [save] updates it, and [discard]
/// deletes it when a message is sent.
@internal
class ComposerDraftTracker extends ChangeNotifier with DisposeAwareChangeNotifier {
  /// Creates the draft tracker of a composer on [channel], with [config].
  ///
  /// It tracks the thread of [parentId] when given.
  ComposerDraftTracker(
    this.channel,
    this.config, {
    this.parentId,
  });

  /// The channel the draft is saved for.
  final Channel channel;

  /// The settings that turn drafts on or off.
  final StreamMessageComposerConfig config;

  /// The id of the thread's parent message, or `null` for the channel.
  final String? parentId;

  static const _logger = StreamLogger('SCh:Composer:Draft');

  /// The saved draft for an empty composer to show, or `null` if there is
  /// none.
  ///
  /// It is `null` after the composer calls [decline].
  MessageComposerValue? get restored => _restored;
  MessageComposerValue? _restored;

  StreamSubscription<Draft?>? _draftStreamSubscription;

  var _started = false;

  // Whether a message was sent before [start], in which case the draft is
  // deleted rather than restored.
  var _discardedEarly = false;

  /// Restores the saved draft once the channel exists.
  ///
  /// The currently saved draft is restored, or else the first one to arrive.
  /// After a [discard], the draft is deleted instead. A second call does
  /// nothing.
  void start() {
    final state = channel.state;
    if (_started || state == null) return;
    if (!_draftsEnabled) return;
    _started = true;
    if (_discardedEarly) return _deleteDiscarded();

    final drafts = switch (parentId) {
      final parentId? => state.threadDraftStream(parentId),
      null => state.draftStream,
    };
    _draftStreamSubscription = drafts.listen(_handleDraftUpdate);
    if (_currentDraft case final draft?) _handleDraftUpdate(draft);
  }

  final _writes = KeepLatestRunner<Result<void>>();

  // The value the draft was last saved or restored from.
  MessageComposerValue? _synced;

  /// Saves [value] as the draft, unless it is unchanged.
  ///
  /// When [value] has no text and no uploaded attachments, it deletes the
  /// draft, but only if this composer showed or saved it. Saves and deletes
  /// run one at a time, and only the newest waiting one runs.
  Future<Result<void>> save(MessageComposerValue value) {
    _stopDraftUpdates();
    return _writes.run(() => runSafely(() => _maybeUpdateOrDeleteDraftMessage(value)));
  }

  /// Gives up the restored draft, which the composer didn't show.
  ///
  /// This composer then doesn't own the draft: saving an empty value leaves
  /// it alone.
  void decline() {
    _restored = null;
    _synced = null;
  }

  /// Deletes the draft when a message is sent.
  ///
  /// It runs after any save in progress, and replaces any save that is still
  /// waiting.
  Future<Result<void>> discard() {
    if (!_started) _discardedEarly = true;
    _stopDraftUpdates();
    return _writes.run(() => runSafely(_maybeDeleteDraftMessage));
  }

  /// Runs [discard] without waiting.
  ///
  /// A failure is logged.
  void discardInBackground() => _logIfFailed('Failed to delete the draft', discard());

  // Deletes the draft replaced by a message sent before [start].
  void _deleteDiscarded() {
    final deleted = _writes.run(() => runSafely(_maybeDeleteDraftMessage));
    _logIfFailed('Failed to delete the draft', deleted);
  }

  // Logs a failure of [result], since nothing waits for it.
  void _logIfFailed(String message, Future<Result<void>> result) {
    void log(Object error, StackTrace? stackTrace) {
      _logger.e(() => message, error: error, stackTrace: stackTrace);
    }

    result.then((it) => it.onFailure(log)).ignore();
  }

  // Restores the first draft to arrive, then stops tracking drafts.
  void _handleDraftUpdate(Draft? draft) {
    if (draft == null || disposed) return;
    _stopDraftUpdates();

    final stored = draft.message.toMessage();
    final restored = MessageComposerValue.fromMessage(
      stored,
      // The quote may be stored on the draft rather than on its message.
      quotedMessage: stored.quotedMessage ?? draft.quotedMessage,
      alsoSendToChannel: stored.showInChannel ?? false,
    );
    // A new id, since the draft's id may already belong to a sent message.
    final filled = restored.copyWith(id: null);
    _restored = filled;
    _synced = filled;
    notifyListeners();
  }

  Future<void> _maybeUpdateOrDeleteDraftMessage(
    MessageComposerValue value,
  ) async {
    if (!_draftsEnabled) return;
    final written = value.restored();
    if (!_draftContentOf(written).hasContent) {
      // This composer doesn't delete a draft it never restored or saved.
      if (_synced == null) return;
      return _maybeDeleteDraftMessage();
    }

    final synced = _synced;
    if (synced != null && _toDraftMessage(synced) == _toDraftMessage(written)) {
      return;
    }
    return _updateDraftMessage(written);
  }

  Future<void> _updateDraftMessage(MessageComposerValue written) async {
    final message = _draftContentOf(written).toMessage(parentId: parentId);
    await channel.createDraft(message.toDraftMessage());
    _synced = written;
  }

  Future<void> _maybeDeleteDraftMessage() async {
    if (!_draftsEnabled) return;
    // A thread whose parent isn't loaded has no draft in the state.
    if (_currentDraft == null && _synced == null) return;
    _synced = null;
    await _deleteDraft();
  }

  // Deletes the draft; a draft already deleted elsewhere counts as deleted.
  Future<void> _deleteDraft() async {
    try {
      await channel.deleteDraft(parentId: parentId);
    } on StreamApiException catch (error) {
      if (error.statusCode != 404) rethrow;
    }
  }

  // Stops tracking drafts once the first arrives or this composer saves one,
  // so its own copy doesn't come back to be restored.
  void _stopDraftUpdates() => unawaited(_draftStreamSubscription?.cancel());

  bool get _draftsEnabled => (config.draftsEnabled ?? true) && channel.state != null;

  // The saved draft, as stored in the channel's state.
  Draft? get _currentDraft {
    final state = channel.state;
    return switch (parentId) {
      final parentId? => state?.threadDraft(parentId),
      null => state?.draft,
    };
  }

  // The part of [written] that a draft keeps: only the uploaded attachments,
  // and no location.
  static MessageComposerValue _draftContentOf(MessageComposerValue written) {
    return written.copyWith(
      attachments: [
        ...written.attachments.where((it) => it.uploadState.isSuccess),
      ],
      sharedLocation: null,
    );
  }

  // The draft that [written] would be saved as. Each draft gets its own id,
  // so the id is left out when comparing two drafts.
  DraftMessage _toDraftMessage(MessageComposerValue written) {
    final message = _draftContentOf(written).toMessage(parentId: parentId);
    return message.toDraftMessage().copyWith(id: '');
  }

  @override
  void dispose() {
    _stopDraftUpdates();
    super.dispose();
  }
}
