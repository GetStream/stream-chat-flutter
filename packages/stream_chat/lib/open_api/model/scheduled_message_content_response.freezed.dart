// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'scheduled_message_content_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ScheduledMessageContentResponse {
  List<Attachment>? get attachments;
  Map<String, Object?> get custom;
  String? get html;
  bool? get mentionedChannel;
  List<String>? get mentionedGroupIds;
  bool? get mentionedHere;
  List<String>? get mentionedRoles;
  List<String>? get mentionedUsers;
  String? get mml;
  String? get parentId;
  DateTime? get pinExpires;
  bool? get pinned;
  String? get pollId;
  MessageResponse? get quotedMessage;
  String? get quotedMessageId;
  List<String>? get restrictedVisibility;
  ScheduledMessageLocation? get sharedLocation;
  bool? get showInChannel;
  bool? get silent;
  String get text;
  String? get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledMessageContentResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.html, html) || other.html == html) &&
            (identical(other.mentionedChannel, mentionedChannel) || other.mentionedChannel == mentionedChannel) &&
            const DeepCollectionEquality().equals(
              other.mentionedGroupIds,
              mentionedGroupIds,
            ) &&
            (identical(other.mentionedHere, mentionedHere) || other.mentionedHere == mentionedHere) &&
            const DeepCollectionEquality().equals(
              other.mentionedRoles,
              mentionedRoles,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            (identical(other.mml, mml) || other.mml == mml) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.pinExpires, pinExpires) || other.pinExpires == pinExpires) &&
            (identical(other.pinned, pinned) || other.pinned == pinned) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.quotedMessage, quotedMessage) || other.quotedMessage == quotedMessage) &&
            (identical(other.quotedMessageId, quotedMessageId) || other.quotedMessageId == quotedMessageId) &&
            const DeepCollectionEquality().equals(
              other.restrictedVisibility,
              restrictedVisibility,
            ) &&
            (identical(other.sharedLocation, sharedLocation) || other.sharedLocation == sharedLocation) &&
            (identical(other.showInChannel, showInChannel) || other.showInChannel == showInChannel) &&
            (identical(other.silent, silent) || other.silent == silent) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hashAll([
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(custom),
    html,
    mentionedChannel,
    const DeepCollectionEquality().hash(mentionedGroupIds),
    mentionedHere,
    const DeepCollectionEquality().hash(mentionedRoles),
    const DeepCollectionEquality().hash(mentionedUsers),
    mml,
    parentId,
    pinExpires,
    pinned,
    pollId,
    quotedMessage,
    quotedMessageId,
    const DeepCollectionEquality().hash(restrictedVisibility),
    sharedLocation,
    showInChannel,
    silent,
    text,
    type,
  ]);

  @override
  String toString() {
    return 'ScheduledMessageContentResponse(attachments: $attachments, custom: $custom, html: $html, mentionedChannel: $mentionedChannel, mentionedGroupIds: $mentionedGroupIds, mentionedHere: $mentionedHere, mentionedRoles: $mentionedRoles, mentionedUsers: $mentionedUsers, mml: $mml, parentId: $parentId, pinExpires: $pinExpires, pinned: $pinned, pollId: $pollId, quotedMessage: $quotedMessage, quotedMessageId: $quotedMessageId, restrictedVisibility: $restrictedVisibility, sharedLocation: $sharedLocation, showInChannel: $showInChannel, silent: $silent, text: $text, type: $type)';
  }
}
