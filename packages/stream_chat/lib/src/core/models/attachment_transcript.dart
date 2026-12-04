/// @docImport 'attachment.dart';
library;

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

part 'attachment_transcript.g.dart';

/// The transcript of a voice recording.
///
/// A pending transcript has no other fields yet and is the only one that
/// changes. A completed one holds what was said in [text] and [languages],
/// and a failed one holds an [error].
///
/// See also:
///
///  * [Attachment.voiceTranscript], which carries a recording's transcript.
///  * [TranscriptStatus], which lists the stages of a transcription.
///  * [TranscriptError], which lists why a transcription fails.
@JsonSerializable(includeIfNull: false)
class AttachmentTranscript extends Equatable {
  /// Creates a new attachment transcript.
  const AttachmentTranscript({
    required this.status,
    this.text,
    this.languages = const [],
    this.error,
  });

  /// Creates an [AttachmentTranscript] from [json].
  factory AttachmentTranscript.fromJson(Map<String, dynamic> json) => _$AttachmentTranscriptFromJson(json);

  static Object? _statusReadValue(Map<Object?, Object?> json, String key) {
    if (json[key] case final Object status) return status;
    return json['error'] == null ? TranscriptStatus.completed : TranscriptStatus.failed;
  }

  /// The stage the transcription is at.
  ///
  /// A final transcript is [TranscriptStatus.failed] when it has an [error],
  /// and [TranscriptStatus.completed] otherwise.
  @JsonKey(readValue: _statusReadValue)
  final TranscriptStatus status;

  /// The words spoken in the recording.
  ///
  /// Null while pending, after a failure, or when nothing was said.
  final String? text;

  /// The languages detected in the recording.
  final List<TranscriptLanguage> languages;

  /// Why the recording could not be transcribed, or null when it was.
  final TranscriptError? error;

  /// Whether the recording is still being transcribed.
  bool get isPending => status == .pending;

  /// Whether the recording could not be transcribed.
  ///
  /// True for a [TranscriptStatus.failed] transcript, and for one in a stage
  /// this SDK doesn't know that carries an [error].
  bool get isFailure => status == .failed || error != null;

  /// Whether the recording was transcribed without any speech in it.
  bool get hasNoSpeech => status == .completed && (text?.trim().isEmpty ?? true);

  /// Serializes this transcript to JSON.
  Map<String, dynamic> toJson() => _$AttachmentTranscriptToJson(this);

  @override
  List<Object?> get props => [status, text, languages, error];
}

/// A language detected in a transcribed recording.
@JsonSerializable()
class TranscriptLanguage extends Equatable {
  /// Creates a new transcript language.
  const TranscriptLanguage({required this.code});

  /// Creates a [TranscriptLanguage] from [json].
  factory TranscriptLanguage.fromJson(Map<String, dynamic> json) => _$TranscriptLanguageFromJson(json);

  /// The language's code, such as `en`.
  final String code;

  /// Serializes this language to JSON.
  Map<String, dynamic> toJson() => _$TranscriptLanguageToJson(this);

  @override
  List<Object?> get props => [code];
}

/// The stage a voice recording's transcription is at.
///
/// See also:
///
///  * [AttachmentTranscript.status], which holds the stage.
extension type const TranscriptStatus(String _) implements String {
  /// The recording is being transcribed.
  static const pending = TranscriptStatus('pending');

  /// The recording was transcribed.
  static const completed = TranscriptStatus('completed');

  /// The recording could not be transcribed.
  static const failed = TranscriptStatus('failed');
}

/// Why a voice recording could not be transcribed.
///
/// See also:
///
///  * [AttachmentTranscript.error], which holds the reason.
extension type const TranscriptError(String _) implements String {
  /// The recording is too large to transcribe.
  static const tooLarge = TranscriptError('too_large');

  /// The recording's audio format is not supported.
  static const unsupportedFormat = TranscriptError('unsupported_format');

  /// The recording could not be transcribed for any other reason.
  static const unavailable = TranscriptError('unavailable');
}
