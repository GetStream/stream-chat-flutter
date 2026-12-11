// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mark_group_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

MarkGroupResponse _$MarkGroupResponseFromJson(Map<String, dynamic> json) => MarkGroupResponse(
  count: (json['count'] as num).toInt(),
  latestBy: (json['latest_by'] as List<dynamic>)
      .map((e) => MessageMarkerResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$MarkGroupResponseToJson(MarkGroupResponse instance) => <String, dynamic>{
  'count': instance.count,
  'latest_by': instance.latestBy.map((e) => e.toJson()).toList(),
};
