import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class MockClient extends Mock implements StreamChatClient {
  MockClient() {
    when(() => connectionStatus).thenReturn(ConnectionStatus.connected);
    when(() => connectionStatusStream).thenAnswer((_) => Stream.value(ConnectionStatus.connected));
    when(() => state).thenReturn(MockClientState());
  }
}

class MockClientState extends Mock implements ClientState {}

class MockChannel extends Mock implements Channel {
  MockChannel({
    this.type = 'test-channel-type',
    this.id = 'test-channel-id',
    this.ownCapabilities = const [
      ChannelCapability.sendMessage,
      ChannelCapability.uploadFile,
    ],
    Stream<ChatEvent>? eventStream,
    this.capabilitiesUpdates,
  }) : _eventStream = eventStream ?? const Stream.empty() {
    registerFallbackValue(DraftMessage());
    when(() => createDraft(any())).thenAnswer(
      (invocation) async => Result.success(
        CreateDraftResponse(
          duration: '0ms',
          draft: Draft(
            channelCid: 'messaging:test',
            createdAt: DateTime.utc(2020),
            message: invocation.positionalArguments.first as DraftMessage,
          ),
        ),
      ),
    );
    when(deleteDraft).thenAnswer((_) async => const Result.success(null));
    when(() => keyStroke(any())).thenAnswer((_) async => const Result.success(null));
    when(() => deleteDraft(parentId: any(named: 'parentId'))).thenAnswer((_) async => const Result.success(null));
    when(() => currentUserLastMessageAtStream).thenAnswer((_) => Stream.value(null));
    when(() => isGroup).thenReturn(false);
    when(() => isOneToOne).thenReturn(false);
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

  /// The capabilities [ownCapabilitiesStream] emits, when a test changes them.
  final Stream<List<ChannelCapability>>? capabilitiesUpdates;

  @override
  Stream<List<ChannelCapability>> get ownCapabilitiesStream {
    return capabilitiesUpdates ?? Stream.value(ownCapabilities);
  }

  @override
  Future<bool> get initialized async => true;

  @override
  Future<Result<ChannelStateResponse>> watch({
    bool presence = false,
    PaginationParams? messagesPagination,
    PaginationParams? membersPagination,
    PaginationParams? watchersPagination,
    bool includeScheduledMessages = false,
  }) {
    return Future.value(const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())));
  }

  final Stream<ChatEvent> _eventStream;

  @override
  Stream<T> on<T extends ChatEvent>([
    String? eventType,
    String? eventType2,
    String? eventType3,
    String? eventType4,
  ]) {
    final events = switch (eventType) {
      null => _eventStream,
      _ => _eventStream.where((e) => e.type == eventType),
    };
    return events.where((e) => e is T).cast<T>();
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
