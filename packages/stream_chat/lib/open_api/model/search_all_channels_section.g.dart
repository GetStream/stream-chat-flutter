// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_channels_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllChannelsSection _$SearchAllChannelsSectionFromJson(
  Map<String, dynamic> json,
) => SearchAllChannelsSection(
  channels: (json['channels'] as List<dynamic>?)
      ?.map(
        (e) => ChannelStateResponseFields.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  error: json['error'] == null ? null : SearchAllSectionError.fromJson(json['error'] as Map<String, dynamic>),
  next: json['next'] as String?,
  warning: json['warning'] == null ? null : SearchAllWarning.fromJson(json['warning'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SearchAllChannelsSectionToJson(
  SearchAllChannelsSection instance,
) => <String, dynamic>{
  'channels': ?instance.channels?.map((e) => e.toJson()).toList(),
  'error': ?instance.error?.toJson(),
  'next': ?instance.next,
  'warning': ?instance.warning?.toJson(),
};
