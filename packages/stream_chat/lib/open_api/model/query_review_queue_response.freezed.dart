// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_review_queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryReviewQueueResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryReviewQueueResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryReviewQueueResponse &&
            const DeepCollectionEquality().equals(
              other.actionConfig,
              _this.actionConfig,
            ) &&
            const DeepCollectionEquality().equals(
              other.defaultActionConfig,
              _this.defaultActionConfig,
            ) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.filterConfig, _this.filterConfig) || other.filterConfig == _this.filterConfig) &&
            const DeepCollectionEquality().equals(other.items, _this.items) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev) &&
            const DeepCollectionEquality().equals(other.stats, _this.stats));
  }

  @override
  int get hashCode {
    final _this = this as QueryReviewQueueResponse;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.actionConfig),
      const DeepCollectionEquality().hash(_this.defaultActionConfig),
      _this.duration,
      _this.filterConfig,
      const DeepCollectionEquality().hash(_this.items),
      _this.next,
      _this.prev,
      const DeepCollectionEquality().hash(_this.stats),
    );
  }

  @override
  String toString() {
    final _this = this as QueryReviewQueueResponse;
    return 'QueryReviewQueueResponse(actionConfig: ${_this.actionConfig}, defaultActionConfig: ${_this.defaultActionConfig}, duration: ${_this.duration}, filterConfig: ${_this.filterConfig}, items: ${_this.items}, next: ${_this.next}, prev: ${_this.prev}, stats: ${_this.stats})';
  }
}
