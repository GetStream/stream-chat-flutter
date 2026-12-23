// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_options.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanOptions {
  @override
  bool operator ==(Object other) {
    final _this = this as BanOptions;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanOptions &&
            (identical(other.deleteMessages, _this.deleteMessages) || other.deleteMessages == _this.deleteMessages) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.ipBan, _this.ipBan) || other.ipBan == _this.ipBan) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason) &&
            (identical(other.shadowBan, _this.shadowBan) || other.shadowBan == _this.shadowBan));
  }

  @override
  int get hashCode {
    final _this = this as BanOptions;
    return Object.hash(
      runtimeType,
      _this.deleteMessages,
      _this.duration,
      _this.ipBan,
      _this.reason,
      _this.shadowBan,
    );
  }

  @override
  String toString() {
    final _this = this as BanOptions;
    return 'BanOptions(deleteMessages: ${_this.deleteMessages}, duration: ${_this.duration}, ipBan: ${_this.ipBan}, reason: ${_this.reason}, shadowBan: ${_this.shadowBan})';
  }
}
