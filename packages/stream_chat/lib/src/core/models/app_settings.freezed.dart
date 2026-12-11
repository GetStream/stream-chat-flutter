// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'app_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AppSettings {
  /// Create a copy of AppSettings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AppSettingsCopyWith<AppSettings> get copyWith =>
      _$AppSettingsCopyWithImpl<AppSettings>(this as AppSettings, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as AppSettings;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AppSettings &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.fileUploadConfig, _this.fileUploadConfig) ||
                other.fileUploadConfig == _this.fileUploadConfig) &&
            (identical(other.imageUploadConfig, _this.imageUploadConfig) ||
                other.imageUploadConfig == _this.imageUploadConfig) &&
            (identical(
                  other.autoTranslationEnabled,
                  _this.autoTranslationEnabled,
                ) ||
                other.autoTranslationEnabled == _this.autoTranslationEnabled) &&
            (identical(
                  other.asyncUrlEnrichEnabled,
                  _this.asyncUrlEnrichEnabled,
                ) ||
                other.asyncUrlEnrichEnabled == _this.asyncUrlEnrichEnabled));
  }

  @override
  int get hashCode {
    final _this = this as AppSettings;
    return Object.hash(
      runtimeType,
      _this.name,
      _this.fileUploadConfig,
      _this.imageUploadConfig,
      _this.autoTranslationEnabled,
      _this.asyncUrlEnrichEnabled,
    );
  }

  @override
  String toString() {
    final _this = this as AppSettings;
    return 'AppSettings(name: ${_this.name}, fileUploadConfig: ${_this.fileUploadConfig}, imageUploadConfig: ${_this.imageUploadConfig}, autoTranslationEnabled: ${_this.autoTranslationEnabled}, asyncUrlEnrichEnabled: ${_this.asyncUrlEnrichEnabled})';
  }
}

/// @nodoc
abstract mixin class $AppSettingsCopyWith<$Res> {
  factory $AppSettingsCopyWith(
    AppSettings value,
    $Res Function(AppSettings) _then,
  ) = _$AppSettingsCopyWithImpl;
  @useResult
  $Res call({
    String name,
    UploadConfig fileUploadConfig,
    UploadConfig imageUploadConfig,
    bool autoTranslationEnabled,
    bool asyncUrlEnrichEnabled,
  });

  $UploadConfigCopyWith<$Res> get fileUploadConfig;
  $UploadConfigCopyWith<$Res> get imageUploadConfig;
}

/// @nodoc
class _$AppSettingsCopyWithImpl<$Res> implements $AppSettingsCopyWith<$Res> {
  _$AppSettingsCopyWithImpl(this._self, this._then);

  final AppSettings _self;
  final $Res Function(AppSettings) _then;

  /// Create a copy of AppSettings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? fileUploadConfig = null,
    Object? imageUploadConfig = null,
    Object? autoTranslationEnabled = null,
    Object? asyncUrlEnrichEnabled = null,
  }) {
    return _then(
      AppSettings(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        fileUploadConfig: null == fileUploadConfig
            ? _self.fileUploadConfig
            : fileUploadConfig // ignore: cast_nullable_to_non_nullable
                  as UploadConfig,
        imageUploadConfig: null == imageUploadConfig
            ? _self.imageUploadConfig
            : imageUploadConfig // ignore: cast_nullable_to_non_nullable
                  as UploadConfig,
        autoTranslationEnabled: null == autoTranslationEnabled
            ? _self.autoTranslationEnabled
            : autoTranslationEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        asyncUrlEnrichEnabled: null == asyncUrlEnrichEnabled
            ? _self.asyncUrlEnrichEnabled
            : asyncUrlEnrichEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }

  /// Create a copy of AppSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UploadConfigCopyWith<$Res> get fileUploadConfig {
    return $UploadConfigCopyWith<$Res>(_self.fileUploadConfig, (value) {
      return _then(_self.copyWith(fileUploadConfig: value));
    });
  }

  /// Create a copy of AppSettings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $UploadConfigCopyWith<$Res> get imageUploadConfig {
    return $UploadConfigCopyWith<$Res>(_self.imageUploadConfig, (value) {
      return _then(_self.copyWith(imageUploadConfig: value));
    });
  }
}
