import 'package:flutter/widgets.dart';
import 'package:stream_core_flutter/chat.dart';
import 'package:theme_extensions_builder_annotation/theme_extensions_builder_annotation.dart';

import 'voice_recording_attachment_theme.dart';

part 'voice_transcript_style.g.theme.dart';

/// Visual styling for the transcript shown under a voice recording.
///
/// Colors that depend on the message's side, such as the transcript text,
/// default to the incoming or outgoing bubble's text color.
///
/// See also:
///
///  * [StreamVoiceTranscript], which it styles.
///  * [StreamVoiceRecordingAttachmentThemeData.transcriptStyle], which embeds
///    this style.
@themeGen
@immutable
class StreamVoiceTranscriptStyle with _$StreamVoiceTranscriptStyle {
  /// Creates voice transcript style properties.
  const StreamVoiceTranscriptStyle({
    this.headerTextStyle,
    this.textStyle,
    this.statusTextStyle,
    this.actionTextStyle,
    this.languageTextStyle,
    this.transcribingBaseColor,
    this.transcribingHighlightColor,
  });

  /// The text style for the "Transcript" and "Transcribing…" labels.
  ///
  /// Its color is also used for their icon. If null, defaults to
  /// [StreamTextTheme.metadataEmphasis] in the bubble's text color.
  final TextStyle? headerTextStyle;

  /// The text style for the transcript itself.
  ///
  /// If null, defaults to [StreamTextTheme.metadataDefault] in the bubble's
  /// text color.
  final TextStyle? textStyle;

  /// The text style for "No speech detected" and "Transcript unavailable".
  ///
  /// Its color is also used for the icon next to it. If null, defaults to
  /// [StreamTextTheme.metadataEmphasis] in [StreamColorScheme.textTertiary].
  final TextStyle? statusTextStyle;

  /// The text style for the "Transcribe" and "View full transcript" actions.
  ///
  /// Its color is also used for the icon before "Transcribe". If null,
  /// defaults to [StreamTextTheme.metadataDefault] in
  /// [StreamColorScheme.textLink].
  final TextStyle? actionTextStyle;

  /// The text style for the languages detected in the transcript.
  ///
  /// If null, defaults to [StreamTextTheme.metadataDefault] in
  /// [StreamColorScheme.textTertiary].
  final TextStyle? languageTextStyle;

  /// The resting color of the "Transcribing…" label.
  ///
  /// If null, defaults to the bubble's text color at 40% opacity.
  final Color? transcribingBaseColor;

  /// The color of the band that sweeps across the "Transcribing…" label.
  ///
  /// If null, defaults to the bubble's text color.
  final Color? transcribingHighlightColor;

  /// Linearly interpolates between two [StreamVoiceTranscriptStyle] objects.
  static StreamVoiceTranscriptStyle? lerp(
    StreamVoiceTranscriptStyle? a,
    StreamVoiceTranscriptStyle? b,
    double t,
  ) => _$StreamVoiceTranscriptStyle.lerp(a, b, t);
}
