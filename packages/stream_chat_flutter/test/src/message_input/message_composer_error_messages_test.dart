import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';
import 'message_composer_harness.dart';

const _translations = DefaultTranslations.instance;

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  group('a blocked send', () {
    final messages = {
      SendBlockedReason.banned: _translations.sendMessagePermissionError,
      SendBlockedReason.noPermission: _translations.sendMessagePermissionError,
      SendBlockedReason.linksNotAllowed: _translations.linkDisabledDetails,
      SendBlockedReason.filesNotAllowed: _translations.attachmentUploadNotAllowedError,
      SendBlockedReason.commandNotAllowed: _translations.commandUnavailableWhileQuotingError,
      SendBlockedReason.commandNotSchedulable: _translations.scheduleCommandRefusedError,
      SendBlockedReason.quotedMessageDeleted: _translations.scheduleQuotedMessageDeletedError,
      SendBlockedReason.slowModeActive: _translations.slowModeOnLabel(0),
      SendBlockedReason.invalid: _translations.genericErrorText,
      SendBlockedReason.frozen: _translations.genericErrorText,
      SendBlockedReason.unavailable: _translations.genericErrorText,
      const SendBlockedReason('Keep it friendly'): 'Keep it friendly',
    };

    for (final MapEntry(key: reason, value: message) in messages.entries) {
      testWidgets('for "$reason" shows "$message"', (tester) async {
        await _sendRefusedFor(tester, reason);

        expect(_snackbar(message), findsOneWidget);
      });
    }

    testWidgets('for an empty message shows nothing', (tester) async {
      await _sendRefusedFor(tester, SendBlockedReason.empty);

      expect(find.byType(StreamSnackbar), findsNothing);
    });
  });

  group('a rejected attachment', () {
    final messages = {
      const AttachmentBlockedError(fileExtension: 'gif'): _translations.fileTypeNotSupportedError('gif'),
      const AttachmentTooLargeError(fileSize: 3 * 1024 * 1024, maxSize: 2 * 1024 * 1024): _translations
          .fileTooLargeError(2),
      const AttachmentLimitExceededError(maxCount: 3): _translations.attachmentLimitExceedError(3),
      const AttachmentUploadNotAllowedError(): _translations.attachmentUploadNotAllowedError,
      const AttachmentNotAllowedWithCommandError(): _translations.attachmentNotAllowedWithCommandError,
      const _NoCatsError(): 'No cat pictures here',
    };

    for (final MapEntry(key: error, value: message) in messages.entries) {
      testWidgets('for ${error.runtimeType} shows "$message"', (tester) async {
        await _insertImageRejectedWith(tester, error);

        expect(_snackbar(message), findsOneWidget);
      });
    }
  });

  group('a scheduled message that is refused', () {
    final messages = {
      ScheduledMessageErrorReason.scheduledMessageIsCommand: _translations.scheduleCommandRefusedError,
      ScheduledMessageErrorReason.scheduledMessageQuoteDeleted: _translations.scheduleQuotedMessageDeletedError,
      ScheduledMessageErrorReason.scheduledAtTooSoon: _translations.rescheduleTooSoonError,
      ScheduledMessageErrorReason.scheduledAtTooFar: _translations.scheduleTooFarError,
      ScheduledMessageErrorReason.scheduledLimitChannel: _translations.scheduleLimitReachedLabel(limit: 10),
      ScheduledMessageErrorReason.scheduledLimitUser: _translations.scheduleUserLimitReachedError(limit: 100),
      ScheduledMessageErrorReason.scheduledMessageConflict: _translations.scheduleMessageRefusedError,
      const ScheduledMessageErrorReason('a_new_reason'): _translations.scheduleMessageRefusedError,
    };

    for (final MapEntry(key: reason, value: message) in messages.entries) {
      testWidgets('for "$reason" shows "$message"', (tester) async {
        await _saveScheduledFailingWith(tester, ScheduledMessageRefusedError(reason, 'Refused'));

        expect(_snackbar(message), findsOneWidget);
      });
    }

    for (final reason in [
      ScheduledMessageErrorReason.scheduledLimitChannel,
      ScheduledMessageErrorReason.scheduledLimitUser,
    ]) {
      testWidgets('for "$reason" without a known limit shows the general message', (tester) async {
        await _saveScheduledFailingWith(
          tester,
          ScheduledMessageRefusedError(reason, 'Refused'),
          channelConfig: ChannelConfig(),
        );

        expect(_snackbar(_translations.scheduleMessageRefusedError), findsOneWidget);
      });
    }

    testWidgets("for a validator's own reason shows its text", (tester) async {
      await _saveScheduledFailingWith(
        tester,
        null,
        config: StreamMessageComposerConfig(validator: (_) => const SendBlockedReason('Keep it friendly')),
      );

      expect(_snackbar('Keep it friendly'), findsOneWidget);
    });
  });
}

Finder _snackbar(String message) {
  return find.descendant(of: find.byType(StreamSnackbar), matching: find.text(message));
}

// Sends a message that the composer's validator refuses for [reason].
Future<void> _sendRefusedFor(WidgetTester tester, SendBlockedReason reason) async {
  final channel = composerChannel();
  final config = StreamMessageComposerConfig(validator: (_) => reason);
  await _pumpWithConfig(tester, channel, config, (controller) => controller.text = 'Hello');

  await tester.tap(find.byKey(const ValueKey('send_key')));
  await tester.pump();
}

// Inserts an image from the keyboard that the composer rejects with [error].
Future<void> _insertImageRejectedWith(WidgetTester tester, StreamAttachmentValidationError error) async {
  final config = StreamMessageComposerConfig(
    attachmentValidator: _RejectingValidator(error),
    fileStore: FakeFileStore(),
  );
  await _pumpWithConfig(tester, composerChannel(), config, (_) {});

  tester
      .state<EditableTextState>(find.byType(EditableText))
      .insertContent(
        KeyboardInsertedContent(mimeType: 'image/gif', uri: 'content://keyboard/cat.gif', data: Uint8List(100)),
      );
  await tester.pumpAndSettle();
}

// Saves the edit of a scheduled message, which the client fails with [error].
Future<void> _saveScheduledFailingWith(
  WidgetTester tester,
  Exception? error, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  ChannelConfig? channelConfig,
}) async {
  final channel = schedulingChannel();
  when(() => channel.config).thenReturn(
    channelConfig ?? ChannelConfig(scheduledMessagesMaxPerChannel: 10, scheduledMessagesMaxPerUser: 100),
  );
  if (error != null) {
    final client = channel.client as MockClient;
    when(
      () => client.updateScheduledMessage(any(), any(), scheduledAt: any(named: 'scheduledAt')),
    ).thenThrow(error);
  }

  final scheduled = ScheduledMessage(
    cid: 'test-channel-type:test-channel-id',
    user: User(id: 'user-id'),
    message: Message(id: 'scheduled-1', text: 'Good morning'),
    scheduledAt: DateTime.now().add(const Duration(days: 1)),
    status: ScheduledMessageStatus.scheduled,
  );
  await _pumpWithConfig(tester, channel, config, (controller) => controller.editScheduled(scheduled));

  await tester.tap(find.byKey(const ValueKey('send_key')));
  await tester.pump();
}

// Shows a composer on [channel] with [config], after [prepare] sets it up.
Future<void> _pumpWithConfig(
  WidgetTester tester,
  MockChannel channel,
  StreamMessageComposerConfig config,
  void Function(StreamMessageComposerController controller) prepare,
) async {
  useFakeRecordPlatform();
  final controller = StreamMessageComposerController(channel: channel, config: config);
  addTearDown(controller.dispose);
  prepare(controller);

  await pumpComposer(
    tester,
    channel: channel,
    composer: StreamMessageComposer(controller: controller, enableVoiceRecording: false),
  );
}

// Rejects every attachment with [error].
final class _RejectingValidator extends StreamAttachmentValidator {
  const _RejectingValidator(this.error);

  final StreamAttachmentValidationError error;

  @override
  StreamAttachmentValidationError? validateFile(StreamAttachmentFileValidationDetails details) => error;
}

final class _NoCatsError extends StreamAttachmentValidationError {
  const _NoCatsError() : super('No cat pictures here');
}
