import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../fakes.dart';

class _MockAudioRecorder extends Mock implements AudioRecorder {}

class _MockRecordIos extends Mock implements RecordIos {}

class _TempPathProvider extends FakePathProviderPlatform {
  _TempPathProvider(this.path);

  final String path;

  @override
  Future<String?> getTemporaryPath() async => path;
}

void main() {
  const config = RecordConfig(numChannels: 1);

  late Directory tempDir;
  late _MockAudioRecorder recorder;
  late StreamController<Uint8List> audio;
  late StreamController<RecordState> recorderState;
  late StreamController<Amplitude> amplitude;
  late StreamAudioRecorderController controller;

  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(config);
  });

  setUp(() {
    CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
    tempDir = Directory.systemTemp.createTempSync('audio_recorder_pause_test');
    PathProviderPlatform.instance = _TempPathProvider(tempDir.path);
    RecordPlatform.instance = FakeRecordPlatform();

    audio = StreamController<Uint8List>();
    recorderState = StreamController<RecordState>.broadcast();
    amplitude = StreamController<Amplitude>.broadcast();
    recorder = _MockAudioRecorder();
    when(() => recorder.hasPermission(request: false)).thenAnswer((_) async => true);
    when(() => recorder.start(any(), path: any(named: 'path'))).thenAnswer((_) async {});
    when(() => recorder.startStream(any())).thenAnswer((_) async => audio.stream);
    when(() => recorder.onAmplitudeChanged(any())).thenAnswer((_) => amplitude.stream);
    when(() => recorder.onStateChanged()).thenAnswer((_) => recorderState.stream);
    when(() => recorder.pause()).thenAnswer((_) async {});
    when(() => recorder.resume()).thenAnswer((_) async {});
    when(() => recorder.isRecording()).thenAnswer((_) async => true);
    when(() => recorder.dispose()).thenAnswer((_) async => audio.close().ignore());
    when(() => recorder.cancel()).thenAnswer((_) async => audio.close().ignore());
    when(() => recorder.stop()).thenAnswer((_) async {
      audio.close().ignore();
      return null;
    });

    controller = StreamAudioRecorderController.raw(
      recorder: recorder,
      config: config,
    );
  });

  tearDown(() async {
    CurrentPlatform.debugCurrentPlatformOverride = null;
    controller.dispose();
    audio.close().ignore();
    recorderState.close().ignore();
    amplitude.close().ignore();
    await pumpEventQueue();
    tempDir.deleteSync(recursive: true);
  });

  Future<void> record(List<int> bytes) async {
    audio.add(Uint8List.fromList(bytes));
    await pumpEventQueue();
  }

  // Deleting is not awaited by the controller, so wait for it here.
  Future<void> untilDeleted(String path) async {
    while (File(path).existsSync()) {
      await pumpEventQueue();
    }
  }

  test('pauseRecord makes what was recorded so far available', () async {
    await controller.startRecord();
    await record([1, 2]);
    await record([3]);

    await controller.pauseRecord();

    final state = controller.value as RecordStatePaused;
    expect(state.audioRecording.file?.bytes, [1, 2, 3]);
  });

  test('pauseRecord pauses the recorder without stopping it', () async {
    await controller.startRecord();

    await controller.pauseRecord();

    verify(() => recorder.pause()).called(1);
    verifyNever(() => recorder.stop());
  });

  test('pauseRecord pauses a recording that has no audio yet', () async {
    await controller.startRecord();

    await controller.pauseRecord();

    expect(controller.value, isA<RecordStatePaused>());
  });

  test('startRecord creates the folder for the recording when it is missing', () async {
    PathProviderPlatform.instance = _TempPathProvider('${tempDir.path}/missing');

    await controller.startRecord();

    expect(controller.value, isA<RecordStateRecording>());
  });

  test('a paused recording has the duration and waveform recorded so far', () async {
    await controller.startRecord();
    controller.value = const RecordStateRecordingLocked(
      duration: Duration(seconds: 4),
      waveform: [0.1, 0.2],
    );

    await controller.pauseRecord();

    final state = controller.value as RecordStatePaused;
    expect(state.audioRecording.custom['duration'], 4);
    expect(state.audioRecording.custom['waveform_data'], contains(0.2));
  });

  test('stops listening for amplitude while paused', () async {
    await controller.startRecord();

    await controller.pauseRecord();

    expect(amplitude.hasListener, isFalse);
  });

  test('resumeRecord continues the same recording', () async {
    await controller.startRecord();
    await record([1, 2]);
    await controller.pauseRecord();

    await controller.resumeRecord();
    await record([3, 4]);
    await controller.pauseRecord();

    final state = controller.value as RecordStatePaused;
    expect(state.audioRecording.file?.bytes, [1, 2, 3, 4]);
  });

  test('resumeRecord keeps the duration and waveform', () async {
    await controller.startRecord();
    controller.value = const RecordStateRecordingLocked(
      duration: Duration(seconds: 4),
      waveform: [0.1, 0.2],
    );
    await controller.pauseRecord();
    await controller.resumeRecord();

    final state = controller.value as RecordStateRecordingLocked;
    expect(state.duration, const Duration(seconds: 4));
    expect(state.waveform, [0.1, 0.2]);
  });

  test('a resumed recording counts on from the duration it was paused at', () async {
    const recorded = Duration(seconds: 4);
    await controller.startRecord();
    controller.value = const RecordStateRecordingLocked(duration: recorded);
    await controller.pauseRecord();
    await controller.resumeRecord();

    final counted = Completer<Duration>();
    controller.addListener(() {
      final duration = (controller.value as RecordStateRecording).duration;
      if (duration != recorded && !counted.isCompleted) counted.complete(duration);
    });

    expect(await counted.future, greaterThan(recorded));
  });

  test('a resumed recording keeps adding to its waveform', () async {
    await controller.startRecord();
    amplitude.add(Amplitude(current: -30, max: 0));
    await pumpEventQueue();
    await controller.pauseRecord();
    await controller.resumeRecord();

    amplitude.add(Amplitude(current: -30, max: 0));
    await pumpEventQueue();

    final state = controller.value as RecordStateRecording;
    expect(state.waveform, [0.5, 0.5]);
  });

  test('a recording resumed right after pausing keeps recording', () async {
    // The recorder also reports a pause that the user asked for.
    when(() => recorder.pause()).thenAnswer((_) async {
      scheduleMicrotask(() => recorderState.add(RecordState.pause));
    });
    await controller.startRecord();
    await controller.pauseRecord();

    await controller.resumeRecord();
    await pumpEventQueue();

    expect(controller.value, isA<RecordStateRecordingLocked>());
  });

  test('finishRecord returns the whole recording after a resume', () async {
    await controller.startRecord();
    await record([1, 2]);
    await controller.pauseRecord();
    await controller.resumeRecord();
    await record([3]);

    final recording = await controller.finishRecord();

    expect(recording?.file?.bytes, [1, 2, 3]);
  });

  for (final platform in [PlatformType.android, PlatformType.ios, PlatformType.macOS]) {
    test('records an AAC file on ${platform.name}', () async {
      CurrentPlatform.debugCurrentPlatformOverride = platform;
      await controller.startRecord();
      await record([1]);

      final recording = await controller.finishRecord();

      expect(recording?.mimeType, 'audio/aac');
    });
  }

  test('finishRecord stops the recorder when the recording is paused', () async {
    await controller.startRecord();
    await record([1, 2]);
    await controller.pauseRecord();

    final recording = await controller.finishRecord();

    expect(recording?.file?.bytes, [1, 2]);
    verify(() => recorder.stop()).called(1);
  });

  test('finishRecord keeps the duration of a paused recording', () async {
    await controller.startRecord();
    controller.value = const RecordStateRecordingLocked(duration: Duration(seconds: 4));
    await controller.pauseRecord();

    final recording = await controller.finishRecord();

    expect(recording?.custom['duration'], 4);
  });

  test('finishRecord throws when the audio could not be saved', () async {
    await controller.startRecord();
    tempDir.deleteSync(recursive: true);
    addTearDown(tempDir.createSync);
    await record([1]);

    await expectLater(controller.finishRecord(), throwsA(isA<FileSystemException>()));
  });

  test('finishRecord includes audio that arrives after the recorder stops', () async {
    when(() => recorder.stop()).thenAnswer((_) async => null);
    await controller.startRecord();
    await record([1]);

    final finishing = controller.finishRecord();
    // Long enough for the file to be read too early, if nothing waits for it.
    await pumpEventQueue(times: 500);
    await record([9]);
    await audio.close();
    final recording = await finishing;

    expect(recording?.file?.bytes, [1, 9]);
  });

  test('stopRecord ends the recording without a way to resume it', () async {
    await controller.startRecord();
    await record([1]);

    await controller.stopRecord();

    expect(controller.value, isNot(isA<RecordStatePaused>()));
    expect(controller.value, isA<RecordStateStopped>());
  });

  test('stopRecord ends a paused recording', () async {
    await controller.startRecord();
    await record([1]);
    await controller.pauseRecord();

    await controller.stopRecord();

    expect(controller.value, isNot(isA<RecordStatePaused>()));
    expect(controller.value, isA<RecordStateStopped>());
    verify(() => recorder.stop()).called(1);
  });

  test('an interruption pauses the recording so it can be resumed', () async {
    await controller.startRecord();
    await record([1]);

    final paused = Completer<void>();
    controller.addListener(() {
      if (controller.value is RecordStatePaused) paused.complete();
    });
    recorderState.add(RecordState.pause);
    await paused.future;
    await controller.resumeRecord();

    expect(controller.value, isA<RecordStateRecordingLocked>());
    verifyNever(() => recorder.stop());
  });

  test('an interruption pauses a recording that was resumed', () async {
    await controller.startRecord();
    await record([1]);
    await controller.pauseRecord();
    await controller.resumeRecord();

    final paused = Completer<void>();
    controller.addListener(() {
      if (controller.value is RecordStatePaused) paused.complete();
    });
    recorderState.add(RecordState.pause);

    await expectLater(paused.future, completes);
  });

  test('an interruption cancels a recording that cannot be read', () async {
    await controller.startRecord();
    tempDir.deleteSync(recursive: true);
    addTearDown(tempDir.createSync);

    final canceled = Completer<void>();
    controller.addListener(() {
      if (controller.value is RecordStateIdle) canceled.complete();
    });
    recorderState.add(RecordState.pause);

    await expectLater(canceled.future, completes);
  });

  test('cancelRecord cancels the recorder when the recording is paused', () async {
    await controller.startRecord();
    await controller.pauseRecord();

    await controller.cancelRecord();

    expect(controller.value, isA<RecordStateIdle>());
    verify(() => recorder.cancel()).called(1);
  });

  test('cancelRecord stops the recorder when it keeps a paused recording', () async {
    await controller.startRecord();
    await record([1]);
    await controller.pauseRecord();
    final path = (controller.value as RecordStatePaused).audioRecording.file!.path!;

    await controller.cancelRecord(discardTrack: false);

    expect(controller.value, isA<RecordStateIdle>());
    expect(File(path).readAsBytesSync(), [1]);
    verify(() => recorder.stop()).called(1);
    verifyNever(() => recorder.cancel());
  });

  test('cancelRecord does not stop a finished recording again', () async {
    await controller.startRecord();
    await controller.pauseRecord();
    await controller.finishRecord();

    await controller.cancelRecord(discardTrack: false);

    expect(controller.value, isA<RecordStateIdle>());
    verify(() => recorder.stop()).called(1);
  });

  test('cancelRecord deletes the recording when it is paused', () async {
    await controller.startRecord();
    await record([1]);
    await controller.pauseRecord();
    final path = (controller.value as RecordStatePaused).audioRecording.file!.path!;
    expect(File(path).existsSync(), isTrue);

    await controller.cancelRecord();
    await untilDeleted(path);
  });

  test('disposing the controller deletes an unfinished recording', () async {
    final controller = StreamAudioRecorderController.raw(
      recorder: recorder,
      config: config,
    );
    await controller.startRecord();
    await controller.pauseRecord();
    final path = (controller.value as RecordStatePaused).audioRecording.file!.path!;

    controller.dispose();
    await untilDeleted(path);
  });

  test('a recording canceled while it pauses does not come back', () async {
    await controller.startRecord();
    await record([1]);

    final pausing = controller.pauseRecord();
    await controller.cancelRecord();
    await pausing;

    expect(controller.value, isA<RecordStateIdle>());
  });

  test('a recording finished while it resumes does not go back to recording', () async {
    final resuming = Completer<void>();
    when(() => recorder.resume()).thenAnswer((_) => resuming.future);
    await controller.startRecord();
    await record([1]);
    await controller.pauseRecord();

    final resumed = controller.resumeRecord();
    await controller.finishRecord();
    resuming.complete();
    await resumed;

    expect(controller.value, isNot(isA<RecordStateRecording>()));
  });

  test('resuming keeps the recording when the recorder has already ended', () async {
    await controller.startRecord();
    await record([1, 2]);
    await controller.pauseRecord();
    when(() => recorder.isRecording()).thenAnswer((_) async => false);

    await controller.resumeRecord();

    expect(controller.value, isNot(isA<RecordStatePaused>()));
    final state = controller.value as RecordStateStopped;
    expect(state.audioRecording.file?.bytes, [1, 2]);
  });

  test('the duration includes time during which the app was busy', () async {
    await controller.startRecord();
    await Future<void>.delayed(const Duration(milliseconds: 150));

    sleep(const Duration(milliseconds: 500));
    await Future<void>.delayed(const Duration(milliseconds: 150));

    final state = controller.value as RecordStateRecording;
    expect(state.duration, greaterThanOrEqualTo(const Duration(milliseconds: 700)));
  });

  test('the duration includes time between whole seconds', () {
    fakeAsync((async) {
      controller.startRecord();
      async
        ..flushMicrotasks()
        ..elapse(const Duration(milliseconds: 1700));

      final state = controller.value as RecordStateRecording;
      expect(state.duration, const Duration(milliseconds: 1700));
    });
  });

  test('restores the iOS audio session before resuming', () async {
    CurrentPlatform.debugCurrentPlatformOverride = PlatformType.ios;
    final ios = _MockRecordIos();
    when(() => recorder.ios).thenReturn(ios);
    when(() => ios.setAudioSessionCategory(options: any(named: 'options'))).thenAnswer((_) async {});
    when(() => ios.setAudioSessionActive(true)).thenAnswer((_) async {});
    await controller.startRecord();
    await controller.pauseRecord();

    await controller.resumeRecord();

    verifyInOrder([
      () => ios.setAudioSessionCategory(
        options: const [.defaultToSpeaker, .allowBluetooth, .allowBluetoothA2DP],
      ),
      () => ios.setAudioSessionActive(true),
      () => recorder.resume(),
    ]);
  });

  RecordConfig defaultConfig(PlatformType platform) {
    CurrentPlatform.debugCurrentPlatformOverride = platform;
    final controller = StreamAudioRecorderController();
    addTearDown(controller.dispose);
    return controller.config;
  }

  for (final platform in [PlatformType.android, PlatformType.ios, PlatformType.macOS]) {
    test('records at 32 kbps by default on ${platform.name}', () {
      expect(defaultConfig(platform).bitRate, 32000);
    });

    test('records in mono by default on ${platform.name}', () {
      expect(defaultConfig(platform).numChannels, 1);
    });
  }

  for (final platform in [PlatformType.android, PlatformType.macOS]) {
    test('records at 16 kHz by default on ${platform.name}', () {
      expect(defaultConfig(platform).sampleRate, 16000);
    });
  }

  for (final platform in [PlatformType.windows, PlatformType.linux]) {
    test("records at the recorder's default rates on ${platform.name}", () {
      final config = defaultConfig(platform);
      expect(config.bitRate, const RecordConfig().bitRate);
      expect(config.sampleRate, const RecordConfig().sampleRate);
    });
  }

  test("records at the recorder's default sample rate on iOS", () {
    expect(defaultConfig(PlatformType.ios).sampleRate, const RecordConfig().sampleRate);
  });

  test('records uncompressed audio by default on web', () {
    expect(defaultConfig(PlatformType.web).encoder, AudioEncoder.wav);
  });

  for (final platform in [PlatformType.ios, PlatformType.macOS]) {
    test('a recording can be paused on ${platform.name}', () async {
      CurrentPlatform.debugCurrentPlatformOverride = platform;
      await controller.startRecord();

      await controller.pauseRecord();

      expect(controller.value, isA<RecordStatePaused>());
    });
  }

  group('records without pausing', () {
    Future<void> expectCannotPause({RecordConfig config = config}) async {
      final controller = StreamAudioRecorderController.raw(
        recorder: recorder,
        config: config,
      );
      addTearDown(controller.dispose);

      await controller.startRecord();
      await controller.pauseRecord();

      expect(controller.value, isA<RecordStateRecording>());
      verify(() => recorder.start(config, path: any(named: 'path'))).called(1);
      verifyNever(() => recorder.startStream(any()));
    }

    for (final platform in [PlatformType.web, PlatformType.windows, PlatformType.linux]) {
      test('on ${platform.name}', () {
        CurrentPlatform.debugCurrentPlatformOverride = platform;
        return expectCannotPause();
      });
    }

    test('when the encoder is not AAC-LC', () {
      return expectCannotPause(config: const RecordConfig(encoder: .wav));
    });

    test('when Android uses the legacy recorder', () {
      return expectCannotPause(
        config: const RecordConfig(androidConfig: AndroidRecordConfig(useLegacy: true)),
      );
    });

    test('when the recorder resumes by itself after an interruption', () {
      return expectCannotPause(config: const RecordConfig(audioInterruption: .pauseResume));
    });
  });
}
