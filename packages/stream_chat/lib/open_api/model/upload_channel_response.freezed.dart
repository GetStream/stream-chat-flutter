// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'upload_channel_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UploadChannelResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as UploadChannelResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UploadChannelResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.file, _this.file) || other.file == _this.file) &&
            (identical(other.moderationAction, _this.moderationAction) ||
                other.moderationAction == _this.moderationAction) &&
            (identical(other.thumbUrl, _this.thumbUrl) || other.thumbUrl == _this.thumbUrl) &&
            const DeepCollectionEquality().equals(
              other.uploadSizes,
              _this.uploadSizes,
            ));
  }

  @override
  int get hashCode {
    final _this = this as UploadChannelResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.file,
      _this.moderationAction,
      _this.thumbUrl,
      const DeepCollectionEquality().hash(_this.uploadSizes),
    );
  }

  @override
  String toString() {
    final _this = this as UploadChannelResponse;
    return 'UploadChannelResponse(duration: ${_this.duration}, file: ${_this.file}, moderationAction: ${_this.moderationAction}, thumbUrl: ${_this.thumbUrl}, uploadSizes: ${_this.uploadSizes})';
  }
}
