// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_config_versions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListConfigVersionsResponse {
  String get duration;
  int? get publishedVersion;
  List<ConfigVersionResponse> get versions;

  /// Create a copy of ListConfigVersionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListConfigVersionsResponseCopyWith<ListConfigVersionsResponse> get copyWith =>
      _$ListConfigVersionsResponseCopyWithImpl<ListConfigVersionsResponse>(
        this as ListConfigVersionsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListConfigVersionsResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.publishedVersion, publishedVersion) || other.publishedVersion == publishedVersion) &&
            const DeepCollectionEquality().equals(other.versions, versions));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    publishedVersion,
    const DeepCollectionEquality().hash(versions),
  );

  @override
  String toString() {
    return 'ListConfigVersionsResponse(duration: $duration, publishedVersion: $publishedVersion, versions: $versions)';
  }
}

/// @nodoc
abstract mixin class $ListConfigVersionsResponseCopyWith<$Res> {
  factory $ListConfigVersionsResponseCopyWith(
    ListConfigVersionsResponse value,
    $Res Function(ListConfigVersionsResponse) _then,
  ) = _$ListConfigVersionsResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    int? publishedVersion,
    List<ConfigVersionResponse> versions,
  });
}

/// @nodoc
class _$ListConfigVersionsResponseCopyWithImpl<$Res> implements $ListConfigVersionsResponseCopyWith<$Res> {
  _$ListConfigVersionsResponseCopyWithImpl(this._self, this._then);

  final ListConfigVersionsResponse _self;
  final $Res Function(ListConfigVersionsResponse) _then;

  /// Create a copy of ListConfigVersionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? publishedVersion = freezed,
    Object? versions = null,
  }) {
    return _then(
      ListConfigVersionsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        publishedVersion: freezed == publishedVersion
            ? _self.publishedVersion
            : publishedVersion // ignore: cast_nullable_to_non_nullable
                  as int?,
        versions: null == versions
            ? _self.versions
            : versions // ignore: cast_nullable_to_non_nullable
                  as List<ConfigVersionResponse>,
      ),
    );
  }
}
