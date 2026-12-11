// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_member_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelMemberRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as ChannelMemberRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelMemberRequest &&
            (identical(other.channelRole, _this.channelRole) || other.channelRole == _this.channelRole) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as ChannelMemberRequest;
    return Object.hash(
      runtimeType,
      _this.channelRole,
      const DeepCollectionEquality().hash(_this.custom),
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as ChannelMemberRequest;
    return 'ChannelMemberRequest(channelRole: ${_this.channelRole}, custom: ${_this.custom}, user: ${_this.user}, userId: ${_this.userId})';
  }
}
