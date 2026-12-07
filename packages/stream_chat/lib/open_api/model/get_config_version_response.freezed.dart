// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_config_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetConfigVersionResponse {
  ConfigResponse? get config;
  String get duration;
  ConfigVersionResponse get version;

  /// Create a copy of GetConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetConfigVersionResponseCopyWith<GetConfigVersionResponse> get copyWith =>
      _$GetConfigVersionResponseCopyWithImpl<GetConfigVersionResponse>(
        this as GetConfigVersionResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetConfigVersionResponse &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.version, version) || other.version == version));
  }

  @override
  int get hashCode => Object.hash(runtimeType, config, duration, version);

  @override
  String toString() {
    return 'GetConfigVersionResponse(config: $config, duration: $duration, version: $version)';
  }
}

/// @nodoc
abstract mixin class $GetConfigVersionResponseCopyWith<$Res> {
  factory $GetConfigVersionResponseCopyWith(
    GetConfigVersionResponse value,
    $Res Function(GetConfigVersionResponse) _then,
  ) = _$GetConfigVersionResponseCopyWithImpl;
  @useResult
  $Res call({
    ConfigResponse? config,
    String duration,
    ConfigVersionResponse version,
  });
}

/// @nodoc
class _$GetConfigVersionResponseCopyWithImpl<$Res> implements $GetConfigVersionResponseCopyWith<$Res> {
  _$GetConfigVersionResponseCopyWithImpl(this._self, this._then);

  final GetConfigVersionResponse _self;
  final $Res Function(GetConfigVersionResponse) _then;

  /// Create a copy of GetConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? config = freezed,
    Object? duration = null,
    Object? version = null,
  }) {
    return _then(
      GetConfigVersionResponse(
        config: freezed == config
            ? _self.config
            : config // ignore: cast_nullable_to_non_nullable
                  as ConfigResponse?,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as ConfigVersionResponse,
      ),
    );
  }
}
