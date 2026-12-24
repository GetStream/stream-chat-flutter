import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class MockClient extends Mock implements StreamChatClient {
  MockClient() {
    when(() => connectionStatus).thenReturn(ConnectionStatus.connected);
    when(() => connectionStatusStream).thenAnswer((_) => Stream.value(ConnectionStatus.connected));
    // Built outside the stub, since its constructor stubs too.
    final clientState = MockClientState();
    when(() => state).thenReturn(clientState);
    when(() => appSettings).thenReturn(const AppSettings());
  }
}

class MockClientState extends Mock implements ClientState {
  MockClientState() {
    // A composer waits on the client's channels for a channel that has not
    // been created yet.
    when(() => channelsStream).thenAnswer((_) => const Stream.empty());
  }
}

class MockChannel extends Mock implements Channel {
  MockChannel({
    this.type = 'test-channel-type',
    this.id = 'test-channel-id',
    List<ChannelCapability> ownCapabilities = const [
      ChannelCapability.sendMessage,
      ChannelCapability.sendReply,
      ChannelCapability.uploadFile,
    ],
    Stream<Event>? eventStream,
    Stream<List<ChannelCapability>>? capabilitiesUpdates,
  }) : _ownCapabilities = ownCapabilities, // ignore: prefer_initializing_formals
       _eventStream = eventStream ?? const Stream.empty(),
       capabilitiesUpdates = capabilitiesUpdates?.asBroadcastStream() {
    // Followed here, so [ownCapabilities] reads the updates even unheard.
    this.capabilitiesUpdates?.listen((it) => _ownCapabilities = it);
    registerFallbackValue(DraftMessage());
    when(() => createDraft(any())).thenAnswer((_) async => CreateDraftResponse());
    when(deleteDraft).thenAnswer((_) async => EmptyResponse());
    when(() => deleteDraft(parentId: any(named: 'parentId'))).thenAnswer((_) async => EmptyResponse());
    when(() => currentUserLastMessageAtStream).thenAnswer((_) => Stream.value(null));
    when(() => isGroup).thenReturn(false);
    when(() => isOneToOne).thenReturn(false);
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

  List<ChannelCapability> _ownCapabilities;

  @override
  List<ChannelCapability> get ownCapabilities => _ownCapabilities;

  /// The capabilities [ownCapabilitiesStream] emits, when a test changes them.
  final Stream<List<ChannelCapability>>? capabilitiesUpdates;

  @override
  Stream<List<ChannelCapability>> get ownCapabilitiesStream {
    return capabilitiesUpdates ?? Stream.value(ownCapabilities);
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
  Future<void> stopTyping([String? parentId]) async {}

  final Stream<Event> _eventStream;

  @override
  Stream<Event> on([
    String? eventType,
    String? eventType2,
    String? eventType3,
    String? eventType4,
  ]) {
    if (eventType == null) return _eventStream;
    return _eventStream.where((e) => e.type == eventType);
  }
}

class MockChannelState extends Mock implements ChannelClientState {
  MockChannelState() {
    when(() => typingEvents).thenReturn({});
    when(() => typingEventsStream).thenAnswer((_) => Stream.value({}));
    when(() => unreadCount).thenReturn(0);
    when(() => isUpToDate).thenReturn(true);
    when(() => isMarkedAsUnread).thenReturn(false);
    when(() => read).thenReturn([]);
    when(() => draftStream).thenAnswer((_) => Stream.value(null));
    when(() => threadDraftStream(any())).thenAnswer((_) => Stream.value(null));
    when(() => channelStateStream).thenAnswer((_) => const Stream.empty());
    when(() => membersStream).thenAnswer((_) => const Stream.empty());
  }
}

class MockNavigatorObserver extends Mock implements NavigatorObserver {}

class MockVoidCallback extends Mock {
  void call();
}

class MockValueChanged<T> extends Mock {
  void call(T value);
}

class MockAttachmentHandler extends Mock implements StreamAttachmentHandler {}

class MockMember extends Mock implements Member {}

class MockUser extends Mock implements User {}

class MockOwnUser extends Mock implements OwnUser {}

class MockAttachment extends Mock implements Attachment {}

class MockStreamMemberListController extends Mock implements StreamMemberListController {
  @override
  PagedValue<int, Member> value = const PagedValue.loading();
}

class MockMessage extends Mock implements Message {}
