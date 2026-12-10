// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'flag_message_details_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FlagMessageDetailsResponse {
  bool? get pinChanged;
  bool? get shouldEnrich;
  bool? get skipPush;
  String? get updatedById;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FlagMessageDetailsResponse &&
            (identical(other.pinChanged, pinChanged) || other.pinChanged == pinChanged) &&
            (identical(other.shouldEnrich, shouldEnrich) || other.shouldEnrich == shouldEnrich) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.updatedById, updatedById) || other.updatedById == updatedById));
  }

  @override
  int get hashCode => Object.hash(runtimeType, pinChanged, shouldEnrich, skipPush, updatedById);

  @override
  String toString() {
    return 'FlagMessageDetailsResponse(pinChanged: $pinChanged, shouldEnrich: $shouldEnrich, skipPush: $skipPush, updatedById: $updatedById)';
  }
}
