// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transcribe_message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TranscribeMessageResponse _$TranscribeMessageResponseFromJson(
  Map<String, dynamic> json,
) => TranscribeMessageResponse(
  duration: json['duration'] as String,
  message: MessageResponse.fromJson(json['message'] as Map<String, dynamic>),
);

Map<String, dynamic> _$TranscribeMessageResponseToJson(
  TranscribeMessageResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'message': instance.message.toJson(),
};
