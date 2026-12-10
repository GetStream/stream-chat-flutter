// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanOptions {
  DeleteMessages? get deleteMessages;
  int? get duration;
  bool? get ipBan;
  String? get reason;
  bool? get shadowBan;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanOptions &&
            (identical(other.deleteMessages, deleteMessages) || other.deleteMessages == deleteMessages) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.ipBan, ipBan) || other.ipBan == ipBan) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.shadowBan, shadowBan) || other.shadowBan == shadowBan));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    deleteMessages,
    duration,
    ipBan,
    reason,
    shadowBan,
  );

  @override
  String toString() {
    return 'BanOptions(deleteMessages: $deleteMessages, duration: $duration, ipBan: $ipBan, reason: $reason, shadowBan: $shadowBan)';
  }
}
