// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attachment_transcript_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttachmentTranscriptResponse {
  String? get error;
  List<TranscriptLanguageResponse>? get languages;
  String? get status;
  String? get text;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttachmentTranscriptResponse &&
            (identical(other.error, error) || other.error == error) &&
            const DeepCollectionEquality().equals(other.languages, languages) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.text, text) || other.text == text));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    error,
    const DeepCollectionEquality().hash(languages),
    status,
    text,
  );

  @override
  String toString() {
    return 'AttachmentTranscriptResponse(error: $error, languages: $languages, status: $status, text: $text)';
  }
}
