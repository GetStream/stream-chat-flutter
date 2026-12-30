// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:record/record.dart';
import 'package:rxdart/rxdart.dart';
import 'package:stream_chat_flutter/src/message_input/audio_recorder/audio_recorder_controller.dart';
import 'package:stream_chat_flutter/src/message_input/audio_recorder/audio_recorder_state.dart';

import '../../fakes.dart';

class MockAudioRecorder extends Mock implements AudioRecorder {}

class MockAmplitude extends Mock implements Amplitude {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockAudioRecorder mockRecorder;
  // Not pausable, so the recorder writes the file itself on every platform.
  const config = RecordConfig(encoder: .wav, numChannels: 1);
  late StreamAudioRecorderController controller;
  late PublishSubject<Amplitude> amplitudeController;
  late PublishSubject<RecordState> recorderStateController;

  setUpAll(() {
    registerFallbackValue(Duration.zero);
    registerFallbackValue(const RecordConfig());
  });

  setUp(() {
    PathProviderPlatform.instance = FakePathProviderPlatform();

    mockRecorder = MockAudioRecorder();
    when(() => mockRecorder.dispose()).thenAnswer((_) async {});

    amplitudeController = PublishSubject<Amplitude>();
    when(() => mockRecorder.onAmplitudeChanged(any())).thenAnswer((_) => amplitudeController.stream);

    recorderStateController = PublishSubject<RecordState>();
    when(() => mockRecorder.onStateChanged()).thenAnswer((_) => recorderStateController.stream);

    controller = StreamAudioRecorderController.raw(
      config: config,
      recorder: mockRecorder,
    );
  });

  tearDown(() {
    amplitudeController.close();
    recorderStateController.close();
    controller.dispose();
  });

  test('initial state should be idle', () {
    expect(controller.value, isA<RecordStateIdle>());
  });

  test('does not listen for amplitude before a recording starts', () {
    verifyNever(() => mockRecorder.onAmplitudeChanged(any()));
  });

  group('startRecord', () {
    setUp(() {
      when(() => mockRecorder.start(config, path: any(named: 'path'))).thenAnswer((_) async {});
    });

    test(
      'starts recording when permission is already granted',
      () async {
        when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);

        await controller.startRecord();

        expect(controller.value, isA<RecordStateRecordingHold>());
        verify(() => mockRecorder.start(config, path: any(named: 'path')));
        // Should not prompt for permission when already granted.
        verifyNever(() => mockRecorder.hasPermission(request: true));
      },
    );

    test('does not start recording when permission is not pre-granted', () async {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => false);
      when(() => mockRecorder.hasPermission(request: true)).thenAnswer((_) async => false);

      await controller.startRecord();

      expect(controller.value, isA<RecordStateIdle>());
      verifyNever(() => mockRecorder.start(config, path: any(named: 'path')));
    });

    test('listens for amplitude once the recording starts', () async {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);

      await controller.startRecord();

      expect(amplitudeController.hasListener, isTrue);
    });

    test('does not listen for amplitude when permission is denied', () async {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => false);
      when(() => mockRecorder.hasPermission(request: true)).thenAnswer((_) async => false);

      await controller.startRecord();

      verifyNever(() => mockRecorder.onAmplitudeChanged(any()));
    });

    test('requests permission when not pre-granted', () async {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => false);
      when(() => mockRecorder.hasPermission(request: true)).thenAnswer((_) async => false);

      await controller.startRecord();

      // Should first check without prompting, then prompt the user.
      verify(() => mockRecorder.hasPermission(request: false)).called(1);
      verify(() => mockRecorder.hasPermission(request: true)).called(1);
    });
  });

  group('stopRecord', () {
    const pathPrefix = './test/src/message_input/audio_recorder/assets';
    const testPath = '$pathPrefix/audio.m4a';

    setUp(() async {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);
      when(() => mockRecorder.stop()).thenAnswer((_) async => testPath);
      when(() => mockRecorder.start(config, path: any(named: 'path'))).thenAnswer((_) async {});
    });

    test('stops recording and updates state to stopped', () async {
      await controller.startRecord();
      await controller.stopRecord();

      expect(controller.value, isA<RecordStateStopped>());
      verify(() => mockRecorder.stop()).called(1);
    });

    test('stops listening for amplitude', () async {
      await controller.startRecord();
      await controller.stopRecord();

      expect(amplitudeController.hasListener, isFalse);
    });

    test('stops listening for recorder state changes', () async {
      await controller.startRecord();
      await controller.stopRecord();

      expect(recorderStateController.hasListener, isFalse);
    });

    test('updates the waveform on the next recording', () async {
      when(() => mockRecorder.cancel()).thenAnswer((_) async {});
      final amplitude = MockAmplitude();
      when(() => amplitude.current).thenReturn(-30);

      await controller.startRecord();
      await controller.stopRecord();
      await controller.cancelRecord();
      await controller.startRecord();
      amplitudeController.add(amplitude);
      await Future<void>.delayed(Duration.zero);

      expect((controller.value as RecordStateRecording).waveform, isNotEmpty);
    });

    test('includes duration and waveform in stopped state', () async {
      // Simulate some recording time and amplitude changes
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: config,
        initialState: const RecordStateRecordingHold(
          duration: Duration(seconds: 5),
          waveform: [0.5, 0.6, 0.7],
        ),
      );

      await controller.startRecord();
      await controller.stopRecord();

      final stoppedState = controller.value as RecordStateStopped;
      expect(stoppedState.audioRecording.custom['duration'], isNotNull);
      expect(stoppedState.audioRecording.custom['waveform_data'], isNotNull);
    });
  });

  group('cancelRecord', () {
    setUp(() {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);
      when(() => mockRecorder.cancel()).thenAnswer((_) async {});
      when(() => mockRecorder.start(config, path: any(named: 'path'))).thenAnswer((_) async {});
    });

    test('cancels recording and returns to idle state', () async {
      await controller.startRecord();
      await controller.cancelRecord();

      expect(controller.value, isA<RecordStateIdle>());
      verify(() => mockRecorder.cancel()).called(1);
    });

    test('stops listening for amplitude', () async {
      await controller.startRecord();
      await controller.cancelRecord();

      expect(amplitudeController.hasListener, isFalse);
    });

    test('returns to idle and rethrows when discarding the track fails', () async {
      when(() => mockRecorder.cancel()).thenAnswer((_) async => throw Exception('cancel failed'));
      await controller.startRecord();

      await expectLater(controller.cancelRecord, throwsA(isA<Exception>()));
      expect(controller.value, isA<RecordStateIdle>());
    });

    test("does not count the canceled recording's time toward the next one", () {
      fakeAsync((async) {
        controller.startRecord();
        async.flushMicrotasks();
        async.elapse(const Duration(milliseconds: 500));

        controller.cancelRecord();
        async.flushMicrotasks();
        controller.startRecord();
        async.flushMicrotasks();
        async.elapse(const Duration(milliseconds: 600));

        final state = controller.value as RecordStateRecording;
        expect(state.duration, const Duration(milliseconds: 600));
      });
    });
  });

  test('finishRecord stops listening for amplitude', () async {
    when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);
    when(() => mockRecorder.start(config, path: any(named: 'path'))).thenAnswer((_) async {});
    when(() => mockRecorder.stop()).thenAnswer((_) async => './test/src/message_input/audio_recorder/assets/audio.m4a');

    await controller.startRecord();
    await controller.finishRecord();

    expect(amplitudeController.hasListener, isFalse);
  });

  group('lockRecord', () {
    test('transitions from hold to locked state', () async {
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: config,
        initialState: const RecordStateRecordingHold(),
      );

      controller.lockRecord();

      expect(controller.value, isA<RecordStateRecordingLocked>());
    });

    test('preserves duration and waveform when locking', () async {
      const duration = Duration(seconds: 3);
      final waveform = [0.1, 0.2, 0.3];

      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: config,
        initialState: RecordStateRecordingHold(
          duration: duration,
          waveform: waveform,
        ),
      );

      controller.lockRecord();

      final lockedState = controller.value as RecordStateRecordingLocked;
      expect(lockedState.duration, duration);
      expect(lockedState.waveform, waveform);
    });
  });

  group('dragRecord', () {
    test('updates drag offset in hold state', () async {
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: config,
        initialState: const RecordStateRecordingHold(),
      );

      const dragOffset = Offset(10, 20);
      controller.dragRecord(dragOffset);

      final holdState = controller.value as RecordStateRecordingHold;
      expect(holdState.dragOffset, dragOffset);
    });
  });

  group('showInfo', () {
    test('shows info message in idle state', () {
      const message = 'Test Message';
      controller.showInfo(message);

      final idleState = controller.value as RecordStateIdle;
      expect(idleState.message, message);
    });

    test('clears info message after duration', () async {
      const message = 'Test Message';
      controller.showInfo(message, duration: const Duration(milliseconds: 100));

      await Future.delayed(const Duration(milliseconds: 150));

      final idleState = controller.value as RecordStateIdle;
      expect(idleState.message, isNull);
    });
  });

  group('hideInfo', () {
    test('clears the info message immediately', () {
      controller.showInfo('Test Message');
      expect((controller.value as RecordStateIdle).message, 'Test Message');

      controller.hideInfo();

      expect((controller.value as RecordStateIdle).message, isNull);
    });

    test('cancels the pending auto-clear timer', () async {
      controller.showInfo('Test Message', duration: const Duration(milliseconds: 100));
      expect((controller.value as RecordStateIdle).message, 'Test Message');

      controller.hideInfo();
      controller.showInfo('Other Message', duration: const Duration(seconds: 5));
      expect((controller.value as RecordStateIdle).message, 'Other Message');

      // Wait past the original (now-canceled) timer; the new message must
      // still be present.
      await Future.delayed(const Duration(milliseconds: 150));
      expect((controller.value as RecordStateIdle).message, 'Other Message');
    });

    test('is a no-op when no info message is being shown', () {
      controller.hideInfo();
      expect((controller.value as RecordStateIdle).message, isNull);
    });
  });

  group('when the platform pauses the recorder', () {
    const testPath = './test/src/message_input/audio_recorder/assets/audio.m4a';

    setUp(() {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);
      when(() => mockRecorder.start(any(), path: any(named: 'path'))).thenAnswer((_) async {});
      when(() => mockRecorder.stop()).thenAnswer((_) async => testPath);
      when(() => mockRecorder.cancel()).thenAnswer((_) async {});
    });

    test('stops a locked recording for review', () async {
      await controller.startRecord();
      controller.lockRecord();

      recorderStateController.add(RecordState.pause);
      await _until<RecordStateStopped>(controller);

      expect(controller.value, isA<RecordStateStopped>());
      verify(() => mockRecorder.stop()).called(1);
    });

    test('stops a held recording for review', () async {
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await _until<RecordStateStopped>(controller);

      expect(controller.value, isA<RecordStateStopped>());
    });

    test('stops listening for recorder state changes', () async {
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();

      expect(recorderStateController.hasListener, isFalse);
    });

    test('gives a concurrent finish the recording without stopping twice', () async {
      final stopping = Completer<String?>();
      when(() => mockRecorder.stop()).thenAnswer((_) => stopping.future);
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();
      final finished = controller.finishRecord();
      stopping.complete(testPath);

      expect(await finished, isNotNull);
      verify(() => mockRecorder.stop()).called(1);
    });

    test('does not reopen a recording finished while it was stopping', () async {
      final stopping = Completer<String?>();
      when(() => mockRecorder.stop()).thenAnswer((_) => stopping.future);
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();
      final finished = controller.finishRecord();
      await controller.cancelRecord(discardTrack: false);
      stopping.complete(testPath);
      await finished;
      await pumpEventQueue();

      expect(controller.value, isA<RecordStateIdle>());
    });

    test('returns to idle when the recorder returns no recording', () async {
      when(() => mockRecorder.stop()).thenAnswer((_) async => null);
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await _until<RecordStateIdle>(controller);

      expect(controller.value, isA<RecordStateIdle>());
    });

    test('returns to idle when the recorder fails to stop', () async {
      when(() => mockRecorder.stop()).thenAnswer((_) async => throw Exception('stop failed'));
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await _until<RecordStateIdle>(controller);

      expect(controller.value, isA<RecordStateIdle>());
    });

    test('returns to idle when the recorder also fails to cancel', () async {
      when(() => mockRecorder.stop()).thenAnswer((_) async => throw Exception('stop failed'));
      when(() => mockRecorder.cancel()).thenAnswer((_) async => throw Exception('cancel failed'));
      await controller.startRecord();

      recorderStateController.add(RecordState.pause);
      await _until<RecordStateIdle>(controller);

      expect(controller.value, isA<RecordStateIdle>());
    });

    test('keeps recording when the platform resumes it', () async {
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: const RecordConfig(audioInterruption: .pauseResume),
      );
      addTearDown(controller.dispose);

      await controller.startRecord();
      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();

      expect(controller.value, isA<RecordStateRecording>());
      verifyNever(() => mockRecorder.stop());
    });

    test('stops listening for amplitude while paused', () async {
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: const RecordConfig(audioInterruption: .pauseResume),
      );
      addTearDown(controller.dispose);

      await controller.startRecord();
      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();

      expect(amplitudeController.hasListener, isFalse);
    });

    test('listens for amplitude again when the platform resumes', () async {
      final controller = StreamAudioRecorderController.raw(
        recorder: mockRecorder,
        config: const RecordConfig(audioInterruption: .pauseResume),
      );
      addTearDown(controller.dispose);

      await controller.startRecord();
      recorderStateController.add(RecordState.pause);
      await pumpEventQueue();
      recorderStateController.add(RecordState.record);
      await pumpEventQueue();

      expect(amplitudeController.hasListener, isTrue);
    });

    test('leaves the paused time out of the duration', () {
      fakeAsync((async) {
        final controller = StreamAudioRecorderController.raw(
          recorder: mockRecorder,
          config: const RecordConfig(audioInterruption: .pauseResume),
        );
        addTearDown(controller.dispose);

        controller.startRecord();
        async.flushMicrotasks();

        async.elapse(const Duration(seconds: 2));
        recorderStateController.add(RecordState.pause);
        async.flushMicrotasks();
        async.elapse(const Duration(seconds: 5));
        recorderStateController.add(RecordState.record);
        async.flushMicrotasks();
        async.elapse(const Duration(seconds: 1));

        final state = controller.value as RecordStateRecording;
        expect(state.duration, const Duration(seconds: 3));
      });
    });
  });

  group('amplitude changes', () {
    setUp(() {
      when(() => mockRecorder.hasPermission(request: false)).thenAnswer((_) async => true);
      when(() => mockRecorder.start(config, path: any(named: 'path'))).thenAnswer((_) async {});
    });

    test('updates waveform data when amplitude changes', () async {
      await controller.startRecord();

      final mockAmplitude = MockAmplitude();
      when(() => mockAmplitude.current).thenReturn(-30);
      amplitudeController.add(mockAmplitude);

      // Allow the stream to process
      await Future.delayed(Duration.zero);

      final recordingState = controller.value as RecordStateRecording;
      expect(recordingState.waveform, isNotEmpty);
    });
  });
}

// Stopping reads the recording from disk, which pumping the event queue does
// not wait for.
Future<void> _until<T extends AudioRecorderState>(
  StreamAudioRecorderController controller,
) {
  if (controller.value is T) return Future.value();

  final reached = Completer<void>();
  void listener() {
    if (controller.value is! T) return;
    controller.removeListener(listener);
    reached.complete();
  }

  controller.addListener(listener);
  return reached.future;
}
