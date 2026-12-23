// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_threads_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryThreadsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryThreadsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryThreadsRequest &&
            const DeepCollectionEquality().equals(other.filter, _this.filter) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.memberLimit, _this.memberLimit) || other.memberLimit == _this.memberLimit) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.participantLimit, _this.participantLimit) ||
                other.participantLimit == _this.participantLimit) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev) &&
            (identical(other.replyLimit, _this.replyLimit) || other.replyLimit == _this.replyLimit) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort) &&
            (identical(other.watch, _this.watch) || other.watch == _this.watch));
  }

  @override
  int get hashCode {
    final _this = this as QueryThreadsRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filter),
      _this.limit,
      _this.memberLimit,
      _this.next,
      _this.participantLimit,
      _this.prev,
      _this.replyLimit,
      const DeepCollectionEquality().hash(_this.sort),
      _this.watch,
    );
  }

  @override
  String toString() {
    final _this = this as QueryThreadsRequest;
    return 'QueryThreadsRequest(filter: ${_this.filter}, limit: ${_this.limit}, memberLimit: ${_this.memberLimit}, next: ${_this.next}, participantLimit: ${_this.participantLimit}, prev: ${_this.prev}, replyLimit: ${_this.replyLimit}, sort: ${_this.sort}, watch: ${_this.watch})';
  }
}
