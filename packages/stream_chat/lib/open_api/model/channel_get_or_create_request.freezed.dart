// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_get_or_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelGetOrCreateRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelGetOrCreateRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelGetOrCreateRequest &&
            (identical(other.data, _this.data) || other.data == _this.data) &&
            (identical(other.hideForCreator, _this.hideForCreator) || other.hideForCreator == _this.hideForCreator) &&
            (identical(
                  other.includeScheduledMessages,
                  _this.includeScheduledMessages,
                ) ||
                other.includeScheduledMessages == _this.includeScheduledMessages) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              _this.memberCustomInclude,
            ) &&
            (identical(other.members, _this.members) || other.members == _this.members) &&
            (identical(other.messages, _this.messages) || other.messages == _this.messages) &&
            (identical(other.presence, _this.presence) || other.presence == _this.presence) &&
            (identical(other.state, _this.state) || other.state == _this.state) &&
            (identical(other.threadUnreadCounts, _this.threadUnreadCounts) ||
                other.threadUnreadCounts == _this.threadUnreadCounts) &&
            (identical(other.watch, _this.watch) || other.watch == _this.watch) &&
            (identical(other.watchers, _this.watchers) || other.watchers == _this.watchers));
  }

  @override
  int get hashCode {
    final _this = this as ChannelGetOrCreateRequest;
    return Object.hash(
      runtimeType,
      _this.data,
      _this.hideForCreator,
      _this.includeScheduledMessages,
      const DeepCollectionEquality().hash(_this.memberCustomInclude),
      _this.members,
      _this.messages,
      _this.presence,
      _this.state,
      _this.threadUnreadCounts,
      _this.watch,
      _this.watchers,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelGetOrCreateRequest;
    return 'ChannelGetOrCreateRequest(data: ${_this.data}, hideForCreator: ${_this.hideForCreator}, includeScheduledMessages: ${_this.includeScheduledMessages}, memberCustomInclude: ${_this.memberCustomInclude}, members: ${_this.members}, messages: ${_this.messages}, presence: ${_this.presence}, state: ${_this.state}, threadUnreadCounts: ${_this.threadUnreadCounts}, watch: ${_this.watch}, watchers: ${_this.watchers})';
  }
}
