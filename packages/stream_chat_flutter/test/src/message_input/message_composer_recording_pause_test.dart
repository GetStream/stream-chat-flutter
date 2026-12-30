import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_portal/flutter_portal.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/src/message_input/stream_chat_message_input.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import 'message_composer_harness.dart';

class _MockAudioRecorder extends Mock implements AudioRecorder {}

class _TempPathProvider extends FakePathProviderPlatform {
  _TempPathProvider(this.path);

  final String path;

  @override
  Future<String?> getTemporaryPath() async => path;
}

void main() {
  const pauseButton = ValueKey('pause-record-button');
  const resumeButton = ValueKey('resume-record-button');
  const stopButton = ValueKey('stop-record-button');

  late Directory tempDir;
  late StreamController<Uint8List> audio;
  late _MockAudioRecorder recorder;

  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(const RecordConfig());
  });

  setUp(() {
    CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
    tempDir = Directory.systemTemp.createTempSync('recording_pause_test');
    PathProviderPlatform.instance = _TempPathProvider(tempDir.path);

    audio = StreamController<Uint8List>();
    recorder = _MockAudioRecorder();
    when(() => recorder.hasPermission(request: false)).thenAnswer((_) async => true);
    when(() => recorder.start(any(), path: any(named: 'path'))).thenAnswer((_) async {});
    when(() => recorder.startStream(any())).thenAnswer((_) async => audio.stream);
    when(() => recorder.onAmplitudeChanged(any())).thenAnswer((_) => const Stream.empty());
    when(() => recorder.onStateChanged()).thenAnswer((_) => const Stream.empty());
    when(() => recorder.pause()).thenAnswer((_) async {});
    when(() => recorder.resume()).thenAnswer((_) async {});
    when(() => recorder.isRecording()).thenAnswer((_) async => true);
    when(() => recorder.dispose()).thenAnswer((_) async {});
  });

  tearDown(() {
    CurrentPlatform.debugCurrentPlatformOverride = null;
    audio.close().ignore();
    tempDir.deleteSync(recursive: true);
  });

  Future<StreamAudioRecorderController> pumpLockedRecording(
    WidgetTester tester, {
    required bool enablePause,
    AudioRecorderFeedback feedback = const AudioRecorderFeedback.disabled(),
  }) async {
    final controller = StreamAudioRecorderController.raw(
      recorder: recorder,
      config: const RecordConfig(numChannels: 1),
    );
    addTearDown(controller.dispose);

    await tester.runAsync(controller.startRecord);
    controller.lockRecord();

    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Portal(child: child!),
        home: Scaffold(
          body: StreamChatMessageInput(
            onSendPressed: () {},
            audioRecorderController: controller,
            enableVoiceRecordingPause: enablePause,
            feedback: feedback,
          ),
        ),
      ),
    );
    return controller;
  }

  Future<void> tapAndWaitFor<T extends AudioRecorderState>(
    WidgetTester tester,
    StreamAudioRecorderController controller,
    ValueKey<String> button,
  ) async {
    await tester.runAsync(() async {
      final changed = Completer<void>();
      void onChanged() {
        if (controller.value is T && !changed.isCompleted) changed.complete();
      }

      controller.addListener(onChanged);
      await tester.tap(find.byKey(button));
      await changed.future;
      controller.removeListener(onChanged);
    });
    await tester.pump();
  }

  testWidgets('a locked recording shows the stop button when pausing is off', (tester) async {
    await pumpLockedRecording(tester, enablePause: false);

    expect(find.byKey(stopButton), findsOneWidget);
    expect(find.byKey(pauseButton), findsNothing);
  });

  testWidgets('a locked recording shows the pause button instead of stop when pausing is on', (tester) async {
    await pumpLockedRecording(tester, enablePause: true);

    expect(find.byKey(pauseButton), findsOneWidget);
    expect(find.byTooltip('Pause recording'), findsOneWidget);
    expect(find.byKey(stopButton), findsNothing);
  });

  testWidgets('a locked recording shows the stop button on platforms that cannot pause', (tester) async {
    CurrentPlatform.debugCurrentPlatformOverride = PlatformType.windows;
    await pumpLockedRecording(tester, enablePause: true);

    expect(find.byKey(stopButton), findsOneWidget);
    expect(find.byKey(pauseButton), findsNothing);
  });

  testWidgets('a paused recording has no resume button when pausing is off', (tester) async {
    final controller = await pumpLockedRecording(tester, enablePause: false);

    await tester.runAsync(controller.pauseRecord);
    await tester.pump();

    expect(controller.value, isA<RecordStatePaused>());
    expect(find.byKey(const ValueKey('finish-record-button')), findsOneWidget);
    expect(find.byKey(resumeButton), findsNothing);
  });

  testWidgets('tapping pause gives the pause feedback', (tester) async {
    var pauseCount = 0;
    final feedback = AudioRecorderFeedbackWrapper(onPause: (_) async => pauseCount++);
    final controller = await pumpLockedRecording(tester, enablePause: true, feedback: feedback);

    await tapAndWaitFor<RecordStatePaused>(tester, controller, pauseButton);

    expect(pauseCount, 1);
  });

  testWidgets('tapping pause shows the resume button', (tester) async {
    final controller = await pumpLockedRecording(tester, enablePause: true);

    await tapAndWaitFor<RecordStatePaused>(tester, controller, pauseButton);

    expect(find.byKey(resumeButton), findsOneWidget);
    expect(find.byTooltip('Resume recording'), findsOneWidget);
    expect(find.byKey(pauseButton), findsNothing);
  });

  testWidgets('tapping resume goes back to the locked recording', (tester) async {
    final controller = await pumpLockedRecording(tester, enablePause: true);
    await tapAndWaitFor<RecordStatePaused>(tester, controller, pauseButton);

    await tapAndWaitFor<RecordStateRecordingLocked>(tester, controller, resumeButton);

    expect(find.byKey(pauseButton), findsOneWidget);
    expect(find.byKey(resumeButton), findsNothing);
    verify(() => recorder.resume()).called(1);
  });

  testWidgets('a stopped recording has no resume button', (tester) async {
    final controller = StreamAudioRecorderController.raw(
      recorder: recorder,
      config: const RecordConfig(numChannels: 1),
      initialState: RecordStateStopped(
        audioRecording: Attachment(
          type: AttachmentType.voiceRecording,
          file: AttachmentFile(size: 3, path: '${tempDir.path}/audio.aac'),
        ),
      ),
    );
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => Portal(child: child!),
        home: Scaffold(
          body: StreamChatMessageInput(
            onSendPressed: () {},
            audioRecorderController: controller,
            enableVoiceRecordingPause: true,
          ),
        ),
      ),
    );

    expect(find.byKey(const ValueKey('finish-record-button')), findsOneWidget);
    expect(find.byKey(resumeButton), findsNothing);
  });

  testWidgets('recordings cannot be paused by default', (tester) async {
    useFakeRecordPlatform();

    await pumpComposer(tester, composer: StreamMessageComposer());

    final input = tester.widget<StreamChatMessageInput>(find.byType(StreamChatMessageInput));
    expect(input.enableVoiceRecordingPause, isFalse);
  });

  testWidgets('enableVoiceRecordingPause lets the user pause recordings', (tester) async {
    useFakeRecordPlatform();

    await pumpComposer(tester, composer: StreamMessageComposer(enableVoiceRecordingPause: true));

    final input = tester.widget<StreamChatMessageInput>(find.byType(StreamChatMessageInput));
    expect(input.enableVoiceRecordingPause, isTrue);
  });
}
