// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllRequest _$SearchAllRequestFromJson(Map<String, dynamic> json) => SearchAllRequest(
  channelsMatchMemberNames: json['channels_match_member_names'] as bool?,
  entities: (json['entities'] as List<dynamic>?)?.map((e) => e as String).toList(),
  limit: (json['limit'] as num?)?.toInt(),
  messagesIncludeMembers: json['messages_include_members'] as bool?,
  next: (json['next'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  query: json['query'] as String?,
);

Map<String, dynamic> _$SearchAllRequestToJson(SearchAllRequest instance) => <String, dynamic>{
  'channels_match_member_names': ?instance.channelsMatchMemberNames,
  'entities': ?instance.entities,
  'limit': ?instance.limit,
  'messages_include_members': ?instance.messagesIncludeMembers,
  'next': ?instance.next,
  'query': ?instance.query,
};
