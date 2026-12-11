// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_draft_payload_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatDraftPayloadResponse {
  List<Attachment>? get attachments;
  Map<String, Object?> get custom;
  String? get html;
  String get id;
  List<UserResponse>? get mentionedUsers;
  String? get mml;
  String? get parentId;
  String? get pollId;
  String? get quotedMessageId;
  bool? get showInChannel;
  bool? get silent;
  String get text;
  String? get type;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatDraftPayloadResponse &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.html, html) || other.html == html) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.mentionedUsers,
              mentionedUsers,
            ) &&
            (identical(other.mml, mml) || other.mml == mml) &&
            (identical(other.parentId, parentId) || other.parentId == parentId) &&
            (identical(other.pollId, pollId) || other.pollId == pollId) &&
            (identical(other.quotedMessageId, quotedMessageId) || other.quotedMessageId == quotedMessageId) &&
            (identical(other.showInChannel, showInChannel) || other.showInChannel == showInChannel) &&
            (identical(other.silent, silent) || other.silent == silent) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(custom),
    html,
    id,
    const DeepCollectionEquality().hash(mentionedUsers),
    mml,
    parentId,
    pollId,
    quotedMessageId,
    showInChannel,
    silent,
    text,
    type,
  );

  @override
  String toString() {
    return 'ChatDraftPayloadResponse(attachments: $attachments, custom: $custom, html: $html, id: $id, mentionedUsers: $mentionedUsers, mml: $mml, parentId: $parentId, pollId: $pollId, quotedMessageId: $quotedMessageId, showInChannel: $showInChannel, silent: $silent, text: $text, type: $type)';
  }
}
