// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagDetailsResponse {
  AutomodDetailsResponse? get automod;
  Map<String, Object?>? get extra;
  String get originalText;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FlagDetailsResponse &&
            (identical(other.automod, automod) || other.automod == automod) &&
            const DeepCollectionEquality().equals(other.extra, extra) &&
            (identical(other.originalText, originalText) || other.originalText == originalText));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    automod,
    const DeepCollectionEquality().hash(extra),
    originalText,
  );

  @override
  String toString() {
    return 'FlagDetailsResponse(automod: $automod, extra: $extra, originalText: $originalText)';
  }
}
