import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/message_state_codec.dart';

import 'stored_format.dart';

void main() {
  test('MessageStateData.toData tags each state and its parts with their kind', () {
    expectStored(const MessageState.initial().toData(), {'runtimeType': 'initial'});
    expectStored(MessageState.sending(skipPush: true).toData(), {
      'state': {'skip_push': true, 'skip_enrich_url': false, 'runtimeType': 'sending'},
      'runtimeType': 'outgoing',
    });
    expectStored(MessageState.deleted(scope: MessageDeleteScope.hardDeleteForAll).toData(), {
      'state': {
        'scope': {'hard': true, 'runtimeType': 'deleteForAll'},
        'runtimeType': 'deleted',
      },
      'runtimeType': 'completed',
    });
    expectStored(MessageState.deletingFailed(scope: const MessageDeleteScope.deleteForMe()).toData(), {
      'state': {
        'scope': {'runtimeType': 'deleteForMe'},
        'runtimeType': 'deletingFailed',
      },
      'reason': null,
      'runtimeType': 'failed',
    });
  });

  test('messageStateFromData reads back every state written by toData', () {
    final states = [
      const MessageState.initial(),
      MessageState.sending(skipPush: true, skipEnrichUrl: true),
      MessageState.updating(skipEnrichUrl: true),
      MessageState.partialUpdating(set: const {'text': 'Hi'}, unset: const ['pinned'], skipEnrichUrl: true),
      MessageState.deleting(scope: const MessageDeleteScope.deleteForMe()),
      MessageState.sent,
      MessageState.updated,
      MessageState.deleted(scope: MessageDeleteScope.hardDeleteForAll),
      MessageState.sendingFailed(skipPush: true, skipEnrichUrl: false),
      MessageState.updatingFailed(skipPush: false, skipEnrichUrl: true),
      MessageState.partialUpdatingFailed(set: const {'text': 'Hi'}, skipEnrichUrl: false),
      MessageState.deletingFailed(scope: MessageDeleteScope.softDeleteForAll),
      const MessageState.failed(state: FailedState.sendingFailed(), reason: 'offline'),
    ];

    for (final state in states) {
      expect(messageStateFromData(state.toData()), state);
    }
  });

  test('messageStateFromData reads a delete without a scope as a soft delete for everyone', () {
    final state = messageStateFromData(const {
      'state': {'runtimeType': 'deleted'},
      'runtimeType': 'completed',
    });

    expect(state, MessageState.deleted(scope: MessageDeleteScope.softDeleteForAll));
  });

  test('messageStateFromData throws for an unknown kind', () {
    expect(() => messageStateFromData(const {'runtimeType': 'paused'}), throwsFormatException);
  });
}
