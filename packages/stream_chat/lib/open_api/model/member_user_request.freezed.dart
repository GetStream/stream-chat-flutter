// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'member_user_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MemberUserRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as MemberUserRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MemberUserRequest &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.image, _this.image) || other.image == _this.image) &&
            (identical(other.invisible, _this.invisible) || other.invisible == _this.invisible) &&
            (identical(other.language, _this.language) || other.language == _this.language) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.privacySettings, _this.privacySettings) ||
                other.privacySettings == _this.privacySettings));
  }

  @override
  int get hashCode {
    final _this = this as MemberUserRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.image,
      _this.invisible,
      _this.language,
      _this.name,
      _this.privacySettings,
    );
  }

  @override
  String toString() {
    final _this = this as MemberUserRequest;
    return 'MemberUserRequest(custom: ${_this.custom}, id: ${_this.id}, image: ${_this.image}, invisible: ${_this.invisible}, language: ${_this.language}, name: ${_this.name}, privacySettings: ${_this.privacySettings})';
  }
}
