// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_config_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetConfigVersionResponse _$GetConfigVersionResponseFromJson(
  Map<String, dynamic> json,
) => GetConfigVersionResponse(
  config: json['config'] == null ? null : ConfigResponse.fromJson(json['config'] as Map<String, dynamic>),
  duration: json['duration'] as String,
  version: ConfigVersionResponse.fromJson(
    json['version'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$GetConfigVersionResponseToJson(
  GetConfigVersionResponse instance,
) => <String, dynamic>{
  'config': ?instance.config?.toJson(),
  'duration': instance.duration,
  'version': instance.version.toJson(),
};
