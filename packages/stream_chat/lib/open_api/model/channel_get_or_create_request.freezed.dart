// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_get_or_create_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelGetOrCreateRequest {
  ChannelInput? get data;
  bool? get hideForCreator;
  bool? get includeScheduledMessages;
  List<String>? get memberCustomInclude;
  PaginationParams? get members;
  MessagePaginationParams? get messages;
  bool? get presence;
  bool? get state;
  bool? get threadUnreadCounts;
  bool? get watch;
  PaginationParams? get watchers;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelGetOrCreateRequest &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.hideForCreator, hideForCreator) || other.hideForCreator == hideForCreator) &&
            (identical(
                  other.includeScheduledMessages,
                  includeScheduledMessages,
                ) ||
                other.includeScheduledMessages == includeScheduledMessages) &&
            const DeepCollectionEquality().equals(
              other.memberCustomInclude,
              memberCustomInclude,
            ) &&
            (identical(other.members, members) || other.members == members) &&
            (identical(other.messages, messages) || other.messages == messages) &&
            (identical(other.presence, presence) || other.presence == presence) &&
            (identical(other.state, state) || other.state == state) &&
            (identical(other.threadUnreadCounts, threadUnreadCounts) ||
                other.threadUnreadCounts == threadUnreadCounts) &&
            (identical(other.watch, watch) || other.watch == watch) &&
            (identical(other.watchers, watchers) || other.watchers == watchers));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    data,
    hideForCreator,
    includeScheduledMessages,
    const DeepCollectionEquality().hash(memberCustomInclude),
    members,
    messages,
    presence,
    state,
    threadUnreadCounts,
    watch,
    watchers,
  );

  @override
  String toString() {
    return 'ChannelGetOrCreateRequest(data: $data, hideForCreator: $hideForCreator, includeScheduledMessages: $includeScheduledMessages, memberCustomInclude: $memberCustomInclude, members: $members, messages: $messages, presence: $presence, state: $state, threadUnreadCounts: $threadUnreadCounts, watch: $watch, watchers: $watchers)';
  }
}
