// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_mark_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ChatMarkGroupResponse _$ChatMarkGroupResponseFromJson(
  Map<String, dynamic> json,
) => ChatMarkGroupResponse(
  count: (json['count'] as num).toInt(),
  latestBy: (json['latest_by'] as List<dynamic>)
      .map((e) => ChatMessageMarkerResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ChatMarkGroupResponseToJson(
  ChatMarkGroupResponse instance,
) => <String, dynamic>{
  'count': instance.count,
  'latest_by': instance.latestBy.map((e) => e.toJson()).toList(),
};
