// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'draft_message.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DraftMessage {
  String get id;
  String? get text;
  MessageType get type;
  List<Attachment> get attachments;
  String? get parentId;
  bool? get showInChannel;
  List<User> get mentionedUsers;
  Message? get quotedMessage;
  String? get _quotedMessageId;
  bool get silent;
  String? get command;
  Poll? get poll;
  String? get _pollId;
  Map<String, Object?> get custom;

  @override
  String toString() {
    return 'DraftMessage(id: $id, text: $text, type: $type, attachments: $attachments, parentId: $parentId, showInChannel: $showInChannel, mentionedUsers: $mentionedUsers, quotedMessage: $quotedMessage, _quotedMessageId: $_quotedMessageId, silent: $silent, command: $command, poll: $poll, _pollId: $_pollId, custom: $custom)';
  }
}
