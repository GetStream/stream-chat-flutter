// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_content_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageContentResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ScheduledMessageContentResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageContentResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.html, _this.html) || other.html == _this.html) &&
            (identical(other.mentionedChannel, _this.mentionedChannel) ||
                other.mentionedChannel == _this.mentionedChannel) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroupIds,
              _this.mentionedGroupIds,
            ) &&
            (identical(other.mentionedHere, _this.mentionedHere) || other.mentionedHere == _this.mentionedHere) &&
            const DeepCollectionEquality().equals(
              other.mentionedRoles,
              _this.mentionedRoles,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              _this.mentionedUsers,
            ) &&
            (identical(other.mml, _this.mml) || other.mml == _this.mml) &&
            (identical(other.parentId, _this.parentId) || other.parentId == _this.parentId) &&
            (identical(other.pinExpires, _this.pinExpires) || other.pinExpires == _this.pinExpires) &&
            (identical(other.pinned, _this.pinned) || other.pinned == _this.pinned) &&
            (identical(other.pollId, _this.pollId) || other.pollId == _this.pollId) &&
            (identical(other.quotedMessage, _this.quotedMessage) || other.quotedMessage == _this.quotedMessage) &&
            (identical(other.quotedMessageId, _this.quotedMessageId) ||
                other.quotedMessageId == _this.quotedMessageId) &&
            const DeepCollectionEquality().equals(
              other.restrictedVisibility,
              _this.restrictedVisibility,
            ) &&
            (identical(other.sharedLocation, _this.sharedLocation) || other.sharedLocation == _this.sharedLocation) &&
            (identical(other.showInChannel, _this.showInChannel) || other.showInChannel == _this.showInChannel) &&
            (identical(other.silent, _this.silent) || other.silent == _this.silent) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.type, _this.type) || other.type == _this.type));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledMessageContentResponse;
    return Object.hashAll([
      runtimeType,
      const DeepCollectionEquality().hash(_this.attachments),
      const DeepCollectionEquality().hash(_this.custom),
      _this.html,
      _this.mentionedChannel,
      const DeepCollectionEquality().hash(_this.mentionedGroupIds),
      _this.mentionedHere,
      const DeepCollectionEquality().hash(_this.mentionedRoles),
      const DeepCollectionEquality().hash(_this.mentionedUsers),
      _this.mml,
      _this.parentId,
      _this.pinExpires,
      _this.pinned,
      _this.pollId,
      _this.quotedMessage,
      _this.quotedMessageId,
      const DeepCollectionEquality().hash(_this.restrictedVisibility),
      _this.sharedLocation,
      _this.showInChannel,
      _this.silent,
      _this.text,
      _this.type,
    ]);
  }

  @override
  String toString() {
    final _this = this as ScheduledMessageContentResponse;
    return 'ScheduledMessageContentResponse(attachments: ${_this.attachments}, custom: ${_this.custom}, html: ${_this.html}, mentionedChannel: ${_this.mentionedChannel}, mentionedGroupIds: ${_this.mentionedGroupIds}, mentionedHere: ${_this.mentionedHere}, mentionedRoles: ${_this.mentionedRoles}, mentionedUsers: ${_this.mentionedUsers}, mml: ${_this.mml}, parentId: ${_this.parentId}, pinExpires: ${_this.pinExpires}, pinned: ${_this.pinned}, pollId: ${_this.pollId}, quotedMessage: ${_this.quotedMessage}, quotedMessageId: ${_this.quotedMessageId}, restrictedVisibility: ${_this.restrictedVisibility}, sharedLocation: ${_this.sharedLocation}, showInChannel: ${_this.showInChannel}, silent: ${_this.silent}, text: ${_this.text}, type: ${_this.type})';
  }
}
