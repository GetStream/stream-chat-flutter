import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../fakes.dart';
import '../mocks.dart';
import '../utils.dart';
import '../ws/fake_chat_server.dart';

void main() {
  // The store holds the connection the cached state belongs to, and only the
  // hello frame names one.
  test('StreamChatClient stores the connection the hello frame established', () async {
    final (:client, :persistence, server: _) = await _connectedClient();

    final captured = verify(() => persistence.updateConnectionInfo(captureAny())).captured;

    expect(captured, hasLength(1));
    expect(
      captured.single,
      isA<HealthCheckEvent>().having((it) => it.connectionId, 'connectionId', isNotEmpty),
    );
    expect(client.connectionStatus, ConnectionStatus.connected);
  });

  test('StreamChatClient does not store a health check that arrives after the hello frame', () async {
    final (client: _, :persistence, :server) = await _connectedClient();

    server.send(healthCheckFrame());
    await pumpEventQueue();

    verify(() => persistence.updateConnectionInfo(any())).called(1);
  });
}

// A client connected through a [FakeChatServer], storing its state in a
// mocked persistence client.
Future<({StreamChatClient client, MockPersistenceClient persistence, FakeChatServer server})> _connectedClient() async {
  registerFallbackValue(
    HealthCheckEvent(
      connectionId: 'fallback',
      me: OwnUser(id: 'fallback'),
    ),
  );

  final user = User(id: 'test-user-id');
  final persistence = MockPersistenceClient();
  when(() => persistence.updateLastSyncAt(any())).thenAnswer((_) => Future.value());
  when(persistence.getLastSyncAt).thenAnswer((_) async => null);
  when(() => persistence.updateConnectionInfo(any())).thenAnswer((_) => Future.value());

  final defaultApi = MockDefaultApi();
  when(defaultApi.getApp).thenAnswer((_) async => Result.success(fakeGetApplicationResponse()));

  final server = FakeChatServer(user: OwnUser.fromUser(user));
  final client = StreamChatClient(
    'test-api-key',
    defaultApi: defaultApi,
    chatApi: FakeChatApi(),
    wsProvider: server.connect,
  )..chatPersistenceClient = persistence;
  addTearDown(client.dispose);

  await client.connectUser(user, testUserToken(user.id).rawValue);
  await pumpEventQueue();

  return (client: client, persistence: persistence, server: server);
}
