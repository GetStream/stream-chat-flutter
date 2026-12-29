import 'dart:async';
import 'dart:io';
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
/// A controller for recording audio tracks.
///
/// See also:
///
///  * [AudioRecorderState], which describes the current recording.
/// {@endtemplate}
class StreamAudioRecorderController extends ValueNotifier<AudioRecorderState>
    with DisposeAwareValueNotifier<AudioRecorderState> {
  /// {@macro streamAudioRecorderController}
  factory StreamAudioRecorderController({
    RecordConfig? config,
    Duration amplitudeInterval = const Duration(milliseconds: 100),
    bool enablePause = false,
  }) {
    return StreamAudioRecorderController.raw(
      recorder: AudioRecorder(),
      amplitudeInterval: amplitudeInterval,
      enablePause: enablePause,
      config: config ?? _defaultConfig,
    );
  }

  /// {@macro streamAudioRecorderController}
  @visibleForTesting
  StreamAudioRecorderController.raw({
    required this.config,
    required this._recorder,
    AudioRecorderState initialState = const RecordStateIdle(),
    this._amplitudeInterval = const Duration(milliseconds: 100),
    this.enablePause = false,
  }) : super(initialState);

  static RecordConfig get _defaultConfig {
    if (CurrentPlatform.isWeb) {
      return const RecordConfig(numChannels: 1, encoder: .wav);
    }

    // A lower sample rate would stay on the iOS audio session after recording,
    // which could make everything the app plays afterwards sound worse.
    if (CurrentPlatform.isIos) {
      return const RecordConfig(numChannels: 1, bitRate: 32000);
    }

    if (CurrentPlatform.isAndroid || CurrentPlatform.isMacOS) {
      return const RecordConfig(numChannels: 1, bitRate: 32000, sampleRate: 16000);
    }

    // Not every AAC encoder on the other platforms supports lower rates.
    return const RecordConfig(numChannels: 1);
  }

  /// The configuration for the recording session.
  final RecordConfig config;

  final Duration _amplitudeInterval;

  final AudioRecorder _recorder;

  /// Whether new recordings can be paused and resumed.
  ///
  /// If true, recordings are `.aac` files instead of `.m4a`, and an
  /// interruption that would end the recording, such as a phone call, pauses it
  /// instead.
  ///
  /// Changing this does not affect a recording that has already started.
  ///
  /// Has no effect on platforms other than Android, iOS and macOS, with an
  /// encoder other than [AudioEncoder.aacLc], or when [config] uses
  /// [AudioInterruptionMode.pauseResume] or [AndroidRecordConfig.useLegacy].
  ///
  /// Defaults to false.
  ///
  /// See also:
  ///
  ///  * [canPause], which tells whether the current recording can be paused.
  bool enablePause;

  bool get _supportsPause {
    if (config.audioInterruption == .pauseResume) return false;
    if (config.encoder != .aacLc) return false;
    if (CurrentPlatform.isAndroid && config.androidConfig.useLegacy) return false;
    return CurrentPlatform.isAndroid || CurrentPlatform.isIos || CurrentPlatform.isMacOS;
  }

  /// Whether the current recording can be paused and resumed.
  ///
  /// Always false when there is no recording in progress.
  bool get canPause => _track != null;
  _StreamedTrack? _track;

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
      if (enablePause && _supportsPause) {
        final path = await _getOutputFilePath('aac');
        final file = File(path)..createSync(recursive: true);
        final audio = await _recorder.startStream(config);
        _track = _StreamedTrack(file, audio);
      } else {
        final path = await _getOutputFilePath(config.encoder.extension);
        await _recorder.start(config, path: path);
      }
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

  /// Pauses the current recording session, keeping what was recorded so far.
  ///
  /// The recording can be reviewed while the value is [RecordStatePaused], and
  /// continued with [resumeRecord]. Does nothing if [canPause] is false or the
  /// recording is already paused.
  Future<void> pauseRecord() async {
    // Only pause the recorder if it is currently recording and can be paused.
    if (value case RecordStateRecording() when canPause) {
      await _recorder.pause();
      await _showPaused();
    }
  }

  // Shared by the user pausing and the recorder reporting that it paused.
  Future<void>? _pausing;
  Future<void> _showPaused() {
    return _pausing ??= _buildPausedState().whenComplete(() => _pausing = null);
  }

  Future<void> _buildPausedState() async {
    _stopDurationTimer();
    _stopListeningToAmplitude();

    final track = _track;
    if (value case final RecordStateRecording state when track != null) {
      final attachment = await state.toAttachment(path: track.file.path);

      // The recording may have been sent or canceled in the meantime.
      if (_track != track) return;

      // Update the state to paused.
      value = RecordStatePaused(
        audioRecording: attachment,
        duration: state.duration,
        waveform: state.waveform,
      );
    }
  }

  /// Continues a paused recording as [RecordStateRecordingLocked].
  ///
  /// Works whether [pauseRecord] or an interruption, such as a phone call,
  /// paused it. Does nothing unless the value is [RecordStatePaused].
  Future<void> resumeRecord() async {
    // Only resume the recorder if it is currently paused.
    if (value case final RecordStatePaused state when canPause) {
      await _restoreAudioSession();
      await _recorder.resume();
      final isRecording = await _recorder.isRecording();

      // The recording may have been sent or canceled while it was resuming.
      if (!canPause || value != state) return;

      // Resuming does nothing if the recorder ended while it was paused, so
      // keep what was recorded until then.
      if (!isRecording) return stopRecord();

      _startDurationTimer();
      _listenToAmplitude();

      // Update the state to recording locked.
      value = state.toRecording();
    }
  }

  // Playing the paused recording can leave the iOS audio session unable to
  // record, in which case the recorder resumes without capturing anything.
  Future<void> _restoreAudioSession() async {
    final ios = _recorder.ios;
    if (ios == null) return;

    final options = IosAudioCategoryOptions.values.asNameMap();
    await ios.setAudioSessionCategory(
      options: [
        for (final option in config.iosConfig.categoryOptions) ?options[option.name],
      ],
    );
    await ios.setAudioSessionActive(true);
  }

  /// Stops the current recording session and returns the recorded audio track.
  ///
  /// Optionally, provide a [name] for the recorded audio attachment.
  ///
  /// Note: [name] only works on web platform.
  Future<void> stopRecord({String? name}) async {
    // Only stop the recorder if it is currently recording or paused.
    if (_currentRecording == null) return;

    final attachment = await finishRecord(name: name);

    // The recording may have been sent or canceled while it was stopping.
    if (_currentRecording == null) return;
    if (attachment != null) value = RecordStateStopped(audioRecording: attachment);
  }

  // The recording that has not been stopped yet, whether or not it is paused.
  RecordStateRecording? get _currentRecording {
    return switch (value) {
      final RecordStateRecording state => state,
      final RecordStatePaused state => state.toRecording(),
      _ => null,
    };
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
    // Finish the recorder if it is currently recording or paused.
    if (_currentRecording case final state?) {
      final stopping = _stopping ??= _stopRecorder(state, name: name);
      return stopping.whenComplete(() => _stopping = null);
    }

    // Return the audio recording directly if it is already stopped.
    if (value case RecordStateStopped(audioRecording: final recording)) {
      return recording;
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

    final track = _track;
    _track = null;

    final recordedPath = await _recorder.stop();
    await track?.written;

    final path = track?.file.path ?? recordedPath;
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
        if (discardTrack) {
          await _recorder.cancel();
        } else if (_track != null) {
          // Kept without being finished first, so the recorder is still open.
          await _recorder.stop();
        }
      } finally {
        _wasLastCancelled = discardTrack;
        _stopTracking();

        if (discardTrack) _track?.discard().ignore();
        _track = null;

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

  Future<String> _getOutputFilePath(String extension) async {
    // Ignored on web platform.
    if (CurrentPlatform.isWeb) return '';

    // Generate a temporary path for the audio recording.
    final tempDir = await getTemporaryDirectory();
    final currentTimestamp = DateTime.now().millisecondsSinceEpoch;
    return '${tempDir.path}/audio_$currentTimestamp.$extension';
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

  // Unless the recorder resumes on its own, show what it has for review.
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
      final reviewing = canPause ? _showPaused() : stopRecord();
      // Without a recording to review, at least stop showing it as recording.
      reviewing.catchError((_) => cancelRecord()).ignore();
    }
  }

  Timer? _durationTimer;
  void _startDurationTimer() {
    // Every pause drops the time since the last tick, so tick more often when
    // the recording can be paused.
    final interval = canPause ? const Duration(milliseconds: 100) : const Duration(seconds: 1);
    var lastTick = 0;
    _durationTimer ??= Timer.periodic(interval, (timer) {
      if (value case final RecordStateRecording state) {
        // Ticks are skipped while the app is busy, so count those as well.
        final elapsed = interval * (timer.tick - lastTick);
        value = state.copyWith(duration: state.duration + elapsed);
      }
      lastTick = timer.tick;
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
    _track?.discard().ignore();
    _recorder.dispose();
    super.dispose();
  }
}

// A recording written to a file while it is being recorded, so the part
// recorded so far can be played before the recording ends.
class _StreamedTrack {
  _StreamedTrack(this.file, Stream<Uint8List> audio)
    : written = audio.forEach((bytes) {
        file.writeAsBytesSync(bytes, mode: .append);
      }) {
    written.ignore();
  }

  final File file;

  // Completes when the recorder has ended and all its audio is in the file.
  final Future<void> written;

  Future<void> discard() => written.whenComplete(file.delete);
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

extension on RecordStatePaused {
  /// Converts the paused recording back to a recording in the locked state.
  RecordStateRecordingLocked toRecording() {
    return RecordStateRecordingLocked(duration: duration, waveform: waveform);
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
