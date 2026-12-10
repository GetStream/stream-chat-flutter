// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadChannelResponse {
  String get duration;
  String? get file;
  String? get moderationAction;
  String? get thumbUrl;
  List<ImageSize>? get uploadSizes;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadChannelResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.file, file) || other.file == file) &&
            (identical(other.moderationAction, moderationAction) || other.moderationAction == moderationAction) &&
            (identical(other.thumbUrl, thumbUrl) || other.thumbUrl == thumbUrl) &&
            const DeepCollectionEquality().equals(
              other.uploadSizes,
              uploadSizes,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    file,
    moderationAction,
    thumbUrl,
    const DeepCollectionEquality().hash(uploadSizes),
  );

  @override
  String toString() {
    return 'UploadChannelResponse(duration: $duration, file: $file, moderationAction: $moderationAction, thumbUrl: $thumbUrl, uploadSizes: $uploadSizes)';
  }
}
