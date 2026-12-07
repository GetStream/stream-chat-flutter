// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_message_mark_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CreateMessageMarkResponse _$CreateMessageMarkResponseFromJson(
  Map<String, dynamic> json,
) => CreateMessageMarkResponse(
  created: json['created'] as bool,
  duration: json['duration'] as String,
  mark: MessageMarkResponse.fromJson(json['mark'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CreateMessageMarkResponseToJson(
  CreateMessageMarkResponse instance,
) => <String, dynamic>{
  'created': instance.created,
  'duration': instance.duration,
  'mark': instance.mark.toJson(),
};
