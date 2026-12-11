// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_user_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberUserRequest {
  Map<String, Object?>? get custom;
  String get id;
  String? get image;
  bool? get invisible;
  String? get language;
  String? get name;
  PrivacySettingsResponse? get privacySettings;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberUserRequest &&
            const DeepCollectionEquality().equals(other.custom, custom) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.image, image) || other.image == image) &&
            (identical(other.invisible, invisible) || other.invisible == invisible) &&
            (identical(other.language, language) || other.language == language) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.privacySettings, privacySettings) || other.privacySettings == privacySettings));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(custom),
    id,
    image,
    invisible,
    language,
    name,
    privacySettings,
  );

  @override
  String toString() {
    return 'MemberUserRequest(custom: $custom, id: $id, image: $image, invisible: $invisible, language: $language, name: $name, privacySettings: $privacySettings)';
  }
}
