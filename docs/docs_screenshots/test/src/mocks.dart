import 'dart:math';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'sample_users.dart';

/// [MockClient] cannot use `when(() => client.state.currentUser)` — mocktail
/// will treat [ClientState.currentUser] as the value of [StreamChatClient.state].
/// Use this helper instead.
void stubMockClientCurrentUser(MockClient client, OwnUser user) {
  final clientState = MockClientState();
  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(user);
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(user));
}

class MockClient extends Mock implements StreamChatClient {
  MockClient() {
    when(() => connectionStatus).thenReturn(ConnectionStatus.connected);
    when(() => connectionStatusStream).thenAnswer((_) => Stream.value(ConnectionStatus.connected));
    final mockState = MockClientState();
    when(() => state).thenReturn(mockState);
  }
}

class MockClientState extends Mock implements ClientState {
  MockClientState() {
    when(() => currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
    when(() => currentUser).thenReturn(OwnUser(id: 'user-id'));
  }
}

class MockChannel extends Mock implements Channel {
  MockChannel({
    this.type = 'test-channel-type',
    this.id = 'test-channel-id',
    this.ownCapabilities = const [
      ChannelCapability.sendMessage,
      ChannelCapability.uploadFile,
    ],
  }) {
    registerFallbackValue(DraftMessage());
    when(() => createDraft(any())).thenAnswer((_) async => CreateDraftResponse());
    when(deleteDraft).thenAnswer((_) async => EmptyResponse());
    when(() => deleteDraft(parentId: any(named: 'parentId'))).thenAnswer((_) async => EmptyResponse());
    when(() => currentUserLastMessageAtStream).thenAnswer((_) => Stream.value(null));
    // What a composer controller reads for its status and slow mode.
    when(() => frozen).thenReturn(false);
    when(() => cooldown).thenReturn(0);
    when(getRemainingCooldown).thenReturn(0);
  }

  @override
  final String type;

  @override
  final String? id;

  @override
  String? get cid {
    if (id != null) return '$type:$id';
    return null;
  }

  @override
  final List<ChannelCapability> ownCapabilities;

  @override
  Stream<List<ChannelCapability>> get ownCapabilitiesStream {
    return Stream.value(ownCapabilities);
  }

  @override
  Future<bool> get initialized async => true;

  @override
  Future<ChannelState> watch({
    bool presence = false,
    PaginationParams? messagesPagination,
    PaginationParams? membersPagination,
    PaginationParams? watchersPagination,
    bool includeScheduledMessages = false,
  }) {
    return Future.value(const ChannelState());
  }

  @override
  // ignore: prefer_expression_function_bodies
  Future<void> keyStroke([String? parentId]) async {
    return;
  }

  @override
  Stream<Event> on([
    String? eventType,
    String? eventType2,
    String? eventType3,
    String? eventType4,
  ]) => const Stream.empty();
}

class MockChannelState extends Mock implements ChannelClientState {
  MockChannelState() {
    when(() => typingEvents).thenReturn({});
    when(() => typingEventsStream).thenAnswer((_) => Stream.value({}));
    when(() => unreadCount).thenReturn(0);
    when(() => unreadCountStream).thenAnswer((_) => Stream.value(0));
    when(() => isUpToDate).thenReturn(true);
    when(() => isUpToDateStream).thenAnswer((_) => Stream.value(true));
    when(() => isMarkedAsUnread).thenReturn(false);
    when(() => read).thenReturn([]);
    when(() => readStream).thenAnswer((_) => Stream.value([]));
    when(() => currentUserReadStream).thenAnswer((_) => Stream.value(null));
    when(() => draft).thenReturn(null);
    when(() => draftStream).thenAnswer((_) => Stream.value(null));
    when(() => pinnedMessages).thenReturn([]);
    when(() => pinnedMessagesStream).thenAnswer((_) => Stream.value([]));
    when(() => channelState).thenReturn(const ChannelState());
    when(() => channelStateStream).thenAnswer((_) => Stream.value(const ChannelState()));
  }
}

class _FakeDraftMessage extends Fake implements DraftMessage {}

/// Sets up a [MockChannel] with all stubs required by [StreamMessageComposer].
void setupMockChannel({
  required MockClient client,
  required MockClientState clientState,
  required MockChannel channel,
  required MockChannelState channelState,
  String channelName = 'test',
  List<Message> messages = const [],
  List<Member> members = const [],
}) {
  // mocktail needs a fallback to use any() on DraftMessage in the draft stubs
  // below. Registration is idempotent so re-calling per setup is safe.
  registerFallbackValue(_FakeDraftMessage());

  final allMembers = members.isNotEmpty ? members : _defaultMembers(channel.id);

  // The channel-level dates are derived from [messages] so the stubs can
  // never contradict the message list the tile previews.
  final lastMessageAt = _latestCreatedAt(messages);
  final currentUserLastMessageAt = _latestCreatedAt(
    messages.where((it) => it.user?.id == clientState.currentUser?.id),
  );

  when(() => client.state).thenReturn(clientState);
  when(() => client.isLocalUnreadCountEnabled).thenReturn(false);
  when(() => channel.lastMessageAt).thenReturn(lastMessageAt);
  when(() => channel.lastMessageAtStream).thenAnswer((_) => Stream.value(lastMessageAt));
  when(() => channel.currentUserLastMessageAt).thenReturn(currentUserLastMessageAt);
  when(
    () => channel.currentUserLastMessageAtStream,
  ).thenAnswer((_) => Stream.value(currentUserLastMessageAt));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.config).thenReturn(ChannelConfig(mutes: true, replies: true));
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channel.getRemainingCooldown(lastMessageAt: any(named: 'lastMessageAt'))).thenReturn(0);
  when(() => channel.isDistinct).thenReturn(false);
  when(() => channel.isGroup).thenReturn(true);
  when(() => channel.isOneToOne).thenReturn(false);
  when(() => channel.isMuted).thenReturn(false);
  when(() => channel.isMutedStream).thenAnswer((_) => Stream.value(false));
  when(() => channel.isPinned).thenReturn(false);
  when(() => channel.isPinnedStream).thenAnswer((_) => Stream.value(false));
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': channelName}));
  when(() => channel.custom).thenReturn({'name': channelName});
  when(() => channel.name).thenReturn(channelName);
  when(() => channel.nameStream).thenAnswer((_) => Stream.value(channelName));
  when(() => channel.image).thenReturn(null);
  when(() => channel.imageStream).thenAnswer((_) => Stream.value(null));
  when(() => channel.memberCount).thenReturn(allMembers.length);
  when(() => channel.memberCountStream).thenAnswer((_) => Stream.value(allMembers.length));
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value(allMembers));
  when(() => channelState.members).thenReturn(allMembers);
  when(() => channelState.messages).thenReturn(messages);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value(messages));
  // Composer auto-saves the draft on deactivate via createDraft/deleteDraft;
  // stub both so widget teardown doesn't leak an unresolved Future as a
  // pending timer.
  when(() => channel.createDraft(any())).thenAnswer((_) async => CreateDraftResponse());
  when(() => channel.deleteDraft(parentId: any(named: 'parentId'))).thenAnswer((_) async => EmptyResponse());
}

/// The most recent [Message.createdAt] in [messages], or `null` when there
/// are none.
DateTime? _latestCreatedAt(Iterable<Message> messages) {
  return messages.fold(null, (latest, message) {
    if (latest == null || message.createdAt.isAfter(latest)) return message.createdAt;
    return latest;
  });
}

/// Creates a [MockChannel] pre-configured with fake data for list views.
MockChannel fakeChannel({
  required MockClient client,
  String id = 'test-channel-id',
  String name = 'General',
  List<Message> messages = const [],
  int unreadCount = 0,
}) {
  final channel = MockChannel(type: 'messaging', id: id);
  final channelState = MockChannelState();
  final clientState = MockClientState();

  setupMockChannel(
    client: client,
    clientState: clientState,
    channel: channel,
    channelState: channelState,
    channelName: name,
    messages: messages,
  );

  when(() => channelState.unreadCount).thenReturn(unreadCount);
  when(() => channelState.unreadCountStream).thenAnswer((_) => Stream.value(unreadCount));

  return channel;
}

/// Picks a stable-but-varied member list for a channel that didn't supply
/// one. Count and selection are seeded off the channel id, so every channel
/// gets a different group avatar across snapshots, but the same channel
/// renders identically run-to-run.
List<Member> _defaultMembers(String? channelId) {
  final rng = Random(_seedFromString(channelId));
  final count = 2 + rng.nextInt(5); // 2..6 members
  final pool = [...sampleUsers]..shuffle(rng);
  return [
    for (final user in pool.take(count)) Member(userId: user.id, user: user),
  ];
}

/// Deterministic 31-base content hash. Dart's `Object.hashCode` for `String`
/// is process-randomized; we need a stable seed for golden reproducibility.
int _seedFromString(String? value) {
  if (value == null || value.isEmpty) return 0;
  var hash = 0;
  for (final code in value.codeUnits) {
    hash = (hash * 31 + code) & 0x7fffffff;
  }
  return hash;
}
