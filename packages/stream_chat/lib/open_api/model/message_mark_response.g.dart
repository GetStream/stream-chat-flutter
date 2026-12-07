// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_mark_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageMarkResponse _$MessageMarkResponseFromJson(Map<String, dynamic> json) => MessageMarkResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  messageId: json['message_id'] as String,
  type: json['type'] as String,
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$MessageMarkResponseToJson(
  MessageMarkResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'message_id': instance.messageId,
  'type': instance.type,
  'user_id': instance.userId,
};
