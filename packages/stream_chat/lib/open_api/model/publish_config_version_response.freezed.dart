// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publish_config_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublishConfigVersionResponse {
  ConfigResponse? get config;
  String get duration;

  /// Create a copy of PublishConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublishConfigVersionResponseCopyWith<PublishConfigVersionResponse> get copyWith =>
      _$PublishConfigVersionResponseCopyWithImpl<PublishConfigVersionResponse>(
        this as PublishConfigVersionResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublishConfigVersionResponse &&
            (identical(other.config, config) || other.config == config) &&
            (identical(other.duration, duration) || other.duration == duration));
  }

  @override
  int get hashCode => Object.hash(runtimeType, config, duration);

  @override
  String toString() {
    return 'PublishConfigVersionResponse(config: $config, duration: $duration)';
  }
}

/// @nodoc
abstract mixin class $PublishConfigVersionResponseCopyWith<$Res> {
  factory $PublishConfigVersionResponseCopyWith(
    PublishConfigVersionResponse value,
    $Res Function(PublishConfigVersionResponse) _then,
  ) = _$PublishConfigVersionResponseCopyWithImpl;
  @useResult
  $Res call({ConfigResponse? config, String duration});
}

/// @nodoc
class _$PublishConfigVersionResponseCopyWithImpl<$Res> implements $PublishConfigVersionResponseCopyWith<$Res> {
  _$PublishConfigVersionResponseCopyWithImpl(this._self, this._then);

  final PublishConfigVersionResponse _self;
  final $Res Function(PublishConfigVersionResponse) _then;

  /// Create a copy of PublishConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? config = freezed, Object? duration = null}) {
    return _then(
      PublishConfigVersionResponse(
        config: freezed == config
            ? _self.config
            : config // ignore: cast_nullable_to_non_nullable
                  as ConfigResponse?,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
