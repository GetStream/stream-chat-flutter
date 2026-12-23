// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'update_channel_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UpdateChannelRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as UpdateChannelRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdateChannelRequest &&
            (identical(other.acceptInvite, _this.acceptInvite) || other.acceptInvite == _this.acceptInvite) &&
            const DeepCollectionEquality().equals(
              other.addFilterTags,
              _this.addFilterTags,
            ) &&
            const DeepCollectionEquality().equals(
              other.addMembers,
              _this.addMembers,
            ) &&
            (identical(other.cooldown, _this.cooldown) || other.cooldown == _this.cooldown) &&
            (identical(other.data, _this.data) || other.data == _this.data) &&
            (identical(other.hideHistory, _this.hideHistory) || other.hideHistory == _this.hideHistory) &&
            (identical(other.hideHistoryBefore, _this.hideHistoryBefore) ||
                other.hideHistoryBefore == _this.hideHistoryBefore) &&
            const DeepCollectionEquality().equals(
              other.invites,
              _this.invites,
            ) &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.rejectInvite, _this.rejectInvite) || other.rejectInvite == _this.rejectInvite) &&
            const DeepCollectionEquality().equals(
              other.removeFilterTags,
              _this.removeFilterTags,
            ) &&
            const DeepCollectionEquality().equals(
              other.removeMembers,
              _this.removeMembers,
            ) &&
            (identical(other.skipPush, _this.skipPush) || other.skipPush == _this.skipPush));
  }

  @override
  int get hashCode {
    final _this = this as UpdateChannelRequest;
    return Object.hash(
      runtimeType,
      _this.acceptInvite,
      const DeepCollectionEquality().hash(_this.addFilterTags),
      const DeepCollectionEquality().hash(_this.addMembers),
      _this.cooldown,
      _this.data,
      _this.hideHistory,
      _this.hideHistoryBefore,
      const DeepCollectionEquality().hash(_this.invites),
      _this.message,
      _this.rejectInvite,
      const DeepCollectionEquality().hash(_this.removeFilterTags),
      const DeepCollectionEquality().hash(_this.removeMembers),
      _this.skipPush,
    );
  }

  @override
  String toString() {
    final _this = this as UpdateChannelRequest;
    return 'UpdateChannelRequest(acceptInvite: ${_this.acceptInvite}, addFilterTags: ${_this.addFilterTags}, addMembers: ${_this.addMembers}, cooldown: ${_this.cooldown}, data: ${_this.data}, hideHistory: ${_this.hideHistory}, hideHistoryBefore: ${_this.hideHistoryBefore}, invites: ${_this.invites}, message: ${_this.message}, rejectInvite: ${_this.rejectInvite}, removeFilterTags: ${_this.removeFilterTags}, removeMembers: ${_this.removeMembers}, skipPush: ${_this.skipPush})';
  }
}
