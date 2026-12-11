// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channels_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryChannelsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelsRequest &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            const DeepCollectionEquality().equals(
              other.filterValues,
              _this.filterValues,
            ) &&
            (identical(
                  other.includeActiveMemberCount,
                  _this.includeActiveMemberCount,
                ) ||
                other.includeActiveMemberCount == _this.includeActiveMemberCount) &&
            (identical(
                  other.includeScheduledMessages,
                  _this.includeScheduledMessages,
                ) ||
                other.includeScheduledMessages == _this.includeScheduledMessages) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              _this.memberCustomInclude,
            ) &&
            (identical(other.memberLimit, _this.memberLimit) || other.memberLimit == _this.memberLimit) &&
            (identical(other.messageLimit, _this.messageLimit) || other.messageLimit == _this.messageLimit) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            (identical(other.predefinedFilter, _this.predefinedFilter) ||
                other.predefinedFilter == _this.predefinedFilter) &&
            (identical(other.presence, _this.presence) || other.presence == _this.presence) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort) &&
            const DeepCollectionEquality().equals(
              other.sortValues,
              _this.sortValues,
            ) &&
            (identical(other.state, _this.state) || other.state == _this.state) &&
            (identical(other.watch, _this.watch) || other.watch == _this.watch));
  }

  @override
  int get hashCode {
    final _this = this as QueryChannelsRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filterConditions),
      const DeepCollectionEquality().hash(_this.filterValues),
      _this.includeActiveMemberCount,
      _this.includeScheduledMessages,
      _this.limit,
      const DeepCollectionEquality().hash(_this.memberCustomInclude),
      _this.memberLimit,
      _this.messageLimit,
      _this.offset,
      _this.predefinedFilter,
      _this.presence,
      const DeepCollectionEquality().hash(_this.sort),
      const DeepCollectionEquality().hash(_this.sortValues),
      _this.state,
      _this.watch,
    );
  }

  @override
  String toString() {
    final _this = this as QueryChannelsRequest;
    return 'QueryChannelsRequest(filterConditions: ${_this.filterConditions}, filterValues: ${_this.filterValues}, includeActiveMemberCount: ${_this.includeActiveMemberCount}, includeScheduledMessages: ${_this.includeScheduledMessages}, limit: ${_this.limit}, memberCustomInclude: ${_this.memberCustomInclude}, memberLimit: ${_this.memberLimit}, messageLimit: ${_this.messageLimit}, offset: ${_this.offset}, predefinedFilter: ${_this.predefinedFilter}, presence: ${_this.presence}, sort: ${_this.sort}, sortValues: ${_this.sortValues}, state: ${_this.state}, watch: ${_this.watch})';
  }
}
