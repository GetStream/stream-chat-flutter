// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_preferences.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatPreferences {
  String? get channelMentions;
  String? get defaultPreference;
  String? get directMentions;
  String? get distinctChannelMessages;
  String? get groupMentions;
  String? get hereMentions;
  String? get roleMentions;
  String? get threadReplies;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatPreferences &&
            (identical(other.channelMentions, channelMentions) || other.channelMentions == channelMentions) &&
            (identical(other.defaultPreference, defaultPreference) || other.defaultPreference == defaultPreference) &&
            (identical(other.directMentions, directMentions) || other.directMentions == directMentions) &&
            (identical(
                  other.distinctChannelMessages,
                  distinctChannelMessages,
                ) ||
                other.distinctChannelMessages == distinctChannelMessages) &&
            (identical(other.groupMentions, groupMentions) || other.groupMentions == groupMentions) &&
            (identical(other.hereMentions, hereMentions) || other.hereMentions == hereMentions) &&
            (identical(other.roleMentions, roleMentions) || other.roleMentions == roleMentions) &&
            (identical(other.threadReplies, threadReplies) || other.threadReplies == threadReplies));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    channelMentions,
    defaultPreference,
    directMentions,
    distinctChannelMessages,
    groupMentions,
    hereMentions,
    roleMentions,
    threadReplies,
  );

  @override
  String toString() {
    return 'ChatPreferences(channelMentions: $channelMentions, defaultPreference: $defaultPreference, directMentions: $directMentions, distinctChannelMessages: $distinctChannelMessages, groupMentions: $groupMentions, hereMentions: $hereMentions, roleMentions: $roleMentions, threadReplies: $threadReplies)';
  }
}
