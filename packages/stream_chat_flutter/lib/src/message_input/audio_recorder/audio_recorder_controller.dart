import 'dart:async';
import 'dart:ui';

import 'package:clock/clock.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';
import 'package:synchronized/synchronized.dart';

import '../../audio/audio_sampling.dart' as sampling;
import '../../utils/extensions.dart';
import '../../utils/temporary_file.dart';
import 'audio_recorder_state.dart';

/// {@template streamAudioRecorderController}
/// A controller for recording audio tracks. It provides methods to start,
/// stop, cancel and finish the recording session.
///
/// This controller uses the [AudioRecorder] to record audio tracks. It listens
/// to the recorder state changes and updates the [AudioRecorderState]
/// accordingly.
/// {@endtemplate}
class StreamAudioRecorderController extends ValueNotifier<AudioRecorderState> with DisposeAwareValueNotifier {
  /// {@macro streamAudioRecorderController}
  factory StreamAudioRecorderController({
    RecordConfig? config,
    Duration amplitudeInterval = const Duration(milliseconds: 100),
  }) {
    return StreamAudioRecorderController.raw(
      recorder: AudioRecorder(),
      amplitudeInterval: amplitudeInterval,
      config: switch (config) {
        final config? => config,
        _ => const RecordConfig(
          numChannels: 1,
          encoder: kIsWeb ? AudioEncoder.wav : AudioEncoder.aacLc,
        ),
      },
    );
  }

  /// {@macro streamAudioRecorderController}
  @visibleForTesting
  StreamAudioRecorderController.raw({
    required this.config,
    required this._recorder,
    AudioRecorderState initialState = const RecordStateIdle(),
    this._amplitudeInterval = const Duration(milliseconds: 100),
  }) : super(initialState);

  /// The configuration for the recording session.
  final RecordConfig config;

  final Duration _amplitudeInterval;

  final AudioRecorder _recorder;

  // Operations run one after another, so a second tap while the recorder is
  // still starting or stopping cannot interleave with the first.
  final _lock = Lock();

  /// Starts a new recording session.
  ///
  /// Does nothing unless the recorder is idle.
  ///
  /// If the app isn't allowed to record audio yet, the permission is requested
  /// instead, and the user starts the recording again once it is granted.
  Future<void> startRecord() {
    return _lock.synchronized(() async {
      if (value is! RecordStateIdle) return;

      final hasPermission = await _recorder.hasPermission(request: false);
      if (!hasPermission) {
        await _recorder.hasPermission(request: true);
        return;
      }

      final tempPath = await _getOutputFilePath(config.encoder);
      if (disposed) return;
      await _recorder.start(config, path: tempPath);
      if (disposed) return _recorder.cancel();

      _wasLastCancelled = false;
      _startDurationTimer();
      _listenToAmplitude();
      value = const RecordStateRecordingHold();
    });
  }

  /// Stops the current recording session, and keeps the recorded track.
  ///
  /// The track is kept in [RecordStateStopped], so it can be played back before
  /// it is sent.
  ///
  /// Does nothing unless the recorder is recording.
  ///
  /// The `name` of the recorded attachment is only used on the web.
  ///
  /// Throws a [StateError] if the recorder produces no file.
  Future<void> stopRecord({String? name}) {
    return _lock.synchronized(() async {
      final attachment = await _stopAndTakeRecording(name: name);
      if (attachment != null) value = RecordStateStopped(audioRecording: attachment);
    });
  }

  /// Ends the current recording session, and returns the recorded track.
  ///
  /// Stops the recorder if it is still recording, then goes back to
  /// [RecordStateIdle] while keeping the track's file.
  ///
  /// Returns `null` when there is nothing recorded.
  ///
  /// The `name` of the recorded attachment is only used on the web.
  ///
  /// Throws a [StateError] if the recorder produces no file.
  Future<Attachment?> finishRecord({String? name}) {
    return _lock.synchronized(() async {
      final attachment = switch (value) {
        RecordStateStopped(:final audioRecording) => audioRecording,
        _ => await _stopAndTakeRecording(name: name),
      };
      if (attachment == null) return null;

      _wasLastCancelled = false;
      value = const RecordStateIdle();
      return attachment;
    });
  }

  // Stops the recorder if it is recording, and returns the recording.
  Future<Attachment?> _stopAndTakeRecording({String? name}) async {
    if (value case final RecordStateRecording state) {
      _stopCapturing();
      final path = await _recorder.stop();
      if (path == null) {
        throw StateError(
          'Cannot finish the recording: the recorder returned no file.',
        );
      }

      final fileName = name ?? 'audio.${config.encoder.extension}';
      return state.toAttachment(path: path, name: fileName);
    }
    return null;
  }

  /// Whether the most recent return to [RecordStateIdle] was a cancellation.
  ///
  /// A cancellation discards the recorded track, while [finishRecord] keeps it.
  /// Consider reading it from a state-transition observer, where both land at
  /// [RecordStateIdle].
  bool get wasLastCancelled => _wasLastCancelled;
  bool _wasLastCancelled = false;

  /// Cancels the current recording session and discards the recorded track.
  ///
  /// Does nothing unless the recorder is recording or stopped.
  ///
  /// Consider [finishRecord] to end the session and keep the track instead.
  Future<void> cancelRecord() {
    return _lock.synchronized(() async {
      if (value is! RecordStateRecording && value is! RecordStateStopped) return;

      _stopCapturing();
      await _recorder.cancel();
      _wasLastCancelled = true;
      value = const RecordStateIdle();
    });
  }

  /// Updates the current recording session in the locked state, no longer
  /// requiring the user to hold the button.
  void lockRecord() {
    // Only lock the recorder if it is currently recording in the hold state.
    if (value case final RecordStateRecordingHold state) {
      // Update the state to recording locked.
      value = RecordStateRecordingLocked(
        duration: state.duration,
        waveform: state.waveform,
      );
    }
  }

  /// Updates the drag offset of the recording session.
  void dragRecord(Offset dragOffset) {
    // Only update the offset if it is currently recording in the hold state.
    if (value case final RecordStateRecordingHold state) {
      // Update the drag offset.
      value = state.copyWith(dragOffset: dragOffset);
    }
  }

  Timer? _infoTimer;

  /// Shows an info message to the user for the given [duration].
  ///
  /// This is useful for showing messages like "Hold to record" or "Recording".
  @Deprecated('Use StreamSnackbar via StreamSnackbarMessenger instead.')
  void showInfo(
    String message, {
    Duration duration = const Duration(seconds: 3),
  }) {
    // Only show the info message if the recorder is currently idle.
    if (value case final RecordStateIdle state) {
      // Do not show the same message if it is already being shown.
      if (state.message == message) return;

      // Cancel the previous info timer.
      _infoTimer?.cancel();
      _infoTimer = null;

      // Update the state to show the info message.
      value = RecordStateIdle(message: message);

      // Start a timer to hide the info message after the given duration.
      _infoTimer = Timer(duration, () {
        // Only hide the info message if it is still being shown.
        if (value case RecordStateIdle()) value = const RecordStateIdle();
      });
    }
  }

  /// Cancels any pending info-message timer and clears the message on
  /// [RecordStateIdle]. Counterpart to [showInfo].
  @Deprecated('Use StreamSnackbar via StreamSnackbarMessenger instead.')
  void hideInfo() {
    // Cancel the info timer.
    _infoTimer?.cancel();
    _infoTimer = null;

    // Clear the info message if it is currently being shown.
    if (value case RecordStateIdle()) value = const RecordStateIdle();
  }

  Future<String> _getOutputFilePath(AudioEncoder encoder) async {
    // Ignored on web platform.
    if (CurrentPlatform.isWeb) return '';

    // Generate a temporary path for the audio recording.
    final currentTimestamp = clock.now().millisecondsSinceEpoch;
    return temporaryFilePath('audio_$currentTimestamp.${encoder.extension}');
  }

  // Only listened to while recording: the recorder polls the platform for
  // the amplitude for as long as anything listens, recording or not.
  StreamSubscription<Amplitude>? _recorderAmplitudeSubscription;
  void _listenToAmplitude() {
    _recorderAmplitudeSubscription ??= _recorder
        .onAmplitudeChanged(_amplitudeInterval)
        .listen(_onRecorderAmplitudeChanged);
  }

  void _stopListeningToAmplitude() {
    _recorderAmplitudeSubscription?.cancel();
    _recorderAmplitudeSubscription = null;
  }

  void _stopCapturing() {
    _durationTimer?.cancel();
    _durationTimer = null;
    _stopListeningToAmplitude();
  }

  void _onRecorderAmplitudeChanged(Amplitude amplitude) {
    // Only update the waveform if the recorder is currently recording.
    if (value case final RecordStateRecording state) {
      final normalizedAmplitude = amplitude.current.normalize(-60, 0);
      final updatedWaveForm = [...state.waveform, normalizedAmplitude];
      value = state.copyWith(waveform: updatedWaveForm);
    }
  }

  Timer? _durationTimer;
  void _startDurationTimer() {
    _durationTimer ??= Timer.periodic(const Duration(seconds: 1), (_) {
      if (value case final RecordStateRecording state) {
        final updatedDuration = state.duration + const Duration(seconds: 1);
        value = state.copyWith(duration: updatedDuration);
      }
    });
  }

  @override
  void dispose() {
    _stopCapturing();
    _infoTimer?.cancel();
    _infoTimer = null;
    // Waits for an operation in progress, which may still use the recorder.
    unawaited(_lock.synchronized(_recorder.dispose));
    super.dispose();
  }
}

extension on RecordStateRecording {
  /// Converts the current recording state to an attachment.
  ///
  /// Optionally, provide a [name] for the attachment.
  ///
  /// Note: [name] only works on web platform.
  Future<Attachment> toAttachment({
    required String path,
    String? name,
  }) async {
    final attachmentFile = await XFile(path, name: name).toAttachmentFile;

    final attachment = Attachment(
      file: attachmentFile,
      type: AttachmentType.voiceRecording,
      custom: {
        'duration': duration.inMilliseconds / 1000,
        'waveform_data': sampling.resampleWaveformData(waveform, 100),
      },
    );

    return attachment;
  }
}

extension on double {
  /// Normalizes the value between the given [lowerBound] and [upperBound].
  double normalize(double lowerBound, double upperBound) {
    if (this < lowerBound) return 0;
    if (this >= upperBound) return 1;

    final delta = upperBound - lowerBound;
    return ((this - lowerBound) / delta).abs();
  }
}

extension on AudioEncoder {
  /// Returns the file extension for the audio encoder.
  String get extension {
    return switch (this) {
      AudioEncoder.opus => 'opus',
      AudioEncoder.flac => 'flac',
      AudioEncoder.wav => 'wav',
      AudioEncoder.pcm16bits => 'pcm',
      AudioEncoder.amrNb || AudioEncoder.amrWb => '3gp',
      AudioEncoder.aacLc || AudioEncoder.aacEld || AudioEncoder.aacHe => 'm4a',
    };
  }
}
