// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_own_mark_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatOwnMarkResponse _$ChatOwnMarkResponseFromJson(Map<String, dynamic> json) => ChatOwnMarkResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  type: json['type'] as String,
);

Map<String, dynamic> _$ChatOwnMarkResponseToJson(
  ChatOwnMarkResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'type': instance.type,
};
