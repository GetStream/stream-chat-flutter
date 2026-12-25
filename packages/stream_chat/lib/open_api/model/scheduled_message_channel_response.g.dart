// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'scheduled_message_channel_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ScheduledMessageChannelResponse _$ScheduledMessageChannelResponseFromJson(
  Map<String, dynamic> json,
) => ScheduledMessageChannelResponse(
  cid: json['cid'] as String,
  id: json['id'] as String,
  image: json['image'] as String?,
  memberCount: (json['member_count'] as num).toInt(),
  members: (json['members'] as List<dynamic>)
      .map((e) => ChannelMemberResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String?,
  type: json['type'] as String,
);

Map<String, dynamic> _$ScheduledMessageChannelResponseToJson(
  ScheduledMessageChannelResponse instance,
) => <String, dynamic>{
  'cid': instance.cid,
  'id': instance.id,
  'image': ?instance.image,
  'member_count': instance.memberCount,
  'members': instance.members.map((e) => e.toJson()).toList(),
  'name': ?instance.name,
  'type': instance.type,
};
