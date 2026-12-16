import '../core/models/channel_model.dart';
import '../event_type.dart';

/// The version of the events a client connection asks for.
///
/// Chosen when the client is created, and applied to every connection it
/// opens.
extension type const EventProtocol._(int _) implements int {
  /// Events carry the channel's loaded members.
  static const legacy = EventProtocol._(0);

  /// Leaves the members out of large channels' events.
  ///
  /// For a large channel, [ChannelModel.members] is `null` on
  /// [EventType.channelUpdated], [EventType.memberAdded],
  /// [EventType.memberUpdated], [EventType.memberRemoved],
  /// [EventType.notificationMessageNew] and
  /// [EventType.notificationAddedToChannel].
  ///
  /// The channel state keeps the members it already has, and
  /// [ChannelModel.memberCount] still updates. Code that reads the members
  /// from these events directly gets none for a large channel.
  static const v3 = EventProtocol._(3);
}
