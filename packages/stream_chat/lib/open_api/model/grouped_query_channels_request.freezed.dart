// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grouped_query_channels_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupedQueryChannelsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as GroupedQueryChannelsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GroupedQueryChannelsRequest &&
            const DeepCollectionEquality().equals(other.groups, _this.groups) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.presence, _this.presence) || other.presence == _this.presence) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort) &&
            (identical(other.watch, _this.watch) || other.watch == _this.watch));
  }

  @override
  int get hashCode {
    final _this = this as GroupedQueryChannelsRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.groups),
      _this.limit,
      _this.presence,
      const DeepCollectionEquality().hash(_this.sort),
      _this.watch,
    );
  }

  @override
  String toString() {
    final _this = this as GroupedQueryChannelsRequest;
    return 'GroupedQueryChannelsRequest(groups: ${_this.groups}, limit: ${_this.limit}, presence: ${_this.presence}, sort: ${_this.sort}, watch: ${_this.watch})';
  }
}
