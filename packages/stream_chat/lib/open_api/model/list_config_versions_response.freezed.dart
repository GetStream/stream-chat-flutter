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
