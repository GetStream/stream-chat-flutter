import 'dart:async';
import 'dart:convert';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/src/core/http/token.dart';
import 'package:stream_chat/src/core/http/token_manager.dart';
import 'package:stream_chat/src/ws/websocket.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

import '../fakes.dart';
import '../mocks.dart';

void main() {
  late TokenManager tokenManager;
  late WebSocketChannel webSocketChannel;
  late WebSocketSink webSocketSink;
  late WebSocket webSocket;

  setUp(() {
    tokenManager = FakeTokenManager();
    webSocketChannel = MockWebSocketChannel();

    WebSocketChannel channelProvider(
      Uri uri, {
      Iterable<String>? protocols,
    }) => webSocketChannel;

    webSocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://<local-ip>:8800',
      tokenManager: tokenManager,
      webSocketChannelProvider: channelProvider,
    );

    webSocketSink = MockWebSocketSink();
    when(() => webSocketChannel.sink).thenReturn(webSocketSink);
    when(() => webSocketChannel.ready).thenAnswer((_) async {});

    var webSocketController = StreamController<String>.broadcast();
    when(() => webSocketChannel.stream).thenAnswer(
      (_) => webSocketController.stream,
    );
    when(() => webSocketSink.done).thenAnswer(
      (_) => Completer<void>().future,
    );
    when(() => webSocketSink.add(any())).thenAnswer((invocation) {
      webSocketController.add(invocation.positionalArguments.first);
    });
    when(() => webSocketSink.close(any(), any())).thenAnswer(
      (_) async {
        webSocketController.close();
        // re-initializing for future events
        webSocketController = StreamController<String>.broadcast();
      },
    );
  });

  tearDown(() {
    tokenManager.reset();
    webSocket.disconnect();
  });

  test('`connect` successfully with the provided user', () async {
    final user = OwnUser(
      id: 'test-user',
      name: 'test',
    );
    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));
    });

    expectLater(
      webSocket.connectionStatusStream,
      emitsInOrder([
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        ConnectionStatus.connected,
      ]),
    );

    final event = await webSocket.connect(user);

    expect(event.type, EventType.healthCheck);
    expect(event.connectionId, connectionId);
    expect(event.me, isNotNull);
    expect(event.me!.id, user.id);

    addTearDown(timer.cancel);
  });

  test('`connect` does not orphan the channel `ready` error', () async {
    // A failed connect completes `ready` with an error on top of the error it
    // delivers on the stream. Left unlistened, that duplicate is reported to
    // the zone as an unhandled error. https://github.com/GetStream/stream-chat-flutter/issues/2921
    when(() => webSocketChannel.ready).thenAnswer(
      (_) => Future<void>.error(WebSocketChannelException('connect failed')),
    );

    final user = OwnUser(id: 'test-user');
    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));
    });

    await webSocket.connect(user);

    verify(() => webSocketChannel.ready).called(1);
    // Guards against `ready` being read but its error dropped: the orphan would
    // surface here and fail the test.
    await pumpEventQueue();

    addTearDown(timer.cancel);
  });

  test('`connect` fails with a fixed message when the socket cannot open', () async {
    when(() => webSocketChannel.stream).thenAnswer(
      (_) => Stream.error(
        WebSocketChannelException.from(
          Exception(
            "Connection to 'https://example.com:443/connect?json=%7B%7D&version=1#' was not upgraded to websocket",
          ),
        ),
      ),
    );

    await expectLater(
      webSocket.connect(OwnUser(id: 'test-user')),
      throwsA(
        isA<StreamWebSocketError>().having(
          (it) => it.message,
          'message',
          'The WebSocket connection failed',
        ),
      ),
    );
  });

  test('logs the URL it connects to without the query string', () async {
    final logger = Logger.detached('ws')..level = Level.ALL;
    final messages = <String>[];
    final subscription = logger.onRecord.listen((it) => messages.add(it.message));
    addTearDown(subscription.cancel);

    final loggedSocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://example.com:8800',
      tokenManager: tokenManager,
      logger: logger,
      webSocketChannelProvider: (_, {protocols}) => webSocketChannel,
    );
    addTearDown(loggedSocket.disconnect);

    loggedSocket.connect(OwnUser(id: 'test-user')).ignore();
    await pumpEventQueue();

    expect(messages, contains('[connect] #ws; uri: ws://example.com:8800/connect'));
  });

  test('`connect` asks for event protocol v3 when created with it', () async {
    late Uri connectUri;
    final v3Socket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://example.com:8800',
      tokenManager: tokenManager,
      eventProtocol: EventProtocol.v3,
      webSocketChannelProvider: (uri, {protocols}) {
        connectUri = uri;
        return webSocketChannel;
      },
    );
    addTearDown(v3Socket.disconnect);

    v3Socket.connect(OwnUser(id: 'test-user')).ignore();
    await pumpEventQueue();

    final request = json.decode(connectUri.queryParameters['json']!) as Map<String, Object?>;
    expect(request['event_protocol'], 3);
  });

  test('`connect` leaves the event protocol out by default', () async {
    late Uri connectUri;
    final defaultSocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://example.com:8800',
      tokenManager: tokenManager,
      webSocketChannelProvider: (uri, {protocols}) {
        connectUri = uri;
        return webSocketChannel;
      },
    );
    addTearDown(defaultSocket.disconnect);

    defaultSocket.connect(OwnUser(id: 'test-user')).ignore();
    await pumpEventQueue();

    final request = json.decode(connectUri.queryParameters['json']!) as Map<String, Object?>;
    expect(request, isNot(contains('event_protocol')));
  });

  test('`connect` leaves the event protocol out for the legacy protocol', () async {
    late Uri connectUri;
    final legacySocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://example.com:8800',
      tokenManager: tokenManager,
      eventProtocol: EventProtocol.legacy,
      webSocketChannelProvider: (uri, {protocols}) {
        connectUri = uri;
        return webSocketChannel;
      },
    );
    addTearDown(legacySocket.disconnect);

    legacySocket.connect(OwnUser(id: 'test-user')).ignore();
    await pumpEventQueue();

    final request = json.decode(connectUri.queryParameters['json']!) as Map<String, Object?>;
    expect(request, isNot(contains('event_protocol')));
  });

  test('logs a failed open with the message `connect` fails with', () async {
    final logger = Logger.detached('ws')..level = Level.ALL;
    final records = <LogRecord>[];
    final subscription = logger.onRecord.listen(records.add);
    addTearDown(subscription.cancel);

    final loggedSocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'wss://example.com',
      tokenManager: tokenManager,
      logger: logger,
      webSocketChannelProvider: (_, {protocols}) => webSocketChannel,
    );
    addTearDown(loggedSocket.disconnect);
    when(() => webSocketChannel.stream).thenAnswer(
      (_) => Stream.error(
        WebSocketChannelException.from(
          Exception(
            "Connection to 'https://example.com:443/connect?json=%7B%7D&version=1#' was not upgraded to websocket",
          ),
        ),
      ),
    );

    await expectLater(loggedSocket.connect(OwnUser(id: 'test-user')), throwsA(isA<StreamWebSocketError>()));

    final warning = records.firstWhere((it) => it.message.startsWith('[onConnectionError]'));
    expect(
      warning.error,
      isA<StreamWebSocketError>().having((it) => it.message, 'message', 'The WebSocket connection failed'),
    );
  });

  test('`connect` successfully without user details', () async {
    final user = OwnUser(
      id: 'test-user',
      name: 'test',
    );
    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));
    });

    expectLater(
      webSocket.connectionStatusStream,
      emitsInOrder([
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        ConnectionStatus.connected,
      ]),
    );

    final event = await webSocket.connect(
      user,
      includeUserDetails: true,
    );

    expect(event.type, EventType.healthCheck);
    expect(event.connectionId, connectionId);
    expect(event.me, isNotNull);
    expect(event.me!.id, user.id);

    addTearDown(timer.cancel);
  });

  test('`connect`, `disconnect` and `connect` again without waiting', () async {
    final user = OwnUser(
      id: 'test-user',
      name: 'test',
    );
    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final timer = Timer.periodic(const Duration(milliseconds: 300), (_) {
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));
    });

    await webSocket.connect(
      user,
    );

    webSocket
      ..disconnect()
      ..connect(user)
      ..disconnect();
    final event = await webSocket.connect(user);

    expect(event.type, EventType.healthCheck);
    expect(event.connectionId, connectionId);
    expect(event.me, isNotNull);
    expect(event.me!.id, user.id);

    addTearDown(timer.cancel);
  });

  test('`connect` should throw if already in connection attempt', () async {
    final user = OwnUser(id: 'test-user');
    unawaited(webSocket.connect(user));

    // calling again before previous attempt finishes. The guard throws
    // synchronously, so the call has to stay inside a closure.
    expect(
      () => webSocket.connect(user),
      throwsA(isA<StreamWebSocketError>()),
    );
  });

  test('`connect` should throw if `onMessage` contains error', () async {
    final user = OwnUser(id: 'test-user');
    final error = ErrorResponse()
      ..code = 333
      ..message = 'Invalid request';
    // Sends error event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      webSocketSink.add(json.encode({'error': error}));
    });

    expectLater(
      webSocket.connectionStatusStream,
      emitsInOrder([
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        ConnectionStatus.disconnected,
      ]),
    );

    await expectLater(
      webSocket.connect(user),
      throwsA(
        isA<StreamWebSocketError>()
            .having((it) => it.code, 'code', error.code)
            .having((it) => it.message, 'message', error.message),
      ),
    );

    addTearDown(timer.cancel);
  });

  test(
    'should `reconnect` automatically '
    'if `onMessage` throws error after getting connected',
    () async {
      final user = OwnUser(id: 'test-user');
      const connectionId = 'test-connection-id';
      // Sends connect event to web-socket stream
      final timer = Timer(const Duration(milliseconds: 300), () {
        final event = Event(
          type: EventType.healthCheck,
          connectionId: connectionId,
          me: user,
        );
        webSocketSink.add(json.encode(event));
      });

      expectLater(
        webSocket.connectionStatusStream,
        emitsInOrder([
          ConnectionStatus.disconnected,
          ConnectionStatus.connecting,
          ConnectionStatus.connected,
          // starts reconnecting
          ConnectionStatus.connecting,
          ConnectionStatus.connected,
        ]),
      );

      await webSocket.connect(user);

      final error = ErrorResponse()
        ..code = 333
        ..message = 'Invalid request';
      // Sends error event to web-socket stream
      webSocketSink.add(json.encode({'error': error}));

      final reconnectTimer = Timer(const Duration(seconds: 3), () {
        final event = Event(
          type: EventType.healthCheck,
          connectionId: connectionId,
          me: user,
        );
        webSocketSink.add(json.encode(event));
      });

      expect(webSocket.connectionId, connectionId);

      addTearDown(() {
        timer.cancel();
        reconnectTimer.cancel();
      });
    },
  );

  test(
    '`onMessage` should handle `health.check` event if `me` is null',
    () async {
      final user = OwnUser(id: 'test-user');
      const connectionId = 'test-connection-id';
      // Sends connect event to web-socket stream
      final timer = Timer(const Duration(milliseconds: 300), () {
        final event = Event(
          type: EventType.healthCheck,
          connectionId: connectionId,
          me: user,
        );
        webSocketSink.add(json.encode(event));
      });

      expectLater(
        webSocket.connectionStatusStream,
        emitsInOrder([
          ConnectionStatus.disconnected,
          ConnectionStatus.connecting,
          ConnectionStatus.connected,
        ]),
      );

      final event = await webSocket.connect(user);

      expect(event.type, EventType.healthCheck);
      expect(event.connectionId, connectionId);
      expect(event.me, isNotNull);
      expect(event.me!.id, user.id);

      const newConnectionId = 'new-connection-id';
      final healthCheckEvent = Event(
        type: EventType.healthCheck,
        connectionId: newConnectionId,
      );
      webSocketSink.add(json.encode(healthCheckEvent));

      await Future.delayed(const Duration(milliseconds: 300));

      expectLater(webSocket.connectionId, newConnectionId);

      addTearDown(timer.cancel);
    },
  );

  test('should call `onConnectionError` if web-socket stream throws', () async {
    final user = OwnUser(id: 'test-user');
    // Sends connect event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      const error = StreamWebSocketError('test-error');
      webSocketSink.addError(error);
    });

    expectLater(
      webSocket.connectionStatusStream,
      emitsInOrder([
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        // throws error, reconnects
        ConnectionStatus.connected,
      ]),
    );

    webSocket.connect(user);

    // Assuming web-socket stream will add error
    // and web-socket now trying to reconnect
    await Future.delayed(const Duration(seconds: 3));

    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final event = Event(
      type: EventType.healthCheck,
      connectionId: connectionId,
      me: user,
    );
    webSocketSink.add(json.encode(event));

    addTearDown(timer.cancel);
  });

  test(
    'should call `onConnectionClosed` if web-socket stream throws',
    () async {
      final user = OwnUser(id: 'test-user');
      // Sends connect event to web-socket stream
      final timer = Timer(const Duration(milliseconds: 300), () {
        webSocketSink.close();
      });

      expectLater(
        webSocket.connectionStatusStream,
        emitsInOrder([
          ConnectionStatus.disconnected,
          ConnectionStatus.connecting,
          // throws error, reconnects
          ConnectionStatus.connected,
        ]),
      );

      webSocket.connect(user);

      // Assuming web-socket stream will add error
      // and web-socket now trying to reconnect
      await Future.delayed(const Duration(seconds: 3));

      const connectionId = 'test-connection-id';
      // Sends connect event to web-socket stream
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));

      addTearDown(timer.cancel);
    },
  );

  test(
    'should not `reconnect` after connection closes while reconnect is paused',
    () async {
      // Construct with a short health-check interval so we can pump past it
      // within the test and assert no health-check writes happen on the
      // closed sink.
      final pausedWebSocket = WebSocket(
        apiKey: 'api-key',
        baseUrl: 'ws://<local-ip>:8800',
        tokenManager: tokenManager,
        webSocketChannelProvider: (_, {protocols}) => webSocketChannel,
        healthCheckInterval: 1,
        reconnectionMonitorInterval: 1,
      );
      addTearDown(pausedWebSocket.disconnect);

      final user = OwnUser(id: 'test-user');
      const connectionId = 'test-connection-id';
      // Sends connect event to web-socket stream
      final timer = Timer(const Duration(milliseconds: 300), () {
        final event = Event(
          type: EventType.healthCheck,
          connectionId: connectionId,
          me: user,
        );
        webSocketSink.add(json.encode(event));
      });

      final statuses = <ConnectionStatus>[];
      final sub = pausedWebSocket.connectionStatusStream.listen(statuses.add);

      await pausedWebSocket.connect(user);
      expect(pausedWebSocket.reconnectEnabled, isTrue);

      pausedWebSocket.pauseReconnect();
      expect(pausedWebSocket.reconnectEnabled, isFalse);

      // Mark all writes-so-far as verified so the next assertion only sees
      // calls made after the close.
      verify(() => webSocketSink.add(any()));

      // Simulate an OS-initiated socket close.
      webSocketSink.close();

      // Pump well past the health-check interval to prove its timer was
      // cancelled and no further writes are attempted on the dead channel.
      await Future.delayed(const Duration(seconds: 3));

      // Status should settle to disconnected after the paused close, with no
      // `connecting` flicker from a retry attempt.
      expect(statuses, [
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        ConnectionStatus.connected,
        ConnectionStatus.disconnected,
      ]);
      // No additional sink writes after the close.
      verifyNever(() => webSocketSink.add(any()));

      addTearDown(() {
        timer.cancel();
        sub.cancel();
      });
    },
  );

  test(
    'should `reconnect` again after `resumeReconnect`',
    () async {
      final user = OwnUser(id: 'test-user');
      const connectionId = 'test-connection-id';
      final timer = Timer(const Duration(milliseconds: 300), () {
        final event = Event(
          type: EventType.healthCheck,
          connectionId: connectionId,
          me: user,
        );
        webSocketSink.add(json.encode(event));
      });

      await webSocket.connect(user);

      webSocket.pauseReconnect();
      expect(webSocket.reconnectEnabled, isFalse);

      webSocket.resumeReconnect();
      expect(webSocket.reconnectEnabled, isTrue);

      addTearDown(timer.cancel);
    },
  );

  test('a token provider that fails during a refresh does not stall reconnecting', () async {
    final user = OwnUser(id: 'test-user');

    var providerCalls = 0;
    final providerTokenManager = TokenManager();
    await providerTokenManager.setTokenOrProvider(
      user.id,
      provider: (userId) async {
        providerCalls += 1;
        // The refresh after the token expires fails.
        if (providerCalls == 2) throw Exception('token provider is down');
        return Token.development(userId).rawValue;
      },
    );

    var channelsOpened = 0;
    final providerWebSocket = WebSocket(
      apiKey: 'api-key',
      baseUrl: 'ws://<local-ip>:8800',
      tokenManager: providerTokenManager,
      webSocketChannelProvider: (_, {protocols}) {
        channelsOpened += 1;
        return webSocketChannel;
      },
    );
    addTearDown(providerWebSocket.disconnect);

    final timer = Timer(const Duration(milliseconds: 300), () {
      final event = Event(type: EventType.healthCheck, connectionId: 'connection-id', me: user);
      webSocketSink.add(json.encode(event));
    });
    addTearDown(timer.cancel);

    await providerWebSocket.connect(user);
    expect(channelsOpened, 1);

    final tokenExpired = ErrorResponse()
      ..code = ChatErrorCode.tokenExpired.code
      ..message = 'Token expired';
    webSocketSink.add(json.encode({'error': tokenExpired}));

    // The failed refresh still leads to another connection attempt, which
    // fetches a new token instead of reusing the expired one.
    await Future.doWhile(() async {
      await Future<void>.delayed(const Duration(milliseconds: 100));
      return channelsOpened < 2;
    }).timeout(const Duration(seconds: 15));

    expect(providerCalls, 3);
  });

  for (final refreshFails in [true, false]) {
    final outcome = refreshFails ? 'fails' : 'succeeds';
    test('a token refresh that $outcome after `disconnect` does not reconnect', () async {
      final user = OwnUser(id: 'test-user');

      final refresh = Completer<String>();
      var providerCalls = 0;
      var channelsOpened = 0;
      final providerTokenManager = TokenManager();
      await providerTokenManager.setTokenOrProvider(
        user.id,
        provider: (userId) async {
          providerCalls += 1;
          if (providerCalls == 2) return refresh.future;
          return Token.development(userId).rawValue;
        },
      );

      final providerWebSocket = WebSocket(
        apiKey: 'api-key',
        baseUrl: 'ws://<local-ip>:8800',
        tokenManager: providerTokenManager,
        webSocketChannelProvider: (_, {protocols}) {
          channelsOpened += 1;
          return webSocketChannel;
        },
      );
      addTearDown(providerWebSocket.disconnect);

      final timer = Timer(const Duration(milliseconds: 300), () {
        final event = Event(type: EventType.healthCheck, connectionId: 'connection-id', me: user);
        webSocketSink.add(json.encode(event));
      });
      addTearDown(timer.cancel);

      await providerWebSocket.connect(user);

      final tokenExpired = ErrorResponse()
        ..code = ChatErrorCode.tokenExpired.code
        ..message = 'Token expired';
      webSocketSink.add(json.encode({'error': tokenExpired}));

      // Wait for the reconnect to start refreshing the token.
      await Future.doWhile(() async {
        await Future<void>.delayed(const Duration(milliseconds: 100));
        return providerCalls < 2;
      }).timeout(const Duration(seconds: 15));

      providerWebSocket.disconnect();
      if (refreshFails) {
        refresh.completeError(Exception('token provider is down'));
      } else {
        refresh.complete(Token.development(user.id).rawValue);
      }
      await Future<void>.delayed(const Duration(milliseconds: 100));

      expect(providerWebSocket.connectionStatus, ConnectionStatus.disconnected);
      expect(channelsOpened, 1);
    });
  }

  test('`disconnect` successfully disconnects the current user', () async {
    final user = OwnUser(id: 'test-user');
    const connectionId = 'test-connection-id';
    // Sends connect event to web-socket stream
    final timer = Timer(const Duration(milliseconds: 300), () {
      final event = Event(
        type: EventType.healthCheck,
        connectionId: connectionId,
        me: user,
      );
      webSocketSink.add(json.encode(event));
    });

    expectLater(
      webSocket.connectionStatusStream,
      emitsInOrder([
        ConnectionStatus.disconnected,
        ConnectionStatus.connecting,
        ConnectionStatus.connected,
        // after disconnect
        ConnectionStatus.disconnected,
      ]),
    );

    final event = await webSocket.connect(user);

    expect(event.type, EventType.healthCheck);
    expect(event.connectionId, connectionId);
    expect(event.me?.id, user.id);

    webSocket.disconnect();

    addTearDown(timer.cancel);
  });
}
