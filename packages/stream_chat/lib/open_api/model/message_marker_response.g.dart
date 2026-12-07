// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_marker_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MessageMarkerResponse _$MessageMarkerResponseFromJson(
  Map<String, dynamic> json,
) => MessageMarkerResponse(
  createdAt: const StreamDateTimeConverter().fromJson(
    json['created_at'] as Object,
  ),
  userId: json['user_id'] as String,
);

Map<String, dynamic> _$MessageMarkerResponseToJson(
  MessageMarkerResponse instance,
) => <String, dynamic>{
  'created_at': const StreamDateTimeConverter().toJson(instance.createdAt),
  'user_id': instance.userId,
};
