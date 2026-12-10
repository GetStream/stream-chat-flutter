// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'chat_moderation_v2_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChatModerationV2Response {
  String get action;
  String? get blocklistMatched;
  List<String>? get blocklistsMatched;
  List<String>? get imageHarms;
  String get originalText;
  bool? get platformCircumvented;
  String? get semanticFilterMatched;
  List<String>? get textHarms;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChatModerationV2Response &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.blocklistMatched, blocklistMatched) || other.blocklistMatched == blocklistMatched) &&
            const DeepCollectionEquality().equals(
              other.blocklistsMatched,
              blocklistsMatched,
            ) &&
            const DeepCollectionEquality().equals(
              other.imageHarms,
              imageHarms,
            ) &&
            (identical(other.originalText, originalText) || other.originalText == originalText) &&
            (identical(other.platformCircumvented, platformCircumvented) ||
                other.platformCircumvented == platformCircumvented) &&
            (identical(other.semanticFilterMatched, semanticFilterMatched) ||
                other.semanticFilterMatched == semanticFilterMatched) &&
            const DeepCollectionEquality().equals(other.textHarms, textHarms));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    blocklistMatched,
    const DeepCollectionEquality().hash(blocklistsMatched),
    const DeepCollectionEquality().hash(imageHarms),
    originalText,
    platformCircumvented,
    semanticFilterMatched,
    const DeepCollectionEquality().hash(textHarms),
  );

  @override
  String toString() {
    return 'ChatModerationV2Response(action: $action, blocklistMatched: $blocklistMatched, blocklistsMatched: $blocklistsMatched, imageHarms: $imageHarms, originalText: $originalText, platformCircumvented: $platformCircumvented, semanticFilterMatched: $semanticFilterMatched, textHarms: $textHarms)';
  }
}
