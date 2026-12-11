// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attachment_transcript_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttachmentTranscriptResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as AttachmentTranscriptResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttachmentTranscriptResponse &&
            (identical(other.error, _this.error) || other.error == _this.error) &&
            const DeepCollectionEquality().equals(
              other.languages,
              _this.languages,
            ) &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.text, _this.text) || other.text == _this.text));
  }

  @override
  int get hashCode {
    final _this = this as AttachmentTranscriptResponse;
    return Object.hash(
      runtimeType,
      _this.error,
      const DeepCollectionEquality().hash(_this.languages),
      _this.status,
      _this.text,
    );
  }

  @override
  String toString() {
    final _this = this as AttachmentTranscriptResponse;
    return 'AttachmentTranscriptResponse(error: ${_this.error}, languages: ${_this.languages}, status: ${_this.status}, text: ${_this.text})';
  }
}
