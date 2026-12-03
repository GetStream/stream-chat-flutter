import 'dart:async';

import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../keep_latest_runner.dart';
import '../paged_value_notifier.dart' show DisposeAwareChangeNotifier;
import 'message_composer_value.dart';
import 'stream_message_composer_config.dart';
import 'stream_message_composer_interceptor.dart';

/// Keeps a composer's saved draft in step with what is written.
///
/// Once [start]ed, it restores the first saved draft as [restored], then
/// stops following drafts, as it also does once this composer first saves
/// or deletes. The draft is that of the channel, or of the thread of
/// [parentId]. [save] writes it, and [discard] deletes it as a message is
/// sent.
@internal
class ComposerDraftTracker extends ChangeNotifier with DisposeAwareChangeNotifier {
  /// Creates the draft tracker of a composer on [channel], as [config] says.
  ///
  /// It follows the thread of [parentId] when given.
  ComposerDraftTracker(
    this.channel,
    this.config, {
    this.parentId,
    this.onError,
  });

  /// The channel the draft is saved for.
  final Channel channel;

  /// Whether drafts are on, and the interceptors a draft goes through.
  final StreamMessageComposerConfig config;

  /// The id of the message whose thread the draft is saved for, if any.
  final String? parentId;

  /// Called with what failed and the error, when a restore fails.
  final void Function(String, Object, StackTrace?)? onError;

  /// The restored draft, for a composer with nothing written to show, as of
  /// the last time listeners were told.
  MessageComposerValue? get restored => _restored;
  MessageComposerValue? _restored;

  StreamSubscription<Draft?>? _draftStreamSubscription;

  /// Restores the saved draft once the channel exists.
  ///
  /// The draft saved now is restored, or else the first one to arrive. A
  /// second call does nothing.
  void start() {
    final state = channel.state;
    if (_draftStreamSubscription != null || state == null) return;
    if (!config.draftsEnabled) return;

    final drafts = switch (parentId) {
      final parentId? => state.threadDraftStream(parentId),
      null => state.draftStream,
    };
    _draftStreamSubscription = drafts.listen(_onDraftUpdate);
    if (_currentDraft case final draft?) _onDraftUpdate(draft);
  }

  final _writes = KeepLatestRunner<Result<void>>();

  // The value the draft was last saved or restored from.
  MessageComposerValue? _synced;

  /// Saves what [value] holds as the draft, unless it is unchanged.
  ///
  /// When nothing is written, it deletes the draft only if this composer
  /// restored or saved it. Saves and deletes run one at a time, and only the
  /// newest waiting one runs.
  Future<Result<void>> save(MessageComposerValue value) {
    _stopDraftUpdates();
    return _writes.run(() => runSafely(() => _maybeUpdateOrDeleteDraftMessage(value)));
  }

  /// Deletes the draft as a message is sent.
  ///
  /// It runs after a save still under way, and replaces any save still
  /// waiting.
  Future<Result<void>> discard() {
    _stopDraftUpdates();
    return _writes.run(() => runSafely(_maybeDeleteDraftMessage));
  }

  // Restores the first draft to arrive, then stops following drafts.
  void _onDraftUpdate(Draft? draft) {
    if (draft == null || disposed) return;
    _stopDraftUpdates();

    final stored = draft.message.toMessage();
    // The quote travels with the draft rather than its message, so it is put
    // on the message before the interceptors see it.
    final message = stored.copyWith(
      quotedMessage: stored.quotedMessage ?? draft.quotedMessage,
    );
    if (config.interceptors.isEmpty) return _setRestoredDraft(message);
    _restoreDraftMessage(draft, message).ignore();
  }

  Future<void> _restoreDraftMessage(Draft draft, Message message) async {
    final opened = await runSafely(() {
      return config.interceptors.entering(message, (interceptor, message) {
        final details = MessageComposerDraftDetails(channel: channel, message: message);
        return interceptor.onRestoreDraft(details);
      });
    });
    if (opened case Failure(:final error, :final stackTrace)) {
      // The composer stays empty rather than show the draft as saved.
      onError?.call('Failed to restore the draft', error, stackTrace);
      return;
    }
    if (disposed) return;
    // The draft was deleted or replaced while it opened.
    if (_currentDraft?.message.id != draft.message.id) return;
    _setRestoredDraft(opened.getOrThrow());
  }

  void _setRestoredDraft(Message message) {
    final restored = MessageComposerValue.fromMessage(
      message,
      quotedMessage: message.quotedMessage,
      alsoSendToChannel: message.showInChannel ?? false,
    );
    // A new id: the draft's may already be a sent message's.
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
      // A draft this composer never restored or saved is not its to delete.
      if (_synced == null) return;
      return _maybeDeleteDraftMessage();
    }

    // An interceptor may change a draft differently each time, as encryption
    // does, so what was written is compared before it ran.
    final synced = _synced;
    if (synced != null && _toDraftMessage(synced) == _toDraftMessage(written)) {
      return;
    }
    return _maybeUpdateDraftMessage(written);
  }

  Future<void> _maybeUpdateDraftMessage(MessageComposerValue written) async {
    final message = _draftContentOf(written).toMessage(parentId: parentId);
    final hooked = await config.interceptors.leaving(message, (interceptor, message) {
      final details = MessageComposerDraftDetails(channel: channel, message: message);
      return interceptor.onSaveDraft(details);
    });
    final draft = hooked?.toDraftMessage();
    if (draft == null) return;
    await channel.createDraft(draft);
    _synced = written;
  }

  Future<void> _maybeDeleteDraftMessage() async {
    if (!_draftsEnabled) return;
    // A thread whose parent is not loaded keeps no draft in the state.
    if (_currentDraft == null && _synced == null) return;
    _synced = null;
    await channel.deleteDraft(parentId: parentId);
  }

  // Stops following drafts: once the first one arrives, or once this
  // composer writes one, whose own copy must not come back as the one to
  // restore.
  void _stopDraftUpdates() => unawaited(_draftStreamSubscription?.cancel());

  bool get _draftsEnabled => config.draftsEnabled && channel.state != null;

  // The saved draft, as the channel's state keeps it.
  Draft? get _currentDraft {
    final state = channel.state;
    return switch (parentId) {
      final parentId? => state?.threadDraft(parentId),
      null => state?.draft,
    };
  }

  // What of [written] a draft keeps: the uploaded attachments only, and no
  // location.
  static MessageComposerValue _draftContentOf(MessageComposerValue written) {
    return written.copyWith(
      attachments: [
        ...written.attachments.where((it) => it.uploadState.isSuccess),
      ],
      sharedLocation: null,
    );
  }

  // The draft [written] would be saved as, before the interceptors. Each
  // draft gets an id of its own, so the id is left out to compare two.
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
