import '../core/models/channel_model.dart';
import '../event_type.dart';

/// The version of the events a client connection asks for.
///
/// Chosen when the client is created, and applied to every connection it
/// opens.
extension type const EventProtocol._(int _) implements int {
  /// Events carry the channel's loaded members.
  static const legacy = EventProtocol._(0);

  /// Leaves the members out of the channel some events carry, for channels
  /// with more than 100 members.
  ///
  /// The events are [EventType.channelUpdated], [EventType.memberAdded],
  /// [EventType.memberUpdated], [EventType.memberRemoved],
  /// [EventType.notificationMessageNew] and
  /// [EventType.notificationAddedToChannel]. For a channel with more than 100
  /// members their channel's [ChannelModel.members] is `null`, which keeps
  /// them small. Channels with 100 members or fewer receive the same events as
  /// with [legacy].
  ///
  /// The members already loaded for a channel are kept, and
  /// [ChannelModel.memberCount] still updates. Code that reads the members of
  /// these events itself, rather than the channel's state, gets none for a
  /// large channel.
  static const v3 = EventProtocol._(3);
}
