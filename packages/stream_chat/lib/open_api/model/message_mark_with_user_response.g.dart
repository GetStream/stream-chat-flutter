// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_mark_with_user_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageMarkWithUserResponse _$MessageMarkWithUserResponseFromJson(
  Map<String, dynamic> json,
) => MessageMarkWithUserResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  messageId: json['message_id'] as String,
  type: json['type'] as String,
  user: UserResponse.fromJson(json['user'] as Map<String, dynamic>),
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$MessageMarkWithUserResponseToJson(
  MessageMarkWithUserResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'message_id': instance.messageId,
  'type': instance.type,
  'user': instance.user.toJson(),
  'user_id': instance.userId,
};
