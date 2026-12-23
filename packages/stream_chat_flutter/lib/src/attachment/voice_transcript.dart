import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';

/// The transcript of a voice recording, shown under its player.
///
/// What it shows depends on [transcript]:
///
///  * null: a "Transcribe" link when [onTranscribe] is set, or nothing.
///  * failed: "Transcript unavailable".
///  * with text: the text, cut at [characterLimit] characters on a word, with a
///    "View full transcript" link when it was cut.
///  * completed without text: "No speech detected".
///  * otherwise, such as pending: "Transcribing…".
///
/// ```dart
/// StreamVoiceTranscript(
///   transcript: attachment.voiceTranscript,
///   onTranscribe: () => channel.transcribeMessage(message),
/// )
/// ```
///
/// See also:
///
///  * [StreamVoiceTranscriptStyle], which styles it.
///  * [Channel.transcribeMessage], which asks for a transcript.
class StreamVoiceTranscript extends StatelessWidget {
  /// Creates the transcript of a voice recording.
  const StreamVoiceTranscript({
    super.key,
    required this.transcript,
    this.onTranscribe,
    this.onViewFullTranscript,
    this.showLanguages = false,
    this.characterLimit = defaultCharacterLimit,
  }) : assert(characterLimit >= 0, 'characterLimit must not be negative');

  /// The transcript to show, or null when the recording has none yet.
  final AttachmentTranscript? transcript;

  /// Called when the "Transcribe" link is tapped.
  ///
  /// The link shows only while [transcript] is null and this is set.
  final VoidCallback? onTranscribe;

  /// Called when the "View full transcript" link is tapped.
  ///
  /// If null, the full transcript opens with [showStreamVoiceTranscriptSheet].
  final VoidCallback? onViewFullTranscript;

  /// Whether to list the languages detected in the transcript.
  ///
  /// Defaults to `false`.
  final bool showLanguages;

  /// The number of characters shown before the transcript is cut.
  ///
  /// Defaults to [defaultCharacterLimit].
  final int characterLimit;

  /// The default [characterLimit].
  static const int defaultCharacterLimit = 400;

  @override
  Widget build(BuildContext context) {
    final transcript = this.transcript;
    if (transcript == null && onTranscribe == null) return const Empty();

    final translations = context.translations;
    final theme = StreamVoiceRecordingAttachmentTheme.of(context);
    final style = _StreamVoiceTranscriptDefaults(context).merge(theme.transcriptStyle);

    return switch (transcript) {
      null => _TranscriptAction(
        label: translations.transcribeLabel,
        style: style.actionTextStyle!,
        showIcon: true,
        onTap: onTranscribe,
      ),
      _ when transcript.isFailure => _TranscriptLine(
        label: translations.transcriptUnavailableLabel,
        style: style.statusTextStyle!,
      ),
      AttachmentTranscript(:final text?) when !transcript.hasNoSpeech => _TranscriptText(
        transcript: transcript,
        text: text.trim(),
        showLanguages: showLanguages,
        style: style,
        characterLimit: characterLimit,
        onViewFullTranscript: onViewFullTranscript,
      ),
      _ when transcript.hasNoSpeech => _TranscriptLine(
        label: translations.noSpeechDetectedLabel,
        style: style.statusTextStyle!,
      ),
      // Pending, or a stage this SDK doesn't know yet.
      _ => StreamSkeletonLoading(
        baseColor: style.transcribingBaseColor,
        highlightColor: style.transcribingHighlightColor,
        child: _TranscriptLine(
          label: translations.transcribingLabel,
          style: style.headerTextStyle!,
        ),
      ),
    };
  }
}

// A sparkle followed by a one-line label, both in the color of [style].
class _TranscriptLine extends StatelessWidget {
  const _TranscriptLine({
    required this.label,
    required this.style,
  });

  final String label;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final icons = context.streamIcons;
    final spacing = context.streamSpacing;

    return Row(
      spacing: spacing.xxs,
      mainAxisSize: .min,
      children: [
        Icon(icons.sparkle, size: 16, color: style.color),
        Flexible(
          child: Text(label, style: style, maxLines: 1, overflow: .ellipsis),
        ),
      ],
    );
  }
}

// A tappable link, optionally led by a sparkle.
class _TranscriptAction extends StatelessWidget {
  const _TranscriptAction({
    required this.label,
    required this.style,
    this.onTap,
    this.showIcon = false,
  });

  final String label;
  final TextStyle style;
  final VoidCallback? onTap;
  final bool showIcon;

  @override
  Widget build(BuildContext context) {
    final child = switch (showIcon) {
      true => _TranscriptLine(label: label, style: style),
      false => Text(label, style: style),
    };

    return Semantics(
      container: true,
      button: true,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: .opaque,
          onTap: onTap,
          child: child,
        ),
      ),
    );
  }
}

// The transcript text under its header, cut when it is too long.
class _TranscriptText extends StatelessWidget {
  const _TranscriptText({
    required this.transcript,
    required this.text,
    required this.showLanguages,
    required this.style,
    required this.characterLimit,
    this.onViewFullTranscript,
  });

  final AttachmentTranscript transcript;
  final String text;
  final bool showLanguages;
  final StreamVoiceTranscriptStyle style;
  final int characterLimit;
  final VoidCallback? onViewFullTranscript;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final translations = context.translations;

    final shortened = _shortenTranscript(text, characterLimit: characterLimit);
    final languageCodes = [...transcript.languages.map((it) => it.code)];

    return Column(
      spacing: spacing.xxs,
      mainAxisSize: .min,
      crossAxisAlignment: .stretch,
      children: [
        MergeSemantics(
          child: Column(
            spacing: spacing.xxs,
            mainAxisSize: .min,
            crossAxisAlignment: .start,
            children: [
              _TranscriptLine(
                label: translations.transcriptLabel,
                style: style.headerTextStyle!,
              ),
              Text(shortened ?? text, style: style.textStyle),
            ],
          ),
        ),
        if (shortened != null)
          _TranscriptAction(
            label: translations.viewFullTranscriptLabel,
            style: style.actionTextStyle!,
            onTap: switch (onViewFullTranscript) {
              final onViewFullTranscript? => onViewFullTranscript,
              null => () => showStreamVoiceTranscriptSheet(
                context: context,
                transcript: transcript,
              ),
            },
          ),
        if (showLanguages && languageCodes.isNotEmpty)
          Text(
            translations.transcribedInLanguagesText(languageCodes),
            style: style.languageTextStyle,
          ),
      ],
    );
  }
}

final _whitespace = RegExp(r'\s');

// Cuts [text] to at most [characterLimit] characters, ending on a whole
// word, or returns null when it fits. Only a space in the second half ends a
// word, so text with few spaces, such as Japanese, is cut at the limit.
String? _shortenTranscript(
  String text, {
  required int characterLimit,
}) {
  // Reads one character past the limit, not the whole transcript.
  final characters = text.characters.take(characterLimit + 1);
  if (characters.length <= characterLimit) return null;

  final head = characters.skipLast(1).string;
  final limitFallsBetweenWords = characters.last.trim().isEmpty;
  if (limitFallsBetweenWords) return '${head.trimRight()}…';

  final wordEnd = head.lastIndexOf(_whitespace);
  final cut = wordEnd > head.length ~/ 2 ? head.substring(0, wordEnd) : head;

  return '${cut.trimRight()}…';
}

/// Shows the full text of [transcript] in a sheet.
Future<void> showStreamVoiceTranscriptSheet({
  required BuildContext context,
  required AttachmentTranscript transcript,
}) {
  return showStreamSheet<void>(
    context: context,
    isDismissible: true,
    builder: (context, scrollController) {
      final spacing = context.streamSpacing;
      final textTheme = context.streamTextTheme;
      final colorScheme = context.streamColorScheme;

      return SafeArea(
        top: false,
        child: Column(
          mainAxisSize: .min,
          crossAxisAlignment: .stretch,
          children: [
            StreamSheetHeader(
              title: Text(context.translations.transcriptLabel),
              automaticallyImplyLeading: false,
            ),
            Flexible(
              child: SingleChildScrollView(
                controller: scrollController,
                padding: .fromSTEB(spacing.md, 0, spacing.md, spacing.md),
                child: Text(
                  transcript.text?.trim() ?? '',
                  style: textTheme.bodyDefault.copyWith(color: colorScheme.textPrimary),
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}

// Default values for [StreamVoiceTranscriptStyle] backed by Stream design
// tokens. Text follows the color of the message bubble it sits in.
class _StreamVoiceTranscriptDefaults extends StreamVoiceTranscriptStyle {
  _StreamVoiceTranscriptDefaults(this._context);

  final BuildContext _context;

  late final _alignment = StreamMessageLayout.messageAlignmentOf(_context);
  late final StreamColorScheme _colorScheme = _context.streamColorScheme;
  late final StreamTextTheme _textTheme = _context.streamTextTheme;

  Color get _textColor => switch (_alignment) {
    .start => _colorScheme.textPrimary,
    .end => _colorScheme.brand.shade900,
  };

  @override
  TextStyle get headerTextStyle => _textTheme.metadataEmphasis.copyWith(color: _textColor);

  @override
  TextStyle get textStyle => _textTheme.metadataDefault.copyWith(color: _textColor);

  @override
  TextStyle get statusTextStyle => _textTheme.metadataEmphasis.copyWith(color: _colorScheme.textTertiary);

  @override
  TextStyle get actionTextStyle => _textTheme.metadataDefault.copyWith(color: _colorScheme.textLink);

  @override
  TextStyle get languageTextStyle => _textTheme.metadataDefault.copyWith(color: _colorScheme.textTertiary);

  @override
  Color get transcribingBaseColor => _textColor.withValues(alpha: 0.4);

  @override
  Color get transcribingHighlightColor => _textColor;
}
