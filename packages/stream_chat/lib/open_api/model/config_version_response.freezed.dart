// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'config_version_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ConfigVersionResponse {
  DateTime get createdAt;
  String get createdBy;
  bool get published;
  int get version;

  /// Create a copy of ConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ConfigVersionResponseCopyWith<ConfigVersionResponse> get copyWith =>
      _$ConfigVersionResponseCopyWithImpl<ConfigVersionResponse>(
        this as ConfigVersionResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ConfigVersionResponse &&
            (identical(other.createdAt, createdAt) || other.createdAt == createdAt) &&
            (identical(other.createdBy, createdBy) || other.createdBy == createdBy) &&
            (identical(other.published, published) || other.published == published) &&
            (identical(other.version, version) || other.version == version));
  }

  @override
  int get hashCode => Object.hash(runtimeType, createdAt, createdBy, published, version);

  @override
  String toString() {
    return 'ConfigVersionResponse(createdAt: $createdAt, createdBy: $createdBy, published: $published, version: $version)';
  }
}

/// @nodoc
abstract mixin class $ConfigVersionResponseCopyWith<$Res> {
  factory $ConfigVersionResponseCopyWith(
    ConfigVersionResponse value,
    $Res Function(ConfigVersionResponse) _then,
  ) = _$ConfigVersionResponseCopyWithImpl;
  @useResult
  $Res call({
    DateTime createdAt,
    String createdBy,
    bool published,
    int version,
  });
}

/// @nodoc
class _$ConfigVersionResponseCopyWithImpl<$Res> implements $ConfigVersionResponseCopyWith<$Res> {
  _$ConfigVersionResponseCopyWithImpl(this._self, this._then);

  final ConfigVersionResponse _self;
  final $Res Function(ConfigVersionResponse) _then;

  /// Create a copy of ConfigVersionResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? createdAt = null,
    Object? createdBy = null,
    Object? published = null,
    Object? version = null,
  }) {
    return _then(
      ConfigVersionResponse(
        createdAt: null == createdAt
            ? _self.createdAt
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime,
        createdBy: null == createdBy
            ? _self.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as String,
        published: null == published
            ? _self.published
            : published // ignore: cast_nullable_to_non_nullable
                  as bool,
        version: null == version
            ? _self.version
            : version // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
