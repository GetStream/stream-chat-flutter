// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_change_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageChangeSet {
  @override
  bool operator ==(Object other) {
    final _this = this as MessageChangeSet;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageChangeSet &&
            (identical(other.attachments, _this.attachments) || other.attachments == _this.attachments) &&
            (identical(other.custom, _this.custom) || other.custom == _this.custom) &&
            (identical(other.html, _this.html) || other.html == _this.html) &&
            (identical(other.mentionedUserIds, _this.mentionedUserIds) ||
                other.mentionedUserIds == _this.mentionedUserIds) &&
            (identical(other.mml, _this.mml) || other.mml == _this.mml) &&
            (identical(other.pin, _this.pin) || other.pin == _this.pin) &&
            (identical(other.quotedMessageId, _this.quotedMessageId) ||
                other.quotedMessageId == _this.quotedMessageId) &&
            (identical(other.silent, _this.silent) || other.silent == _this.silent) &&
            (identical(other.text, _this.text) || other.text == _this.text));
  }

  @override
  int get hashCode {
    final _this = this as MessageChangeSet;
    return Object.hash(
      runtimeType,
      _this.attachments,
      _this.custom,
      _this.html,
      _this.mentionedUserIds,
      _this.mml,
      _this.pin,
      _this.quotedMessageId,
      _this.silent,
      _this.text,
    );
  }

  @override
  String toString() {
    final _this = this as MessageChangeSet;
    return 'MessageChangeSet(attachments: ${_this.attachments}, custom: ${_this.custom}, html: ${_this.html}, mentionedUserIds: ${_this.mentionedUserIds}, mml: ${_this.mml}, pin: ${_this.pin}, quotedMessageId: ${_this.quotedMessageId}, silent: ${_this.silent}, text: ${_this.text})';
  }
}
