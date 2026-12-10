// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'grouped_query_channels_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GroupedQueryChannelsRequest {
  Map<String, GroupedChannelsGroupRequest>? get groups;
  int? get limit;
  bool? get presence;
  List<SortParamRequest>? get sort;
  bool? get watch;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GroupedQueryChannelsRequest &&
            const DeepCollectionEquality().equals(other.groups, groups) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.presence, presence) || other.presence == presence) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.watch, watch) || other.watch == watch));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(groups),
    limit,
    presence,
    const DeepCollectionEquality().hash(sort),
    watch,
  );

  @override
  String toString() {
    return 'GroupedQueryChannelsRequest(groups: $groups, limit: $limit, presence: $presence, sort: $sort, watch: $watch)';
  }
}
