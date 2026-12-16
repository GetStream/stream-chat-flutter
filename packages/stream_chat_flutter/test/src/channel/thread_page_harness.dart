import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/src/message_input/stream_chat_message_input.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

/// A message scheduled in the channel, or in the thread of [parentId].
ScheduledMessage scheduledMessage({String? parentId}) {
  return ScheduledMessage(
    id: 'scheduled-id',
    cid: 'test-channel-type:test-channel-id',
    user: User(id: 'user-id'),
    message: Message(id: 'scheduled-id', text: 'Later', parentId: parentId),
    scheduledAt: DateTime(2026, 10, 23, 9),
    status: ScheduledMessageStatus.scheduled,
  );
}

/// The page's message list.
StreamMessageListView messageListView(WidgetTester tester) {
  return tester.widget<StreamMessageListView>(find.byType(StreamMessageListView));
}

/// The controller the page created and handed to its composer.
StreamMessageComposerController composerController(WidgetTester tester) {
  return tester.widget<StreamChatMessageInput>(find.byType(StreamChatMessageInput)).controller;
}

/// The focus node the page created and handed to its composer.
FocusNode composerFocusNode(WidgetTester tester) {
  return tester.widget<StreamChatMessageInput>(find.byType(StreamChatMessageInput)).focusNode!;
}

/// A loaded channel of [client] with the thread of [parent], in which the
/// current user can reply and schedule messages.
MockChannel stubThreadChannel(MockClient client, Message parent) {
  final channel = MockChannel(
    ownCapabilities: [
      ChannelCapability.sendMessage,
      ChannelCapability.sendReply,
      ChannelCapability.uploadFile,
      ChannelCapability.scheduleMessage,
    ],
  );
  final channelState = MockChannelState();
  // The thread is loaded — an empty reply list, not a missing one, is what
  // takes the message list out of its skeleton-loading state.
  final threads = {parent.id: <Message>[]};

  when(() => channel.client).thenReturn(client);
  when(() => channel.state).thenReturn(channelState);
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channel.lastMessageAt).thenReturn(null);
  when(() => channel.name).thenReturn('test');
  when(() => channel.nameStream).thenAnswer((_) => Stream.value('test'));
  when(() => channel.image).thenReturn(null);
  when(() => channel.imageStream).thenAnswer((_) => Stream.value(null));
  when(() => channel.isMuted).thenReturn(false);
  when(() => channel.isMutedStream).thenAnswer((_) => Stream.value(false));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(
    () => channel.getReplies(
      any(),
      options: any(named: 'options'),
      preferOffline: any(named: 'preferOffline'),
    ),
  ).thenAnswer((_) async => QueryRepliesResponse()..messages = []);

  when(() => channelState.members).thenReturn([]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.threads).thenReturn(threads);
  when(() => channelState.threadsStream).thenAnswer((_) => Stream.value(threads));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.isUpToDateStream).thenAnswer((_) => Stream.value(true));
  when(() => channelState.unreadCountStream).thenAnswer((_) => Stream.value(0));
  when(() => channelState.readStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.currentUserRead).thenReturn(null);
  when(() => channelState.currentUserReadStream).thenAnswer((_) => const Stream.empty());
  return channel;
}

/// Gives the thread of [parentId] in [channel] a saved draft of [text].
void stubThreadDraft(MockChannel channel, String parentId, String text) {
  final channelState = channel.state! as MockChannelState;
  final draft = Draft(
    channelCid: channel.cid!,
    createdAt: DateTime(2026, 12),
    parentId: parentId,
    message: DraftMessage(text: text, parentId: parentId),
  );
  when(() => channelState.threadDraft(parentId)).thenReturn(draft);
  when(() => channelState.threadDraftStream(parentId)).thenAnswer((_) => Stream.value(draft));
}

/// Pumps a [StreamThreadPage] for [parent], in a channel holding
/// [scheduledMessages], and returns the channel.
Future<MockChannel> pumpThreadPage(
  WidgetTester tester, {
  Message? parent,
  StreamSurfaceStyle surfaceStyle = StreamSurfaceStyle.regular,
  StreamSurfaceStyle? headerSurfaceStyle,
  void Function(Message message)? onViewInChannelTap,
  bool automaticallyImplyLeading = true,
  VoidCallback? onBackPressed,
  bool pushOntoARoute = false,
  List<ScheduledMessage> scheduledMessages = const [],
  StreamScheduledMessagesBannerTapCallback? onScheduledMessagesBannerTap,
  StreamChatConfigurationData? configData,
  ValueListenable<MockChannel?>? channelSwap,
  ValueListenable<Message?>? parentSwap,
}) async {
  final originalRecordPlatform = RecordPlatform.instance;
  RecordPlatform.instance = FakeRecordPlatform();
  addTearDown(() => RecordPlatform.instance = originalRecordPlatform);

  final client = MockClient();
  final clientState = MockClientState();
  final currentUser = OwnUser(id: 'user-id');
  final parentMessage = parent ?? Message(id: 'parent-id', text: 'Hello world!');
  final channel = stubThreadChannel(client, parentMessage);

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(currentUser);
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(currentUser));
  when(() => clientState.totalUnreadCount).thenReturn(0);
  when(() => clientState.totalUnreadCountStream).thenAnswer((_) => Stream.value(0));
  // Keyed by cid so the header's back button can resolve the channel's unread
  // count. Without it StreamUnreadIndicator.channels gets a null stream and
  // renders nothing, which silently makes the back button untappable.
  final channelsById = {channel.cid!: channel};
  when(() => clientState.channels).thenReturn(channelsById);
  when(() => clientState.channelsStream).thenAnswer((_) => Stream.value(channelsById));

  when(() => clientState.scheduledMessages).thenReturn(scheduledMessages);
  when(
    () => clientState.scheduledMessagesStream,
  ).thenAnswer((_) => Stream.value(scheduledMessages));

  StreamThreadPage buildPage(Message parent) => StreamThreadPage(
    parent: parent,
    onViewInChannelTap: onViewInChannelTap,
    automaticallyImplyLeading: automaticallyImplyLeading,
    onBackPressed: onBackPressed,
    onScheduledMessagesBannerTap: onScheduledMessagesBannerTap,
  );
  // A parent swap rebuilds the page with that parent, as a parent widget
  // opening another thread would.
  final page = switch (parentSwap) {
    final swap? => ValueListenableBuilder(
      valueListenable: swap,
      builder: (context, swapped, _) => buildPage(swapped ?? parentMessage),
    ),
    null => buildPage(parentMessage),
  };

  await tester.pumpWidget(
    MaterialApp(
      theme: ThemeData(extensions: [StreamTheme(surfaceStyle: surfaceStyle)]),
      // Chat context lives above the navigator so it survives a pop.
      builder: (context, child) => StreamChat(
        client: client,
        configData: configData,
        themeData: switch (headerSurfaceStyle) {
          final surfaceStyle? => StreamChatThemeData(
            threadHeaderTheme: StreamAppBarThemeData(style: StreamAppBarStyle(surfaceStyle: surfaceStyle)),
          ),
          _ => null,
        },
        child: switch (channelSwap) {
          final swap? => ValueListenableBuilder(
            valueListenable: swap,
            builder: (context, swapped, _) => StreamChannel(channel: swapped ?? channel, child: child!),
          ),
          null => StreamChannel(channel: channel, child: child!),
        },
      ),
      // '/thread' seeds the stack with '/' underneath it, giving the back
      // button something to pop to.
      initialRoute: pushOntoARoute ? '/thread' : '/',
      routes: {
        '/': (_) => pushOntoARoute ? const Scaffold(body: SizedBox.shrink()) : page,
        '/thread': (_) => page,
      },
    ),
  );

  await tester.pumpAndSettle();
  return channel;
}
