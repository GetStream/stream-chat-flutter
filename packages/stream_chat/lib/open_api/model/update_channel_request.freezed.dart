// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelRequest {
  bool? get acceptInvite;
  List<String>? get addFilterTags;
  List<ChannelMemberRequest>? get addMembers;
  int? get cooldown;
  ChannelInputRequest? get data;
  bool? get hideHistory;
  DateTime? get hideHistoryBefore;
  List<ChannelMemberRequest>? get invites;
  MessageRequest? get message;
  bool? get rejectInvite;
  List<String>? get removeFilterTags;
  List<String>? get removeMembers;
  bool? get skipPush;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelRequest &&
            (identical(other.acceptInvite, acceptInvite) || other.acceptInvite == acceptInvite) &&
            const DeepCollectionEquality().equals(
              other.addFilterTags,
              addFilterTags,
            ) &&
            const DeepCollectionEquality().equals(
              other.addMembers,
              addMembers,
            ) &&
            (identical(other.cooldown, cooldown) || other.cooldown == cooldown) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.hideHistory, hideHistory) || other.hideHistory == hideHistory) &&
            (identical(other.hideHistoryBefore, hideHistoryBefore) || other.hideHistoryBefore == hideHistoryBefore) &&
            const DeepCollectionEquality().equals(other.invites, invites) &&
            (identical(other.message, message) || other.message == message) &&
            (identical(other.rejectInvite, rejectInvite) || other.rejectInvite == rejectInvite) &&
            const DeepCollectionEquality().equals(
              other.removeFilterTags,
              removeFilterTags,
            ) &&
            const DeepCollectionEquality().equals(
              other.removeMembers,
              removeMembers,
            ) &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    acceptInvite,
    const DeepCollectionEquality().hash(addFilterTags),
    const DeepCollectionEquality().hash(addMembers),
    cooldown,
    data,
    hideHistory,
    hideHistoryBefore,
    const DeepCollectionEquality().hash(invites),
    message,
    rejectInvite,
    const DeepCollectionEquality().hash(removeFilterTags),
    const DeepCollectionEquality().hash(removeMembers),
    skipPush,
  );

  @override
  String toString() {
    return 'UpdateChannelRequest(acceptInvite: $acceptInvite, addFilterTags: $addFilterTags, addMembers: $addMembers, cooldown: $cooldown, data: $data, hideHistory: $hideHistory, hideHistoryBefore: $hideHistoryBefore, invites: $invites, message: $message, rejectInvite: $rejectInvite, removeFilterTags: $removeFilterTags, removeMembers: $removeMembers, skipPush: $skipPush)';
  }
}
