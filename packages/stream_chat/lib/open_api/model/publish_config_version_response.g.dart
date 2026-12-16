// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'publish_config_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublishConfigVersionResponse _$PublishConfigVersionResponseFromJson(
  Map<String, dynamic> json,
) => PublishConfigVersionResponse(
  config: json['config'] == null ? null : ConfigResponse.fromJson(json['config'] as Map<String, dynamic>),
  duration: json['duration'] as String,
);

Map<String, dynamic> _$PublishConfigVersionResponseToJson(
  PublishConfigVersionResponse instance,
) => <String, dynamic>{
  'config': ?instance.config?.toJson(),
  'duration': instance.duration,
};
