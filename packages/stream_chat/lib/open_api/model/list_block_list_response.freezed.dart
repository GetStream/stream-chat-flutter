// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_block_list_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListBlockListResponse {
  List<BlockListResponse> get blocklists;
  String get duration;
  String? get nextCursor;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListBlockListResponse &&
            const DeepCollectionEquality().equals(
              other.blocklists,
              blocklists,
            ) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.nextCursor, nextCursor) || other.nextCursor == nextCursor));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(blocklists),
    duration,
    nextCursor,
  );

  @override
  String toString() {
    return 'ListBlockListResponse(blocklists: $blocklists, duration: $duration, nextCursor: $nextCursor)';
  }
}
