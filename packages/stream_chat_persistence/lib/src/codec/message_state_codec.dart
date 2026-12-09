import 'package:stream_chat/stream_chat.dart';

/// Writes a [MessageState] in the format the local database stores.
///
/// Each state and each of its parts is tagged with its kind under
/// `runtimeType`.
extension MessageStateData on MessageState {
  /// Serializes this state, its nested state included.
  ///
  /// A failure's reason is written as it is, so it has to be encodable as JSON.
  Map<String, Object?> toData() => switch (this) {
    MessageInitial() => {'runtimeType': 'initial'},
    MessageOutgoing(:final state) => {'state': state.toData(), 'runtimeType': 'outgoing'},
    MessageCompleted(:final state) => {'state': state.toData(), 'runtimeType': 'completed'},
    MessageFailed(:final state, :final reason) => {
      'state': state.toData(),
      'reason': reason,
      'runtimeType': 'failed',
    },
  };
}

/// Reads a [MessageState] written by [MessageStateData.toData].
///
/// Throws a [FormatException] for a kind it does not know.
MessageState messageStateFromData(Map<String, Object?> data) => switch (data['runtimeType']) {
  'initial' => const MessageState.initial(),
  'outgoing' => MessageState.outgoing(state: _outgoingStateFromData(_map(data['state']))),
  'completed' => MessageState.completed(state: _completedStateFromData(_map(data['state']))),
  'failed' => MessageState.failed(state: _failedStateFromData(_map(data['state'])), reason: data['reason']),
  final kind => throw FormatException('Unknown message state: $kind'),
};

extension on OutgoingState {
  Map<String, Object?> toData() => switch (this) {
    Sending(:final skipPush, :final skipEnrichUrl) => {
      'skip_push': skipPush,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'sending',
    },
    Updating(:final skipPush, :final skipEnrichUrl) => {
      'skip_push': skipPush,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'updating',
    },
    PartialUpdating(:final set, :final unset, :final skipEnrichUrl) => {
      'set': set,
      'unset': unset,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'partialUpdating',
    },
    Deleting(:final scope) => {'scope': scope.toData(), 'runtimeType': 'deleting'},
  };
}

OutgoingState _outgoingStateFromData(Map<String, Object?> data) => switch (data['runtimeType']) {
  'sending' => OutgoingState.sending(skipPush: _flag(data['skip_push']), skipEnrichUrl: _flag(data['skip_enrich_url'])),
  'updating' => OutgoingState.updating(
    skipPush: _flag(data['skip_push']),
    skipEnrichUrl: _flag(data['skip_enrich_url']),
  ),
  'partialUpdating' => OutgoingState.partialUpdating(
    set: data['set'] as Map<String, Object?>?,
    unset: (data['unset'] as List<Object?>?)?.cast<String>().toList(),
    skipEnrichUrl: _flag(data['skip_enrich_url']),
  ),
  'deleting' => OutgoingState.deleting(scope: _scopeFromData(data['scope'])),
  final kind => throw FormatException('Unknown outgoing state: $kind'),
};

extension on CompletedState {
  Map<String, Object?> toData() => switch (this) {
    Sent() => {'runtimeType': 'sent'},
    Updated() => {'runtimeType': 'updated'},
    Deleted(:final scope) => {'scope': scope.toData(), 'runtimeType': 'deleted'},
  };
}

CompletedState _completedStateFromData(Map<String, Object?> data) => switch (data['runtimeType']) {
  'sent' => const CompletedState.sent(),
  'updated' => const CompletedState.updated(),
  'deleted' => CompletedState.deleted(scope: _scopeFromData(data['scope'])),
  final kind => throw FormatException('Unknown completed state: $kind'),
};

extension on FailedState {
  Map<String, Object?> toData() => switch (this) {
    SendingFailed(:final skipPush, :final skipEnrichUrl) => {
      'skip_push': skipPush,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'sendingFailed',
    },
    UpdatingFailed(:final skipPush, :final skipEnrichUrl) => {
      'skip_push': skipPush,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'updatingFailed',
    },
    PartialUpdatingFailed(:final set, :final unset, :final skipEnrichUrl) => {
      'set': set,
      'unset': unset,
      'skip_enrich_url': skipEnrichUrl,
      'runtimeType': 'partialUpdatingFailed',
    },
    DeletingFailed(:final scope) => {'scope': scope.toData(), 'runtimeType': 'deletingFailed'},
  };
}

FailedState _failedStateFromData(Map<String, Object?> data) => switch (data['runtimeType']) {
  'sendingFailed' => FailedState.sendingFailed(
    skipPush: _flag(data['skip_push']),
    skipEnrichUrl: _flag(data['skip_enrich_url']),
  ),
  'updatingFailed' => FailedState.updatingFailed(
    skipPush: _flag(data['skip_push']),
    skipEnrichUrl: _flag(data['skip_enrich_url']),
  ),
  'partialUpdatingFailed' => FailedState.partialUpdatingFailed(
    set: data['set'] as Map<String, Object?>?,
    unset: (data['unset'] as List<Object?>?)?.cast<String>().toList(),
    skipEnrichUrl: _flag(data['skip_enrich_url']),
  ),
  'deletingFailed' => FailedState.deletingFailed(scope: _scopeFromData(data['scope'])),
  final kind => throw FormatException('Unknown failed state: $kind'),
};

extension on MessageDeleteScope {
  Map<String, Object?> toData() => switch (this) {
    DeleteForMe() => {'runtimeType': 'deleteForMe'},
    DeleteForAll(:final hard) => {'hard': hard, 'runtimeType': 'deleteForAll'},
  };
}

// A missing scope reads as a soft delete for everyone.
MessageDeleteScope _scopeFromData(Object? data) => switch (data) {
  null => MessageDeleteScope.softDeleteForAll,
  final Map<String, Object?> scope => switch (scope['runtimeType']) {
    'deleteForMe' => const MessageDeleteScope.deleteForMe(),
    'deleteForAll' => MessageDeleteScope.deleteForAll(hard: _flag(scope['hard'])),
    final kind => throw FormatException('Unknown delete scope: $kind'),
  },
  _ => throw FormatException('Unknown delete scope: $data'),
};

Map<String, Object?> _map(Object? data) => data! as Map<String, Object?>;

bool _flag(Object? data) => data as bool? ?? false;
