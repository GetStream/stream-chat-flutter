// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatPreferences {
  @override
  bool operator ==(Object other) {
    final _this = this as ChatPreferences;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatPreferences &&
            (identical(other.channelMentions, _this.channelMentions) ||
                other.channelMentions == _this.channelMentions) &&
            (identical(other.defaultPreference, _this.defaultPreference) ||
                other.defaultPreference == _this.defaultPreference) &&
            (identical(other.directMentions, _this.directMentions) || other.directMentions == _this.directMentions) &&
            (identical(
                  other.distinctChannelMessages,
                  _this.distinctChannelMessages,
                ) ||
                other.distinctChannelMessages == _this.distinctChannelMessages) &&
            (identical(other.groupMentions, _this.groupMentions) || other.groupMentions == _this.groupMentions) &&
            (identical(other.hereMentions, _this.hereMentions) || other.hereMentions == _this.hereMentions) &&
            (identical(other.roleMentions, _this.roleMentions) || other.roleMentions == _this.roleMentions) &&
            (identical(other.threadReplies, _this.threadReplies) || other.threadReplies == _this.threadReplies));
  }

  @override
  int get hashCode {
    final _this = this as ChatPreferences;
    return Object.hash(
      runtimeType,
      _this.channelMentions,
      _this.defaultPreference,
      _this.directMentions,
      _this.distinctChannelMessages,
      _this.groupMentions,
      _this.hereMentions,
      _this.roleMentions,
      _this.threadReplies,
    );
  }

  @override
  String toString() {
    final _this = this as ChatPreferences;
    return 'ChatPreferences(channelMentions: ${_this.channelMentions}, defaultPreference: ${_this.defaultPreference}, directMentions: ${_this.directMentions}, distinctChannelMessages: ${_this.distinctChannelMessages}, groupMentions: ${_this.groupMentions}, hereMentions: ${_this.hereMentions}, roleMentions: ${_this.roleMentions}, threadReplies: ${_this.threadReplies})';
  }
}
