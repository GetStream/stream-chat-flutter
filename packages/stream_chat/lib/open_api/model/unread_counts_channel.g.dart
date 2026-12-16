// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unread_counts_channel.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UnreadCountsChannel _$UnreadCountsChannelFromJson(Map<String, dynamic> json) => UnreadCountsChannel(
  channelId: json['channel_id'] as String,
  hasUnread: json['has_unread'] as bool,
  lastRead: const StreamDateTimeConverter().fromJson(
    json['last_read'] as Object,
  ),
  softUnread: json['soft_unread'] as bool?,
  unreadCount: (json['unread_count'] as num).toInt(),
);

Map<String, dynamic> _$UnreadCountsChannelToJson(
  UnreadCountsChannel instance,
) => <String, dynamic>{
  'channel_id': instance.channelId,
  'has_unread': instance.hasUnread,
  'last_read': const StreamDateTimeConverter().toJson(instance.lastRead),
  'soft_unread': ?instance.softUnread,
  'unread_count': instance.unreadCount,
};
