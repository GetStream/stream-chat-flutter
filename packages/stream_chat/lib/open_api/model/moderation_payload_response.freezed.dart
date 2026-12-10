// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_payload_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationPayloadResponse {
  List<String>? get audios;
  Map<String, Object?>? get custom;
  Map<String, String>? get imageIds;
  List<String>? get imageOrderedKeys;
  List<String>? get images;
  List<String>? get otherMedia;
  Map<String, String>? get textIds;
  List<String>? get textOrderedKeys;
  List<String>? get texts;
  List<String>? get videos;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationPayloadResponse &&
            const DeepCollectionEquality().equals(other.audios, audios) &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            const DeepCollectionEquality().equals(other.imageIds, imageIds) &&
            const DeepCollectionEquality().equals(
              other.imageOrderedKeys,
              imageOrderedKeys,
            ) &&
            const DeepCollectionEquality().equals(other.images, images) &&
            const DeepCollectionEquality().equals(
              other.otherMedia,
              otherMedia,
            ) &&
            const DeepCollectionEquality().equals(other.textIds, textIds) &&
            const DeepCollectionEquality().equals(
              other.textOrderedKeys,
              textOrderedKeys,
            ) &&
            const DeepCollectionEquality().equals(other.texts, texts) &&
            const DeepCollectionEquality().equals(other.videos, videos));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(audios),
    const DeepCollectionEquality().hash(custom),
    const DeepCollectionEquality().hash(imageIds),
    const DeepCollectionEquality().hash(imageOrderedKeys),
    const DeepCollectionEquality().hash(images),
    const DeepCollectionEquality().hash(otherMedia),
    const DeepCollectionEquality().hash(textIds),
    const DeepCollectionEquality().hash(textOrderedKeys),
    const DeepCollectionEquality().hash(texts),
    const DeepCollectionEquality().hash(videos),
  );

  @override
  String toString() {
    return 'ModerationPayloadResponse(audios: $audios, custom: $custom, imageIds: $imageIds, imageOrderedKeys: $imageOrderedKeys, images: $images, otherMedia: $otherMedia, textIds: $textIds, textOrderedKeys: $textOrderedKeys, texts: $texts, videos: $videos)';
  }
}
