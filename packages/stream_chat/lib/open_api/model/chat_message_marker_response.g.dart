// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_message_marker_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMessageMarkerResponse _$ChatMessageMarkerResponseFromJson(
  Map<String, dynamic> json,
) => ChatMessageMarkerResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$ChatMessageMarkerResponseToJson(
  ChatMessageMarkerResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'user_id': instance.userId,
};
