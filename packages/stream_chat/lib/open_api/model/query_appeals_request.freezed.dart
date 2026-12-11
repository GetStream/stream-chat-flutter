// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_appeals_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryAppealsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryAppealsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryAppealsRequest &&
            const DeepCollectionEquality().equals(other.filter, _this.filter) &&
            (identical(other.includeCount, _this.includeCount) || other.includeCount == _this.includeCount) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as QueryAppealsRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filter),
      _this.includeCount,
      _this.limit,
      _this.next,
      _this.prev,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as QueryAppealsRequest;
    return 'QueryAppealsRequest(filter: ${_this.filter}, includeCount: ${_this.includeCount}, limit: ${_this.limit}, next: ${_this.next}, prev: ${_this.prev}, sort: ${_this.sort})';
  }
}
