// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_change_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageChangeSet {
  bool get attachments;
  bool get custom;
  bool get html;
  bool get mentionedUserIds;
  bool get mml;
  bool get pin;
  bool get quotedMessageId;
  bool get silent;
  bool get text;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageChangeSet &&
            (identical(other.attachments, attachments) || other.attachments == attachments) &&
            (identical(other.custom, custom) || other.custom == custom) &&
            (identical(other.html, html) || other.html == html) &&
            (identical(other.mentionedUserIds, mentionedUserIds) || other.mentionedUserIds == mentionedUserIds) &&
            (identical(other.mml, mml) || other.mml == mml) &&
            (identical(other.pin, pin) || other.pin == pin) &&
            (identical(other.quotedMessageId, quotedMessageId) || other.quotedMessageId == quotedMessageId) &&
            (identical(other.silent, silent) || other.silent == silent) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    attachments,
    custom,
    html,
    mentionedUserIds,
    mml,
    pin,
    quotedMessageId,
    silent,
    text,
  );

  @override
  String toString() {
    return 'MessageChangeSet(attachments: $attachments, custom: $custom, html: $html, mentionedUserIds: $mentionedUserIds, mml: $mml, pin: $pin, quotedMessageId: $quotedMessageId, silent: $silent, text: $text)';
  }
}
