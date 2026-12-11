// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channels_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelsRequest {
  Map<String, Object?>? get filterConditions;
  Map<String, Object?>? get filterValues;
  bool? get includeActiveMemberCount;
  bool? get includeScheduledMessages;
  int? get limit;
  List<String>? get memberCustomInclude;
  int? get memberLimit;
  int? get messageLimit;
  int? get offset;
  String? get predefinedFilter;
  bool? get presence;
  List<SortParamRequest>? get sort;
  Map<String, Object?>? get sortValues;
  bool? get state;
  bool? get watch;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelsRequest &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            const DeepCollectionEquality().equals(
              other.filterValues,
              filterValues,
            ) &&
            (identical(
                  other.includeActiveMemberCount,
                  includeActiveMemberCount,
                ) ||
                other.includeActiveMemberCount == includeActiveMemberCount) &&
            (identical(
                  other.includeScheduledMessages,
                  includeScheduledMessages,
                ) ||
                other.includeScheduledMessages == includeScheduledMessages) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              memberCustomInclude,
            ) &&
            (identical(other.memberLimit, memberLimit) || other.memberLimit == memberLimit) &&
            (identical(other.messageLimit, messageLimit) || other.messageLimit == messageLimit) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.predefinedFilter, predefinedFilter) || other.predefinedFilter == predefinedFilter) &&
            (identical(other.presence, presence) || other.presence == presence) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            const DeepCollectionEquality().equals(
              other.sortValues,
              sortValues,
            ) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.watch, watch) || other.watch == watch));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filterConditions),
    const DeepCollectionEquality().hash(filterValues),
    includeActiveMemberCount,
    includeScheduledMessages,
    limit,
    const DeepCollectionEquality().hash(memberCustomInclude),
    memberLimit,
    messageLimit,
    offset,
    predefinedFilter,
    presence,
    const DeepCollectionEquality().hash(sort),
    const DeepCollectionEquality().hash(sortValues),
    state,
    watch,
  );

  @override
  String toString() {
    return 'QueryChannelsRequest(filterConditions: $filterConditions, filterValues: $filterValues, includeActiveMemberCount: $includeActiveMemberCount, includeScheduledMessages: $includeScheduledMessages, limit: $limit, memberCustomInclude: $memberCustomInclude, memberLimit: $memberLimit, messageLimit: $messageLimit, offset: $offset, predefinedFilter: $predefinedFilter, presence: $presence, sort: $sort, sortValues: $sortValues, state: $state, watch: $watch)';
  }
}
