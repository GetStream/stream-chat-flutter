// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auto_translation_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AutoTranslationConfig {
  DetectMemberLanguagesConfig? get detectMemberLanguages;

  /// Create a copy of AutoTranslationConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AutoTranslationConfigCopyWith<AutoTranslationConfig> get copyWith =>
      _$AutoTranslationConfigCopyWithImpl<AutoTranslationConfig>(
        this as AutoTranslationConfig,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AutoTranslationConfig &&
            (identical(other.detectMemberLanguages, detectMemberLanguages) ||
                other.detectMemberLanguages == detectMemberLanguages));
  }

  @override
  int get hashCode => Object.hash(runtimeType, detectMemberLanguages);

  @override
  String toString() {
    return 'AutoTranslationConfig(detectMemberLanguages: $detectMemberLanguages)';
  }
}

/// @nodoc
abstract mixin class $AutoTranslationConfigCopyWith<$Res> {
  factory $AutoTranslationConfigCopyWith(
    AutoTranslationConfig value,
    $Res Function(AutoTranslationConfig) _then,
  ) = _$AutoTranslationConfigCopyWithImpl;
  @useResult
  $Res call({DetectMemberLanguagesConfig? detectMemberLanguages});
}

/// @nodoc
class _$AutoTranslationConfigCopyWithImpl<$Res> implements $AutoTranslationConfigCopyWith<$Res> {
  _$AutoTranslationConfigCopyWithImpl(this._self, this._then);

  final AutoTranslationConfig _self;
  final $Res Function(AutoTranslationConfig) _then;

  /// Create a copy of AutoTranslationConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? detectMemberLanguages = freezed}) {
    return _then(
      AutoTranslationConfig(
        detectMemberLanguages: freezed == detectMemberLanguages
            ? _self.detectMemberLanguages
            : detectMemberLanguages // ignore: cast_nullable_to_non_nullable
                  as DetectMemberLanguagesConfig?,
      ),
    );
  }
}
