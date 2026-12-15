import 'dart:async';
import 'dart:ui';

import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../../audio/audio_sampling.dart' as sampling;
import '../../utils/extensions.dart';
import 'audio_recorder_state.dart';

/// {@template streamAudioRecorderController}
/// A controller for recording audio tracks. It provides methods to start,
/// stop, cancel and finish the recording session.
///
/// This controller uses the [AudioRecorder] to record audio tracks. It listens
/// to the recorder state changes and updates the [AudioRecorderState]
/// accordingly.
/// {@endtemplate}
class StreamAudioRecorderController extends ValueNotifier<AudioRecorderState>
    with DisposeAwareValueNotifier<AudioRecorderState> {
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

  /// Starts a new recording session.
  Future<void> startRecord() async {
    // Only start the recorder if it is currently idle.
    if (value case RecordStateIdle()) {
      // Return if the recorder does not have permission to record audio.
      final hasPermission = await _recorder.hasPermission(request: false);
      if (!hasPermission) {
        /// Request permission to record audio.
        /// User has to start the recording session again to record audio.
        await _recorder.hasPermission(request: true);
        return;
      }

      // Start the recording session.
      final tempPath = await _getOutputFilePath(config.encoder);
      await _recorder.start(config, path: tempPath);
      _startDurationTimer();
      _listenToAmplitude();
      _listenToRecorderState();

      // Reset the per-session flag so a new recording starts in a known state
      // regardless of how the previous session ended.
      _wasLastCancelled = false;

      // Update the state to recording hold.
      value = const RecordStateRecordingHold();
    }
  }

  /// Stops the current recording session and returns the recorded audio track.
  ///
  /// Optionally, provide a [name] for the recorded audio attachment.
  ///
  /// Note: [name] only works on web platform.
  Future<void> stopRecord({String? name}) async {
    // Only stop the recorder if it is currently recording.
    if (value is! RecordStateRecording) return;

    final attachment = await finishRecord(name: name);

    // The recording may have been sent or canceled while it was stopping.
    if (value is! RecordStateRecording) return;
    if (attachment != null) value = RecordStateStopped(audioRecording: attachment);
  }

  // Shared by every caller that finishes while the recorder is stopping, as
  // a second stop has no recording to return.
  Future<Attachment>? _stopping;

  /// Similar to [stopRecord] but does not update any state. Returns the
  /// recorded audio track as an attachment.
  ///
  /// Optionally, you can provide a [name] for the attachment. If the
  /// recording is already stopping, this returns the same attachment and
  /// ignores [name].
  ///
  /// Note: [name] only works on web platform.
  Future<Attachment?> finishRecord({String? name}) async {
    // Return the audio recording directly if it is already stopped.
    if (value case RecordStateStopped(audioRecording: final recording)) {
      return recording;
    }

    // Finish the recorder if it is currently recording.
    if (value case final RecordStateRecording state) {
      final stopping = _stopping ??= _stopRecorder(state, name: name);
      return stopping.whenComplete(() => _stopping = null);
    }

    return null;
  }

  Future<Attachment> _stopRecorder(
    RecordStateRecording state, {
    String? name,
  }) async {
    // Stop tracking first so the duration and waveform stop advancing while
    // the recorder stops.
    _stopTracking();

    final path = await _recorder.stop();
    if (path == null) throw Exception('Failed to stop the recorder');

    final fileName = name ?? 'audio.${config.encoder.extension}';
    return state.toAttachment(path: path, name: fileName);
  }

  /// Whether the most recent transition to [RecordStateIdle] was a user
  /// cancellation (the recorded track was discarded) rather than a send /
  /// finalize that kept the track.
  ///
  /// Set by [cancelRecord] from its `discardTrack` argument. Read this from a
  /// state-transition observer when both cancel and send paths land at
  /// [RecordStateIdle] and need to be distinguished.
  bool get wasLastCancelled => _wasLastCancelled;
  bool _wasLastCancelled = false;

  /// Cancels the current recording session and discards the recorded track.
  ///
  /// Pass [discardTrack] as `false` to end the session but keep the recorded
  /// track. If discarding the track fails, the session still ends and the
  /// error is rethrown.
  Future<void> cancelRecord({bool discardTrack = true}) async {
    // Only cancel the recorder if it is currently recording or stopped.
    if (value case RecordStateRecording() || RecordStateStopped()) {
      try {
        if (discardTrack) await _recorder.cancel();
      } finally {
        _wasLastCancelled = discardTrack;
        _stopTracking();

        // Update the state to idle.
        value = const RecordStateIdle();
      }
    }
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
    final tempDir = await getTemporaryDirectory();
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    return '${tempDir.path}/audio_$currentTimestamp.${encoder.extension}';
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

  void _onRecorderAmplitudeChanged(Amplitude amplitude) {
    // Only update the waveform if the recorder is currently recording.
    if (value case final RecordStateRecording state) {
      final normalizedAmplitude = amplitude.current.normalize(-60, 0);
      final updatedWaveForm = [...state.waveform, normalizedAmplitude];
      value = state.copyWith(waveform: updatedWaveForm);
    }
  }

  // Only listened to while recording, to catch the recorder pausing on its
  // own, such as for a phone call.
  StreamSubscription<RecordState>? _recorderStateSubscription;
  void _listenToRecorderState() {
    _recorderStateSubscription ??= _recorder.onStateChanged().listen(_onRecorderStateChanged);
  }

  void _stopListeningToRecorderState() {
    _recorderStateSubscription?.cancel();
    _recorderStateSubscription = null;
  }

  // The controller never pauses the recorder, so a pause comes from the
  // platform; unless it resumes on its own, stop and keep the take.
  void _onRecorderStateChanged(RecordState state) {
    if (value is! RecordStateRecording) return;

    final resumes = config.audioInterruption == .pauseResume;
    if (state == RecordState.record) {
      _startDurationTimer();
      _listenToAmplitude();
    } else if (state == RecordState.pause && resumes) {
      _stopDurationTimer();
      _stopListeningToAmplitude();
    } else if (state == RecordState.pause) {
      // Without a recording to review, at least stop showing it as recording.
      stopRecord().catchError((_) => cancelRecord()).ignore();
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

  void _stopDurationTimer() {
    _durationTimer?.cancel();
    _durationTimer = null;
  }

  void _stopTracking() {
    _stopDurationTimer();
    _stopListeningToAmplitude();
    _stopListeningToRecorderState();
  }

  @override
  void dispose() {
    _stopTracking();
    _infoTimer?.cancel();
    _infoTimer = null;
    _recorder.dispose();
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
      extraData: {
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
