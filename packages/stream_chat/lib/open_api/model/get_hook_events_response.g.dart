// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_hook_events_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

GetHookEventsResponse _$GetHookEventsResponseFromJson(
  Map<String, dynamic> json,
) => GetHookEventsResponse(
  duration: json['duration'] as String,
  events: (json['events'] as List<dynamic>).map((e) => HookEvents.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$GetHookEventsResponseToJson(
  GetHookEventsResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'events': instance.events.map((e) => e.toJson()).toList(),
};
