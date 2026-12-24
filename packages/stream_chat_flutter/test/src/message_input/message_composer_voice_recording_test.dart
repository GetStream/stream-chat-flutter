import 'dart:async';
import 'dart:io' as io;

import 'package:connectivity_plus_platform_interface/connectivity_plus_platform_interface.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';
import 'message_composer_harness.dart';

class _MockAudioRecorder extends Mock implements AudioRecorder {}

// Records nothing, and stops with the file at [recordedPath].
class _RecordToFilePlatform extends FakeRecordPlatform {
  _RecordToFilePlatform(this.recordedPath);

  final String recordedPath;

  @override
  Future<void> start(String recorderId, RecordConfig config, {required String path}) async {}

  @override
  Future<String?> stop(String recorderId) async => recordedPath;

  @override
  Stream<RecordState> onStateChanged(String recorderId) => const Stream.empty();

  // Completed when a recorder is disposed.
  Completer<void>? whenDisposed;

  @override
  Future<void> dispose(String recorderId) async => whenDisposed?.complete();
}

final class _ThrowingFileStore extends StreamMessageComposerFileStore {
  @override
  Future<AttachmentFile> copy(String attachmentId, AttachmentFile file) async {
    throw const _DiskFullException('No space left');
  }

  @override
  Future<void> delete(String attachmentId) async {}
}

final class _DiskFullException implements Exception {
  const _DiskFullException(this.message);

  final String message;
}

Attachment _voiceNote() {
  return Attachment(
    type: AttachmentType.voiceRecording,
    file: AttachmentFile(path: 'audio.aac', size: 1),
  );
}

void main() {
  // Shows the input center for a recording in [state], sent automatically
  // once [onAddAttachments] adds it, and finishes the recording.
  Future<void> finishRecording(
    WidgetTester tester, {
    required AudioRecorderState Function(String recordedPath) state,
    required AddAttachmentsCallback onAddAttachments,
    required VoidCallback onSendPressed,
  }) async {
    // Finishing a recording that is still going reads the recorded file.
    final dir = io.Directory.systemTemp.createTempSync('voice_recording_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    final file = io.File('${dir.path}/audio.aac')..writeAsBytesSync([1, 2, 3]);

    final recorder = _MockAudioRecorder();
    when(recorder.stop).thenAnswer((_) async => file.path);
    when(recorder.dispose).thenAnswer((_) async {});
    final recorderState = state(file.path);
    // Completes once the recording is offered; created in the real async
    // zone, so completing it wakes that zone.
    Completer<void>? whenOffered;
    final recorderController = StreamAudioRecorderController.raw(
      recorder: recorder,
      config: const RecordConfig(numChannels: 1),
      initialState: recorderState,
    );
    addTearDown(recorderController.dispose);

    final props = MessageComposerInputProps.from(
      MessageComposerComponentProps(
        controller: composerController(),
        onSendPressed: onSendPressed,
        audioRecorderState: recorderState,
      ),
      onAddAttachments: (attachments) async {
        final added = await onAddAttachments(attachments);
        whenOffered?.complete();
        return added;
      },
      audioRecorderController: recorderController,
      sendVoiceRecordingAutomatically: true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: DefaultStreamMessageComposerInputCenter(
            props: MessageComposerInputCenterProps.from(props),
          ),
        ),
      ),
    );
    // Finished outside the fake clock, as finishing reads the recorded file.
    await tester.runAsync(() {
      final offered = Completer<void>();
      whenOffered = offered;
      tester.widget<StreamButton>(find.byKey(const ValueKey('finish-record-button'))).props.onPressed!();
      return offered.future;
    });
    await tester.pump();
  }

  final states = <String, AudioRecorderState Function(String)>{
    'locked': (_) => const RecordStateRecordingLocked(),
    'stopped': (path) => RecordStateStopped(
      audioRecording: Attachment(
        type: AttachmentType.voiceRecording,
        file: AttachmentFile(path: path, size: 3),
      ),
    ),
  };

  for (final MapEntry(key: name, value: state) in states.entries) {
    group('a $name recording', () {
      testWidgets('is sent automatically once it is added', (tester) async {
        final offered = <Attachment>[];
        var sends = 0;

        await finishRecording(
          tester,
          state: state,
          onAddAttachments: (attachments) async {
            offered.addAll(attachments);
            return true;
          },
          onSendPressed: () => sends++,
        );

        expect(offered.single.type, AttachmentType.voiceRecording);
        expect(sends, 1);
      });

      testWidgets("isn't sent automatically when it is refused", (tester) async {
        final offered = <Attachment>[];
        var sends = 0;

        await finishRecording(
          tester,
          state: state,
          onAddAttachments: (attachments) async {
            offered.addAll(attachments);
            return false;
          },
          onSendPressed: () => sends++,
        );

        expect(offered.single.type, AttachmentType.voiceRecording);
        expect(sends, 0);
      });
    });
  }

  group('a voice note sent automatically', () {
    // Holds and releases the mic of a composer that sends voice notes
    // automatically, adding them with [fileStore]. Completes once the composer
    // sent the note or reported why it was not added.
    Future<({MockChannel channel, int sends, List<Object> errors, List<Attachment> attachments})> recordVoiceNote(
      WidgetTester tester, {
      required StreamMessageComposerFileStore fileStore,
    }) async {
      // Finishing the recording reads the recorded file.
      final dir = io.Directory.systemTemp.createTempSync('voice_recording_test');
      addTearDown(() => dir.deleteSync(recursive: true));
      final file = io.File('${dir.path}/audio.aac')..writeAsBytesSync([1, 2, 3]);

      final recordPlatform = RecordPlatform.instance;
      final platform = _RecordToFilePlatform(file.path);
      RecordPlatform.instance = platform;
      addTearDown(() => RecordPlatform.instance = recordPlatform);
      final pathProvider = PathProviderPlatform.instance;
      PathProviderPlatform.instance = FakePathProviderPlatform();
      addTearDown(() => PathProviderPlatform.instance = pathProvider);
      final connectivity = ConnectivityPlatform.instance;
      ConnectivityPlatform.instance = FakeConnectivityPlatform();
      addTearDown(() => ConnectivityPlatform.instance = connectivity);

      final channel = composerChannel();
      final controller = StreamMessageComposerController(
        channel: channel,
        config: StreamMessageComposerConfig(fileStore: fileStore),
      );
      addTearDown(controller.dispose);
      final errors = <Object>[];
      var sends = 0;
      // Completes once the note is sent or refused; created in the real async
      // zone, so completing it wakes that zone.
      Completer<void>? settled;

      await pumpComposer(
        tester,
        channel: channel,
        composer: StreamMessageComposer(
          controller: controller,
          sendVoiceRecordingAutomatically: true,
          onSendPressed: () {
            sends++;
            settled?.complete();
          },
          onError: (error, _) {
            errors.add(error);
            settled?.complete();
          },
        ),
      );
      final mic = tester.widget<GestureDetector>(find.byKey(const ValueKey('microphone_key')));
      mic.onLongPress!();
      // Starts the recording without moving the clock, so neither its
      // duration nor its amplitude polling ticks.
      await tester.pump();
      // Released outside the fake clock, as finishing reads the recorded file.
      await tester.runAsync(() {
        final done = settled = Completer<void>();
        mic.onLongPressEnd!(const LongPressEndDetails());
        return done.future;
      });
      await tester.pump();
      final result = (
        channel: channel,
        sends: sends,
        errors: errors,
        attachments: controller.value.attachments,
      );

      // The recording package shares one lock across recorders, which this
      // recorder holds until it is disposed. The note is cleared first, so
      // its player is not disposed outside the fake clock.
      controller.clear();
      await tester.pump();
      final disposed = platform.whenDisposed = Completer<void>();
      await tester.pumpWidget(const SizedBox());
      // Disposing passes between the fake and the real async zones, which
      // only run in turn.
      while (!disposed.isCompleted) {
        await tester.runAsync(() async {});
        await tester.pump();
      }

      return result;
    }

    testWidgets('goes through onSendPressed once it is added', (tester) async {
      final (:channel, :sends, :errors, :attachments) = await recordVoiceNote(
        tester,
        fileStore: FakeFileStore(),
      );

      expect(sends, 1);
      expect(attachments.single.type, AttachmentType.voiceRecording);
      expect(errors, isEmpty);
      verifyNever(() => channel.sendMessage(any()));
    });

    testWidgets("isn't sent when it can't be added", (tester) async {
      final (:channel, :sends, :errors, :attachments) = await recordVoiceNote(
        tester,
        fileStore: _ThrowingFileStore(),
      );

      expect(errors.single, isA<_DiskFullException>());
      expect(sends, 0);
      expect(attachments, isEmpty);
      verifyNever(() => channel.sendMessage(any()));
    });
  });

  group("the composer's onAddAttachments", () {
    // Shows a composer that reports to [errors], and returns the
    // onAddAttachments its input is given.
    Future<AddAttachmentsCallback> pumpAndCapture(
      WidgetTester tester, {
      required MockChannel channel,
      required StreamMessageComposerController controller,
      required List<Object> errors,
    }) async {
      late AddAttachmentsCallback onAddAttachments;
      await pumpComposer(
        tester,
        channel: channel,
        composer: StreamMessageComposer(
          controller: controller,
          onError: (error, _) => errors.add(error),
        ),
        componentBuilders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(
            messageComposerInputCenter: (_, props) {
              onAddAttachments = props.onAddAttachments;
              return const SizedBox();
            },
          ),
        ),
      );
      return onAddAttachments;
    }

    testWidgets('completes with true once a voice note is added', (tester) async {
      useFakeRecordPlatform();
      final channel = composerChannel();
      final controller = StreamMessageComposerController(
        channel: channel,
        config: StreamMessageComposerConfig(fileStore: FakeFileStore()),
      );
      addTearDown(controller.dispose);
      final errors = <Object>[];

      final onAddAttachments = await pumpAndCapture(
        tester,
        channel: channel,
        controller: controller,
        errors: errors,
      );

      expect(await onAddAttachments([_voiceNote()]), isTrue);
      expect(controller.value.attachments.single.type, AttachmentType.voiceRecording);
      expect(errors, isEmpty);
    });

    testWidgets('reports a refused voice note and completes with false', (tester) async {
      useFakeRecordPlatform();
      final channel = composerChannel(capabilities: const [ChannelCapability.sendMessage]);
      final controller = StreamMessageComposerController(
        channel: channel,
        config: StreamMessageComposerConfig(fileStore: FakeFileStore()),
      );
      addTearDown(controller.dispose);
      final errors = <Object>[];

      final onAddAttachments = await pumpAndCapture(
        tester,
        channel: channel,
        controller: controller,
        errors: errors,
      );

      expect(await onAddAttachments([_voiceNote()]), isFalse);
      expect(controller.value.attachments, isEmpty);
      expect(errors.single, isA<AttachmentUploadNotAllowedError>());
    });

    testWidgets('explains a voice note refused while a command is set', (tester) async {
      useFakeRecordPlatform();
      final channel = composerChannel();
      final controller = StreamMessageComposerController(
        channel: channel,
        config: StreamMessageComposerConfig(fileStore: FakeFileStore()),
      )..setCommand(Command(name: 'giphy'));
      addTearDown(controller.dispose);
      late AddAttachmentsCallback onAddAttachments;
      await pumpComposer(
        tester,
        channel: channel,
        composer: StreamMessageComposer(controller: controller),
        componentBuilders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(
            messageComposerInputCenter: (_, props) {
              onAddAttachments = props.onAddAttachments;
              return const SizedBox();
            },
          ),
        ),
      );

      final added = await onAddAttachments([_voiceNote()]);
      await tester.pumpAndSettle();

      expect(added, isFalse);
      expect(find.text(DefaultTranslations.instance.attachmentNotAllowedWithCommandError), findsOneWidget);
    });

    testWidgets('reports a file store that throws and completes with false', (tester) async {
      useFakeRecordPlatform();
      final channel = composerChannel();
      final controller = StreamMessageComposerController(
        channel: channel,
        config: StreamMessageComposerConfig(fileStore: _ThrowingFileStore()),
      );
      addTearDown(controller.dispose);
      final errors = <Object>[];

      final onAddAttachments = await pumpAndCapture(
        tester,
        channel: channel,
        controller: controller,
        errors: errors,
      );

      expect(await onAddAttachments([_voiceNote()]), isFalse);
      expect(controller.value.attachments, isEmpty);
      expect(errors.single, isA<_DiskFullException>());
    });
  });
}
