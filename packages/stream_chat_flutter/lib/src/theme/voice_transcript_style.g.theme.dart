// dart format width=80
// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_element

part of 'voice_transcript_style.dart';

// **************************************************************************
// ThemeGenGenerator
// **************************************************************************

mixin _$StreamVoiceTranscriptStyle {
  bool get canMerge => true;

  static StreamVoiceTranscriptStyle? lerp(
    StreamVoiceTranscriptStyle? a,
    StreamVoiceTranscriptStyle? b,
    double t,
  ) {
    if (identical(a, b)) {
      return a;
    }

    if (a == null) {
      return t == 1.0 ? b : null;
    }

    if (b == null) {
      return t == 0.0 ? a : null;
    }

    return StreamVoiceTranscriptStyle(
      headerTextStyle: TextStyle.lerp(a.headerTextStyle, b.headerTextStyle, t),
      textStyle: TextStyle.lerp(a.textStyle, b.textStyle, t),
      statusTextStyle: TextStyle.lerp(a.statusTextStyle, b.statusTextStyle, t),
      actionTextStyle: TextStyle.lerp(a.actionTextStyle, b.actionTextStyle, t),
      languageTextStyle: TextStyle.lerp(
        a.languageTextStyle,
        b.languageTextStyle,
        t,
      ),
      transcribingBaseColor: Color.lerp(
        a.transcribingBaseColor,
        b.transcribingBaseColor,
        t,
      ),
      transcribingHighlightColor: Color.lerp(
        a.transcribingHighlightColor,
        b.transcribingHighlightColor,
        t,
      ),
    );
  }

  StreamVoiceTranscriptStyle copyWith({
    TextStyle? headerTextStyle,
    TextStyle? textStyle,
    TextStyle? statusTextStyle,
    TextStyle? actionTextStyle,
    TextStyle? languageTextStyle,
    Color? transcribingBaseColor,
    Color? transcribingHighlightColor,
  }) {
    final _this = (this as StreamVoiceTranscriptStyle);

    return StreamVoiceTranscriptStyle(
      headerTextStyle: headerTextStyle ?? _this.headerTextStyle,
      textStyle: textStyle ?? _this.textStyle,
      statusTextStyle: statusTextStyle ?? _this.statusTextStyle,
      actionTextStyle: actionTextStyle ?? _this.actionTextStyle,
      languageTextStyle: languageTextStyle ?? _this.languageTextStyle,
      transcribingBaseColor:
          transcribingBaseColor ?? _this.transcribingBaseColor,
      transcribingHighlightColor:
          transcribingHighlightColor ?? _this.transcribingHighlightColor,
    );
  }

  StreamVoiceTranscriptStyle merge(StreamVoiceTranscriptStyle? other) {
    final _this = (this as StreamVoiceTranscriptStyle);

    if (other == null || identical(_this, other)) {
      return _this;
    }

    if (!other.canMerge) {
      return other;
    }

    return copyWith(
      headerTextStyle:
          _this.headerTextStyle?.merge(other.headerTextStyle) ??
          other.headerTextStyle,
      textStyle: _this.textStyle?.merge(other.textStyle) ?? other.textStyle,
      statusTextStyle:
          _this.statusTextStyle?.merge(other.statusTextStyle) ??
          other.statusTextStyle,
      actionTextStyle:
          _this.actionTextStyle?.merge(other.actionTextStyle) ??
          other.actionTextStyle,
      languageTextStyle:
          _this.languageTextStyle?.merge(other.languageTextStyle) ??
          other.languageTextStyle,
      transcribingBaseColor: other.transcribingBaseColor,
      transcribingHighlightColor: other.transcribingHighlightColor,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    if (other.runtimeType != runtimeType) {
      return false;
    }

    final _this = (this as StreamVoiceTranscriptStyle);
    final _other = (other as StreamVoiceTranscriptStyle);

    return _other.headerTextStyle == _this.headerTextStyle &&
        _other.textStyle == _this.textStyle &&
        _other.statusTextStyle == _this.statusTextStyle &&
        _other.actionTextStyle == _this.actionTextStyle &&
        _other.languageTextStyle == _this.languageTextStyle &&
        _other.transcribingBaseColor == _this.transcribingBaseColor &&
        _other.transcribingHighlightColor == _this.transcribingHighlightColor;
  }

  @override
  int get hashCode {
    final _this = (this as StreamVoiceTranscriptStyle);

    return Object.hash(
      runtimeType,
      _this.headerTextStyle,
      _this.textStyle,
      _this.statusTextStyle,
      _this.actionTextStyle,
      _this.languageTextStyle,
      _this.transcribingBaseColor,
      _this.transcribingHighlightColor,
    );
  }
}
