// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllResponse _$SearchAllResponseFromJson(Map<String, dynamic> json) => SearchAllResponse(
  channels: json['channels'] == null
      ? null
      : SearchAllChannelsSection.fromJson(
          json['channels'] as Map<String, dynamic>,
        ),
  duration: json['duration'] as String,
  messages: json['messages'] == null
      ? null
      : SearchAllMessagesSection.fromJson(
          json['messages'] as Map<String, dynamic>,
        ),
  users: json['users'] == null
      ? null
      : SearchAllUsersSection.fromJson(
          json['users'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$SearchAllResponseToJson(SearchAllResponse instance) => <String, dynamic>{
  'channels': ?instance.channels?.toJson(),
  'duration': instance.duration,
  'messages': ?instance.messages?.toJson(),
  'users': ?instance.users?.toJson(),
};
