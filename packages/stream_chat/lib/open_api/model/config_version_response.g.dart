// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'config_version_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ConfigVersionResponse _$ConfigVersionResponseFromJson(
  Map<String, dynamic> json,
) => ConfigVersionResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  createdBy: json['created_by'] as String,
  published: json['published'] as bool,
  version: (json['version'] as num).toInt(),
);

Map<String, dynamic> _$ConfigVersionResponseToJson(
  ConfigVersionResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'created_by': instance.createdBy,
  'published': instance.published,
  'version': instance.version,
};
