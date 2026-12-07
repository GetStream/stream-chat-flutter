// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hook_events.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

HookEvents _$HookEventsFromJson(Map<String, dynamic> json) => HookEvents(
  description: json['description'] as String,
  name: json['name'] as String,
  products: (json['products'] as List<dynamic>).map((e) => e as String).toList(),
);

Map<String, dynamic> _$HookEventsToJson(HookEvents instance) => <String, dynamic>{
  'description': instance.description,
  'name': instance.name,
  'products': instance.products,
};
