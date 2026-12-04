// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'own_mark_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OwnMarkResponse _$OwnMarkResponseFromJson(Map<String, dynamic> json) => OwnMarkResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  type: json['type'] as String,
);

Map<String, dynamic> _$OwnMarkResponseToJson(OwnMarkResponse instance) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'type': instance.type,
};
