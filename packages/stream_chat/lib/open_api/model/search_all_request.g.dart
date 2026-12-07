// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllRequest _$SearchAllRequestFromJson(Map<String, dynamic> json) => SearchAllRequest(
  entities: (json['entities'] as List<dynamic>?)?.map((e) => e as String).toList(),
  limit: (json['limit'] as num?)?.toInt(),
  next: (json['next'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  query: json['query'] as String?,
);

Map<String, dynamic> _$SearchAllRequestToJson(SearchAllRequest instance) => <String, dynamic>{
  'entities': instance.entities,
  'limit': instance.limit,
  'next': instance.next,
  'query': instance.query,
};
