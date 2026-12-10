// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'call_action_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CallActionOptions {
  int? get duration;
  String? get flagReason;
  String? get kickReason;
  bool? get muteAudio;
  bool? get muteVideo;
  String? get reason;
  String? get warningText;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CallActionOptions &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.flagReason, flagReason) || other.flagReason == flagReason) &&
            (identical(other.kickReason, kickReason) || other.kickReason == kickReason) &&
            (identical(other.muteAudio, muteAudio) || other.muteAudio == muteAudio) &&
            (identical(other.muteVideo, muteVideo) || other.muteVideo == muteVideo) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.warningText, warningText) || other.warningText == warningText));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    flagReason,
    kickReason,
    muteAudio,
    muteVideo,
    reason,
    warningText,
  );

  @override
  String toString() {
    return 'CallActionOptions(duration: $duration, flagReason: $flagReason, kickReason: $kickReason, muteAudio: $muteAudio, muteVideo: $muteVideo, reason: $reason, warningText: $warningText)';
  }
}
