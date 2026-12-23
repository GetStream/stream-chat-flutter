// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagDetailsResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as FlagDetailsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FlagDetailsResponse &&
            (identical(other.automod, _this.automod) || other.automod == _this.automod) &&
            const DeepCollectionEquality().equals(other.extra, _this.extra) &&
            (identical(other.originalText, _this.originalText) || other.originalText == _this.originalText));
  }

  @override
  int get hashCode {
    final _this = this as FlagDetailsResponse;
    return Object.hash(
      runtimeType,
      _this.automod,
      const DeepCollectionEquality().hash(_this.extra),
      _this.originalText,
    );
  }

  @override
  String toString() {
    final _this = this as FlagDetailsResponse;
    return 'FlagDetailsResponse(automod: ${_this.automod}, extra: ${_this.extra}, originalText: ${_this.originalText})';
  }
}
