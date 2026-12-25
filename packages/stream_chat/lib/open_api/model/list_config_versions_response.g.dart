// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'list_config_versions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ListConfigVersionsResponse _$ListConfigVersionsResponseFromJson(
  Map<String, dynamic> json,
) => ListConfigVersionsResponse(
  duration: json['duration'] as String,
  publishedVersion: (json['published_version'] as num?)?.toInt(),
  versions: (json['versions'] as List<dynamic>)
      .map((e) => ConfigVersionResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ListConfigVersionsResponseToJson(
  ListConfigVersionsResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'published_version': ?instance.publishedVersion,
  'versions': instance.versions.map((e) => e.toJson()).toList(),
};
