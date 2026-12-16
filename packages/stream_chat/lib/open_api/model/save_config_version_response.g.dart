// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_config_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SaveConfigVersionResponse _$SaveConfigVersionResponseFromJson(
  Map<String, dynamic> json,
) => SaveConfigVersionResponse(
  duration: json['duration'] as String,
  publishedVersion: (json['published_version'] as num?)?.toInt(),
  version: ConfigVersionResponse.fromJson(
    json['version'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$SaveConfigVersionResponseToJson(
  SaveConfigVersionResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'published_version': ?instance.publishedVersion,
  'version': instance.version.toJson(),
};
