// ignore_for_file: lines_longer_than_80_chars

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'mocks.dart';

Future<StreamChannelState> _pumpStreamChannel(
  WidgetTester tester,
  Channel channel, {
  bool openAtFirstUnread = true,
}) async {
  StreamChannelState? channelState;
  await tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: StreamChannel(
          channel: channel,
          openAtFirstUnread: openAtFirstUnread,
          child: Builder(
            builder: (context) {
              channelState = StreamChannel.of(context);
              return const Text('Channel Content');
            },
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return channelState!;
}

void main() {
  group('StreamChannel.of()', () {
    testWidgets(
      'should return StreamChannelState when StreamChannel is found in widget tree',
      (tester) async {
        final mockChannel = MockChannel();
        StreamChannelState? channelState;

        // Build a widget that accesses the channel state
        final testWidget = MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: mockChannel,
              child: Builder(
                builder: (context) {
                  // Access the channel state
                  channelState = StreamChannel.of(context);
                  return const Text('Child Widget');
                },
              ),
            ),
          ),
        );

        await tester.pumpWidget(testWidget);
        await tester.pumpAndSettle();

        expect(channelState, isNotNull);
        expect(channelState?.channel, equals(mockChannel));
      },
    );

    testWidgets(
      'should throw FlutterError when StreamChannel is not found in widget tree',
      (tester) async {
        Object? caughtError;

        final testWidget = MaterialApp(
          home: Builder(
            builder: (context) {
              try {
                StreamChannel.of(context);
              } catch (error) {
                caughtError = error;
              }
              return const Text('Child Widget');
            },
          ),
        );

        await tester.pumpWidget(testWidget);

        expect(caughtError, isA<FlutterError>());
      },
    );
  });

  group('StreamChannel.maybeOf()', () {
    testWidgets(
      'should return StreamChannelState when StreamChannel is found in widget tree',
      (tester) async {
        final mockChannel = MockChannel();
        StreamChannelState? channelState;

        final testWidget = MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: mockChannel,
              child: Builder(
                builder: (context) {
                  channelState = StreamChannel.maybeOf(context);
                  return const Text('Child Widget');
                },
              ),
            ),
          ),
        );

        await tester.pumpWidget(testWidget);
        await tester.pumpAndSettle();

        expect(channelState, isNotNull);
        expect(channelState?.channel, equals(mockChannel));
      },
    );

    testWidgets(
      'should return null when StreamChannel is not found in widget tree',
      (tester) async {
        StreamChannelState? channelState;

        final testWidget = MaterialApp(
          home: Builder(
            builder: (context) {
              channelState = StreamChannel.maybeOf(context);
              return const Text('Child Widget');
            },
          ),
        );

        await tester.pumpWidget(testWidget);

        expect(channelState, isNull);
      },
    );
  });

  testWidgets(
    'should render child widget when channel has no CID (locally created)',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn(null);

      // A simple widget that provides StreamChannel
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            child: const Text('Child Widget'),
          ),
        ),
      );

      // Pump the widget
      await tester.pumpWidget(testWidget);

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);

      // Wait for initialization to complete
      await tester.pumpAndSettle();

      // Now should show the child
      expect(find.text('Child Widget'), findsOneWidget);
    },
  );

  testWidgets(
    'should display loading indicator then render child for initialized channel',
    (tester) async {
      final mockChannel = MockChannel();
      when(() => mockChannel.cid).thenReturn('test:channel');
      when(() => mockChannel.state.unreadCount).thenReturn(0);
      when(() => mockChannel.state.isUpToDate).thenReturn(true);

      // A simple widget that provides StreamChannel
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: mockChannel,
            child: const Text('Child Widget'),
          ),
        ),
      );

      // Pump the widget
      await tester.pumpWidget(testWidget);

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);

      // Wait for initialization to complete
      await tester.pumpAndSettle();

      // Now should show the child
      expect(find.text('Child Widget'), findsOneWidget);
    },
  );

  testWidgets(
    'should call watch() to initialize channel with valid CID before rendering child',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn('test:channel');
      when(nonInitializedMockChannel.watch).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );

      // A simple widget that provides StreamChannel
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            child: const Text('Child Widget'),
          ),
        ),
      );

      // Pump the widget
      await tester.pumpWidget(testWidget);

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);

      // Wait for initialization to complete
      await tester.pumpAndSettle();

      // Now should show the child
      expect(find.text('Child Widget'), findsOneWidget);

      // Verify watch was called
      verify(nonInitializedMockChannel.watch).called(1);
    },
  );

  testWidgets(
    'should immediately show child and skip loading when showLoading is false',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn('test:channel');
      when(nonInitializedMockChannel.watch).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );

      // A simple widget that provides StreamChannel
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            showLoading: false,
            child: const Text('Child Widget'),
          ),
        ),
      );

      // Pump the widget
      await tester.pumpWidget(testWidget);

      // Should show the child directly
      expect(find.byType(CircularProgressIndicator), findsNothing);
      expect(find.text('Child Widget'), findsOneWidget);

      // Wait for initialization to complete
      await tester.pumpAndSettle();

      // Should still show the child
      expect(find.text('Child Widget'), findsOneWidget);
    },
  );

  testWidgets(
    'should use provided loadingBuilder for custom loading indicator',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn('test:channel');
      when(nonInitializedMockChannel.watch).thenAnswer(
        (_) => Future.microtask(
          () => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
        ),
      );

      // A widget with custom loading indicator
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            loadingBuilder: (_) => const Text('Custom Loading'),
            child: const Text('Child Widget'),
          ),
        ),
      );

      await tester.pumpWidget(testWidget);

      // Should show custom loading widget
      expect(find.text('Custom Loading'), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);

      // Wait for initialization to complete
      await tester.pumpAndSettle();

      // Now should show the child
      expect(find.text('Child Widget'), findsOneWidget);
      expect(find.text('Custom Loading'), findsNothing);
    },
  );

  testWidgets(
    'should display default error widget when channel initialization fails',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn('test:channel');
      // Important: Making initialization fail with a direct error
      when(nonInitializedMockChannel.watch).thenThrow('Failed to connect');

      // A widget relying on the default error builder.
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            child: const Text('Child Widget'),
          ),
        ),
      );

      await tester.pumpWidget(testWidget);

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for error to occur
      await tester.pumpAndSettle();

      // Should show a safe, generic error message instead of the raw error.
      expect(find.text('Failed to connect'), findsNothing);
      expect(find.text('Oops, something went wrong'), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);
    },
  );

  testWidgets(
    'should use provided errorBuilder when channel initialization fails',
    (tester) async {
      final nonInitializedMockChannel = NonInitializedMockChannel();
      when(() => nonInitializedMockChannel.cid).thenReturn('test:channel');
      // Important: Making initialization fail with a direct error
      when(nonInitializedMockChannel.watch).thenThrow('Failed to connect');

      // A widget with custom error handler
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: nonInitializedMockChannel,
            errorBuilder: (_, error, stk) => const Text('Custom Error'),
            child: const Text('Child Widget'),
          ),
        ),
      );

      await tester.pumpWidget(testWidget);

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for error to occur
      await tester.pumpAndSettle();

      // Should show error widget with the error message
      expect(find.text('Custom Error'), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);
    },
  );

  testWidgets(
    'errorBuilder receives the unwrapped error, not a ParallelWaitError',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      const networkError = StreamNetworkException(message: 'connection failed');
      when(channel.watch).thenThrow(networkError);

      Object? capturedError;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              errorBuilder: (_, error, _) {
                capturedError = error;
                return const Text('Custom Error');
              },
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The builder gets the real cause, not the aggregate wrapper.
      expect(capturedError, isNot(isA<ParallelWaitError>()));
      expect(capturedError, same(networkError));
    },
  );

  testWidgets(
    'default errorBuilder never renders the raw error and shows a generic message',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      const rawError = StreamApiException(
        code: StreamErrorCode.internalError,
        message: 'super secret internal failure',
        statusCode: 500,
      );
      when(channel.watch).thenThrow(rawError);

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The raw error string must not leak to the UI.
      expect(find.textContaining('StreamApiException'), findsNothing);
      expect(find.textContaining('super secret internal failure'), findsNothing);
      expect(find.text('Oops, something went wrong'), findsOneWidget);
    },
  );

  testWidgets(
    'default errorBuilder shows a connection message for connection errors',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      when(channel.watch).thenThrow(
        const StreamNetworkException(message: 'connection failed'),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('No Internet Connection'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'retry() re-runs initialization and clears the error on success',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      var attempts = 0;
      when(channel.watch).thenAnswer((_) async {
        attempts++;
        if (attempts == 1) {
          return const Result.failure(StreamClientException(message: 'boom'));
        }
        return const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState()));
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The error state is shown and the child is hidden.
      expect(find.text('Oops, something went wrong'), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);

      // Retrying re-runs init; the second watch succeeds and the child renders.
      tester.state<StreamChannelState>(find.byType(StreamChannel)).retry();
      await tester.pumpAndSettle();

      expect(find.text('Child Widget'), findsOneWidget);
      expect(find.text('Oops, something went wrong'), findsNothing);
      expect(attempts, 2);
    },
  );

  testWidgets(
    'retry() shows the loading state again instead of the stale error',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      Completer<Result<ChannelStateResponse>>? secondWatch;
      var attempts = 0;
      when(channel.watch).thenAnswer((_) {
        attempts++;
        if (attempts == 1) {
          return Future.value(const Result.failure(StreamClientException(message: 'boom')));
        }
        secondWatch = Completer<Result<ChannelStateResponse>>();
        return secondWatch!.future;
      });

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Oops, something went wrong'), findsOneWidget);

      // Retry while the second attempt is still in flight.
      tester.state<StreamChannelState>(find.byType(StreamChannel)).retry();
      await tester.pump();

      // The loading state is shown again — not the stale error snapshot that
      // FutureBuilder retains across the future reassignment.
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('Oops, something went wrong'), findsNothing);

      // Completing the in-flight watch renders the child.
      secondWatch!.complete(
        const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );
      await tester.pumpAndSettle();
      expect(find.text('Child Widget'), findsOneWidget);
    },
  );

  testWidgets(
    'retry into a persistent failure surfaces the error without leaking',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      // Always fails, so the retry fails again.
      when(channel.watch).thenAnswer(
        (_) async => const Result.failure(StreamClientException(message: 'boom')),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: StreamChannel(
              channel: channel,
              child: const Text('Child Widget'),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Oops, something went wrong'), findsOneWidget);

      // Retry while still failing. The init future errors before the deferred
      // rebuild resubscribes; without the `..ignore()` guard this leaks an
      // unhandled async error, which the test binding reports as a failure.
      tester.state<StreamChannelState>(find.byType(StreamChannel)).retry();
      await tester.pumpAndSettle();

      // Error UI still shown, and no unhandled error was thrown.
      expect(find.text('Oops, something went wrong'), findsOneWidget);
      expect(find.text('Child Widget'), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets(
    'uses DefaultStreamChannelBuilders.errorBuilder when none is provided',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      when(channel.watch).thenAnswer(
        (_) async => const Result.failure(StreamClientException(message: 'boom')),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: DefaultStreamChannelBuilders(
            errorBuilder: (_, _, _) => const Text('Inherited Error'),
            child: Scaffold(
              body: StreamChannel(
                channel: channel,
                child: const Text('Child Widget'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // The inherited default is used, not the built-in one.
      expect(find.text('Inherited Error'), findsOneWidget);
      expect(find.text('Oops, something went wrong'), findsNothing);
    },
  );

  testWidgets(
    'explicit errorBuilder wins over DefaultStreamChannelBuilders',
    (tester) async {
      final channel = NonInitializedMockChannel();
      when(() => channel.cid).thenReturn('test:channel');
      when(channel.watch).thenAnswer(
        (_) async => const Result.failure(StreamClientException(message: 'boom')),
      );

      await tester.pumpWidget(
        MaterialApp(
          home: DefaultStreamChannelBuilders(
            errorBuilder: (_, _, _) => const Text('Inherited Error'),
            child: Scaffold(
              body: StreamChannel(
                channel: channel,
                errorBuilder: (_, _, _) => const Text('Explicit Error'),
                child: const Text('Child Widget'),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Explicit Error'), findsOneWidget);
      expect(find.text('Inherited Error'), findsNothing);
    },
  );

  testWidgets(
    'should query channel at specific message when initialMessageId is provided',
    (tester) async {
      final mockChannel = MockChannel();
      when(() => mockChannel.cid).thenReturn('test:channel');

      when(
        () => mockChannel.query(
          messagesPagination: any(named: 'messagesPagination'),
          preferOffline: any(named: 'preferOffline'),
        ),
      ).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );

      // Build a widget with initialMessageId
      final testWidget = MaterialApp(
        home: Scaffold(
          body: StreamChannel(
            channel: mockChannel,
            initialMessageId: 'test-message-id',
            child: const Text('Child Widget'),
          ),
        ),
      );

      await tester.pumpWidget(testWidget);
      await tester.pumpAndSettle();

      // Verify query was called to load the channel at the initial message
      verify(
        () => mockChannel.query(
          messagesPagination: any(named: 'messagesPagination'),
          preferOffline: any(named: 'preferOffline'),
        ),
      ).called(1);
    },
  );

  testWidgets(
    'should reinitialize and call watch() when channel CID changes',
    (tester) async {
      // First channel
      final mockChannel1 = MockChannel();
      when(() => mockChannel1.cid).thenReturn('test:channel1');
      when(() => mockChannel1.state.unreadCount).thenReturn(0);
      when(() => mockChannel1.state.isUpToDate).thenReturn(true);

      // Build with first channel
      await tester.pumpWidget(
        MaterialApp(
          home: StreamChannel(
            channel: mockChannel1,
            child: const Text('Channel Content'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Second channel
      final mockChannel2 = NonInitializedMockChannel();
      when(() => mockChannel2.cid).thenReturn('test:channel2');
      when(mockChannel2.watch).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );

      // Update widget with second channel
      await tester.pumpWidget(
        MaterialApp(
          home: StreamChannel(
            channel: mockChannel2,
            child: const Text('Channel Content'),
          ),
        ),
      );

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for channel initialization
      await tester.pumpAndSettle();

      // Verify watch was called on the second channel
      verify(mockChannel2.watch).called(1);

      // Verify the content is displayed
      expect(find.text('Channel Content'), findsOneWidget);
    },
  );

  testWidgets(
    'should reinitialize and query again when initialMessageId changes',
    (tester) async {
      final mockChannel = MockChannel();
      when(() => mockChannel.cid).thenReturn('test:channel1');

      when(
        () => mockChannel.query(
          messagesPagination: any(named: 'messagesPagination'),
          preferOffline: any(named: 'preferOffline'),
        ),
      ).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );

      // First initial message ID
      const initialMessageId1 = 'test-message-id-1';

      // Build with first channel
      await tester.pumpWidget(
        MaterialApp(
          home: StreamChannel(
            channel: mockChannel,
            initialMessageId: initialMessageId1,
            child: const Text('Channel Content'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Second initial message ID
      const initialMessageId2 = 'test-message-id-2';

      // Update widget with second channel
      await tester.pumpWidget(
        MaterialApp(
          home: StreamChannel(
            channel: mockChannel,
            initialMessageId: initialMessageId2,
            child: const Text('Channel Content'),
          ),
        ),
      );

      // Initially should show loading
      expect(find.byType(CircularProgressIndicator), findsOneWidget);

      // Wait for channel initialization
      await tester.pumpAndSettle();

      // Verify watch was called twice with different initial message IDs
      verify(
        () => mockChannel.query(
          messagesPagination: any(named: 'messagesPagination'),
          preferOffline: any(named: 'preferOffline'),
        ),
      ).called(2);

      // Verify the content is displayed
      expect(find.text('Channel Content'), findsOneWidget);
    },
  );

  group('getFirstUnreadMessage', () {
    final mockChannel = MockChannel();
    tearDownAll(mockChannel.dispose);

    setUp(() {
      when(() => mockChannel.cid).thenReturn('test:channel1');

      when(
        () => mockChannel.query(
          preferOffline: any(named: 'preferOffline'),
          messagesPagination: any(named: 'messagesPagination'),
        ),
      ).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );
    });

    tearDown(() => reset(mockChannel));

    testWidgets(
      'Returns null when messages list is empty',
      (tester) async {
        when(() => mockChannel.state.messages).thenReturn([]);
        when(() => mockChannel.state.unreadCount).thenReturn(0);
        when(() => mockChannel.state.isUpToDate).thenReturn(true);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        expect(streamChannel.getFirstUnreadMessage(), isNull);
      },
    );

    testWidgets(
      'Returns null when there are no unread messages',
      (tester) async {
        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 0,
          lastReadMessageId: 'message1',
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: DateTime.now(),
            user: User(id: 'testUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(0);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);
        when(() => mockChannel.state.isUpToDate).thenReturn(true);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        expect(streamChannel.getFirstUnreadMessage(mockRead), isNull);
      },
    );

    testWidgets(
      'Returns null when last read message is the last message',
      (tester) async {
        final lastMessage = Message(
          id: 'message2',
          createdAt: DateTime.now(),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 1,
          lastReadMessageId: lastMessage.id,
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: DateTime.now(),
            user: User(id: 'otherUserId'),
          ),
          lastMessage,
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(1);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        expect(streamChannel.getFirstUnreadMessage(), isNull);
      },
    );

    testWidgets(
      'Returns first unread message after last read',
      (tester) async {
        final unreadMessage = Message(
          id: 'message3',
          createdAt: DateTime.now(),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now().subtract(const Duration(hours: 1)),
          unreadMessages: 1,
          lastReadMessageId: 'message1',
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            user: User(id: 'otherUserId'),
          ),
          Message(
            id: 'message2',
            createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
            // This is from current user, should skip
            user: User(id: 'testUserId'),
          ),
          unreadMessage,
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(1);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        expect(streamChannel.getFirstUnreadMessage(), equals(unreadMessage));
      },
    );

    testWidgets(
      'Skips deleted messages',
      (tester) async {
        final regularUnreadMessage = Message(
          id: 'message4',
          createdAt: DateTime.now(),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now().subtract(const Duration(hours: 1)),
          unreadMessages: 2,
          lastReadMessageId: 'message1',
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            user: User(id: 'otherUserId'),
          ),
          Message(
            id: 'message2',
            createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
            type: MessageType.deleted, // Deleted message, should skip
            user: User(id: 'otherUserId'),
            deletedAt: DateTime.now(),
          ),
          Message(
            id: 'message3',
            createdAt: DateTime.now().subtract(const Duration(minutes: 15)),
            type: MessageType.deleted, // Deleted message, should skip
            user: User(id: 'otherUserId'),
          ),
          regularUnreadMessage,
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(2);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        expect(
          streamChannel.getFirstUnreadMessage(),
          equals(regularUnreadMessage),
        );
      },
    );

    testWidgets(
      'Returns the first message after the last read date without a last read message',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final firstUnread = Message(
          id: 'message3',
          createdAt: lastRead.add(const Duration(minutes: 2)),
          user: User(id: 'otherUserId'),
        );

        // The server's count can include messages the list doesn't hold.
        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 3,
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: lastRead.subtract(const Duration(minutes: 5)),
            user: User(id: 'otherUserId'),
          ),
          Message(
            id: 'message2',
            createdAt: lastRead.add(const Duration(minutes: 1)),
            // Sent by the current user after their last read, so not unread.
            user: User(id: 'testUserId'),
          ),
          firstUnread,
          Message(
            id: 'message4',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(3);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        // Opening at the first unread would load around the last read date.
        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), equals(firstUnread));
      },
    );

    testWidgets(
      'Waits for older unread messages when new ones arrive without a last read message',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        Message messageAt(int minutes) => Message(
          id: 'message$minutes',
          createdAt: lastRead.add(Duration(minutes: minutes)),
          user: User(id: 'otherUserId'),
        );

        // Three messages were unread when the channel opened; the oldest of
        // them isn't loaded, and a fourth message arrived since.
        final openedRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 3,
        );
        final messages = [messageAt(2), messageAt(3), messageAt(4)];

        when(() => mockChannel.state.unreadCount).thenReturn(4);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(openedRead.copyWith(unreadMessages: 4));

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(openedRead), isNull);
      },
    );

    testWidgets(
      'Skips the messages of muted users without a last read message',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final mutedUser = User(id: 'mutedUserId');
        final firstUnread = Message(
          id: 'message2',
          createdAt: lastRead.add(const Duration(minutes: 2)),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 2,
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: lastRead.add(const Duration(minutes: 1)),
            user: mutedUser,
          ),
          firstUnread,
          Message(
            id: 'message3',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        final clientState = mockChannel.client.state as MockClientState
          ..currentUser = OwnUser(
            id: 'testUserId',
            mutes: [
              Mute(
                user: User(id: 'testUserId'),
                target: mutedUser,
                createdAt: lastRead,
                updatedAt: lastRead,
              ),
            ],
          );
        addTearDown(() => clientState.currentUser = null);

        when(() => mockChannel.state.unreadCount).thenReturn(2);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), equals(firstUnread));
      },
    );

    testWidgets(
      'Skips the messages that never count as unread without a last read message',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final firstUnread = Message(
          id: 'message2',
          createdAt: lastRead.add(const Duration(minutes: 2)),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 2,
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: lastRead.add(const Duration(minutes: 1)),
            user: User(id: 'otherUserId'),
            silent: true,
          ),
          firstUnread,
          Message(
            id: 'message3',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(2);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), equals(firstUnread));
      },
    );

    testWidgets(
      'Returns null without a last read message while the loaded messages start after the last read date',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 3,
        );

        final messages = [
          Message(
            id: 'message2',
            createdAt: lastRead.add(const Duration(minutes: 2)),
            user: User(id: 'otherUserId'),
          ),
          Message(
            id: 'message3',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(3);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        // A third unread message is older than the loaded ones.
        // Opening at the first unread would load around the last read date.
        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), isNull);
      },
    );

    testWidgets(
      'Returns the first message after the last read date once every unread message is loaded',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final firstUnread = Message(
          id: 'message2',
          createdAt: lastRead.add(const Duration(minutes: 2)),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 2,
        );

        // A channel whose whole history came after the last read date.
        final messages = [
          Message(
            id: 'message1',
            createdAt: lastRead.add(const Duration(minutes: 1)),
            user: User(id: 'testUserId'),
          ),
          firstUnread,
          Message(
            id: 'message3',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(2);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), equals(firstUnread));
      },
    );

    testWidgets(
      'Returns the oldest message after the last read date once no older messages are left',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final oldestLoaded = Message(
          id: 'message2',
          createdAt: lastRead.add(const Duration(minutes: 2)),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 3,
        );

        final messages = [
          oldestLoaded,
          Message(
            id: 'message3',
            createdAt: lastRead.add(const Duration(minutes: 3)),
            user: User(id: 'otherUserId'),
          ),
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(3);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);
        // Paging up finds no older messages.
        await streamChannel.queryMessages();

        expect(streamChannel.getFirstUnreadMessage(), equals(oldestLoaded));
      },
    );

    testWidgets(
      'Treats a message sent at the last read date as read',
      (tester) async {
        final lastRead = DateTime(2026, 10, 28, 12);
        final firstUnread = Message(
          id: 'message2',
          createdAt: lastRead.add(const Duration(minutes: 1)),
          user: User(id: 'otherUserId'),
        );

        final mockRead = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 1,
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: lastRead,
            user: User(id: 'otherUserId'),
          ),
          firstUnread,
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(1);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(mockRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        expect(streamChannel.getFirstUnreadMessage(), equals(firstUnread));
      },
    );

    testWidgets(
      'Can accept custom read object parameter',
      (tester) async {
        final unreadMessage = Message(
          id: 'message2',
          createdAt: DateTime.now(),
          user: User(id: 'otherUserId'),
        );

        // Default read in channel state (no unread)
        final defaultRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 0,
          lastReadMessageId: 'message2',
        );

        // Custom read to pass to the method (has unread)
        final customRead = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now().subtract(const Duration(hours: 1)),
          unreadMessages: 1,
          lastReadMessageId: 'message1',
        );

        final messages = [
          Message(
            id: 'message1',
            createdAt: DateTime.now().subtract(const Duration(hours: 2)),
            user: User(id: 'otherUserId'),
          ),
          unreadMessage,
        ];

        when(() => mockChannel.state.unreadCount).thenReturn(0);
        when(() => mockChannel.state.messages).thenReturn(messages);
        when(() => mockChannel.state.currentUserRead).thenReturn(defaultRead);

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        // With default read - should return null
        expect(streamChannel.getFirstUnreadMessage(), isNull);

        // With custom read - should return unreadMessage
        expect(
          streamChannel.getFirstUnreadMessage(customRead),
          equals(unreadMessage),
        );
      },
    );
  });

  group('_maybeInitChannel', () {
    final mockChannel = MockChannel();
    tearDownAll(mockChannel.dispose);

    setUp(() {
      when(() => mockChannel.cid).thenReturn('test:channel1');
      when(() => mockChannel.state.messages).thenReturn(const <Message>[]);
      when(() => mockChannel.state.isUpToDate).thenReturn(true);
      when(
        () => mockChannel.query(
          preferOffline: any(named: 'preferOffline'),
          messagesPagination: any(named: 'messagesPagination'),
        ),
      ).thenAnswer(
        (_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())),
      );
    });

    tearDown(() => reset(mockChannel));

    testWidgets(
      'queries idAround=lastReadMessageId when lastReadMessageId is set',
      (tester) async {
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 100,
          lastReadMessageId: 'last-read-msg',
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel);

        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, equals('last-read-msg'));
        expect(captured.createdAtAround, isNull);
      },
    );

    testWidgets(
      'does not position at the boundary when openAtFirstUnread is false',
      (tester) async {
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 100,
          lastReadMessageId: 'last-read-msg',
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        // `isUpToDate` is true (setUp), so opting out of the unread anchor
        // leaves nothing to query at all — the loaded window stays put at
        // the latest page.
        verifyNever(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        );
      },
    );

    testWidgets(
      'queries the latest page when openAtFirstUnread is false and the '
      'channel is stale',
      (tester) async {
        when(() => mockChannel.state.isUpToDate).thenReturn(false);
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 100,
          lastReadMessageId: 'last-read-msg',
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel, openAtFirstUnread: false);

        // With `openAtFirstUnread: true` this read state would anchor the
        // query on `last-read-msg`. Opting out has to skip that and fall
        // through to the catch-all "load latest" path, which — unlike the
        // up-to-date case above — a stale channel actually reaches.
        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, isNull);
        expect(captured.createdAtAround, isNull);
      },
    );

    testWidgets(
      'openAtFirstUnread: false still honours an explicit initialMessageId',
      (tester) async {
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.now(),
          unreadMessages: 100,
          lastReadMessageId: 'last-read-msg',
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: StreamChannel(
                channel: mockChannel,
                openAtFirstUnread: false,
                initialMessageId: 'jump-to-me',
                child: const Text('Channel Content'),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();

        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, equals('jump-to-me'));
      },
    );

    testWidgets(
      'queries createdAtAround=lastRead when lastReadMessageId is null and '
      'lastRead is a real timestamp',
      (tester) async {
        final lastRead = DateTime.utc(2026, 6, 26, 12);
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 100,
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel);

        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, isNull);
        expect(captured.createdAtAround, equals(lastRead.toUtc()));
      },
    );

    testWidgets(
      'does not query around when lastReadMessageId is null and lastRead is '
      'the Go zero-time sentinel',
      (tester) async {
        final read = Read(
          user: User(id: 'testUserId'),
          // Go `time.Time{}` deserializes to `0001-01-01T00:00:00Z`.
          lastRead: DateTime.utc(1, 1, 1),
          unreadMessages: 100,
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel);

        // `isUpToDate` is true (setUp), so the catch-all "load latest" path
        // at the end of `_maybeInitChannel` does not fire either — no query
        // should happen at all.
        verifyNever(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        );
      },
    );

    testWidgets(
      'queries latest page (no around-anchor) when lastRead is the Go '
      'zero-time sentinel and channel is stale',
      (tester) async {
        when(() => mockChannel.state.isUpToDate).thenReturn(false);
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: DateTime.utc(1, 1, 1),
          unreadMessages: 100,
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);

        await _pumpStreamChannel(tester, mockChannel);

        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, isNull);
        expect(captured.createdAtAround, isNull);
      },
    );

    testWidgets(
      'queries createdAtAround=lastRead when loading at lastReadMessageId fails',
      (tester) async {
        final lastRead = DateTime.utc(2026, 6, 26, 12);
        final read = Read(
          user: User(id: 'testUserId'),
          lastRead: lastRead,
          unreadMessages: 100,
          lastReadMessageId: 'last-read-msg',
        );
        when(() => mockChannel.state.unreadCount).thenReturn(100);
        when(() => mockChannel.state.currentUserRead).thenReturn(read);
        when(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(
              named: 'messagesPagination',
              that: isA<PaginationParams>().having((it) => it.idAround, 'idAround', 'last-read-msg'),
            ),
          ),
        ).thenAnswer((_) async => const Result.failure(StreamClientException(message: 'boom')));

        await _pumpStreamChannel(tester, mockChannel);

        final captured = verify(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: captureAny(named: 'messagesPagination'),
          ),
        ).captured.cast<PaginationParams>();

        expect(captured.map((it) => (it.idAround, it.createdAtAround)), [
          ('last-read-msg', null),
          (null, lastRead),
        ]);
      },
    );
  });

  group('pruneOldest', () {
    final mockChannel = MockChannel();
    tearDownAll(mockChannel.dispose);

    // Mutable backing for state.messages so the mocked pruneOldest can
    // modify the value subsequent stubs return.
    var stateMessages = <Message>[];

    List<Message> _generateMessages(int count) => List.generate(
      count,
      (i) => Message(
        id: 'msg-$i',
        createdAt: DateTime(2024).add(Duration(seconds: i)),
        user: User(id: 'otherUserId'),
      ),
    );

    setUp(() {
      when(() => mockChannel.cid).thenReturn('test:channel');
      when(() => mockChannel.state.messages).thenAnswer((_) => stateMessages);
      when(() => mockChannel.state.isUpToDate).thenReturn(true);
      when(() => mockChannel.state.unreadCount).thenReturn(0);
      when(() => mockChannel.state.pruneOldest(any())).thenAnswer((invocation) {
        final n = invocation.positionalArguments[0] as int;
        if (n <= 0) return;
        if (stateMessages.length <= n) return;
        stateMessages = stateMessages.sublist(stateMessages.length - n);
      });
    });

    tearDown(() {
      stateMessages = <Message>[];
      reset(mockChannel);
    });

    testWidgets('delegates to channel.state.pruneOldest', (tester) async {
      stateMessages = _generateMessages(10);

      final streamChannel = await _pumpStreamChannel(tester, mockChannel);
      streamChannel.pruneOldest(4);

      verify(() => mockChannel.state.pruneOldest(4)).called(1);
      expect(stateMessages, hasLength(4));
    });

    testWidgets(
      're-enables top pagination after a prune actually drops messages',
      (tester) async {
        stateMessages = _generateMessages(10);

        // First top query returns fewer than the limit, which the
        // StreamChannel uses to mark top-pagination as ended.
        when(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).thenAnswer(
          (_) async => Result.success(
            ChannelStateResponse(
              duration: '0ms',
              channelState: ChannelState(messages: _generateMessages(2)),
            ),
          ),
        );

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        await streamChannel.queryMessages();
        await streamChannel.queryMessages();

        // Second call short-circuits because top-pagination is now ended.
        verify(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).called(1);

        // Pruning drops messages and should re-enable top pagination.
        streamChannel.pruneOldest(4);
        expect(stateMessages, hasLength(4));

        await streamChannel.queryMessages();

        verify(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).called(1);
      },
    );

    testWidgets(
      'leaves top pagination state untouched when prune is a no-op',
      (tester) async {
        stateMessages = _generateMessages(3);

        when(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).thenAnswer(
          (_) async => Result.success(
            ChannelStateResponse(
              duration: '0ms',
              channelState: ChannelState(messages: _generateMessages(2)),
            ),
          ),
        );

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        await streamChannel.queryMessages();

        // No-op prune (limit higher than current count).
        streamChannel.pruneOldest(10);
        expect(stateMessages, hasLength(3));

        await streamChannel.queryMessages();

        // Top pagination remains ended — only the initial query ran.
        verify(
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ).called(1);
      },
    );
  });

  group('reloadChannel', () {
    final mockChannel = MockChannel();
    tearDownAll(mockChannel.dispose);

    // Mutable backing so the mocked `truncate` and `query` can model the
    // real `ChannelClientState.messages` lifecycle: truncate clears it,
    // a `query` response is merged on top of whatever's there. With the
    // truncate-before-query fix the merge target is empty; without it,
    // the previously loaded window leaks past the reload (the original bug).
    var stateMessages = <Message>[];

    List<Message> _generateMessages(int count, {required String prefix}) => List.generate(
      count,
      (i) => Message(
        id: '$prefix-$i',
        createdAt: DateTime(2024).add(Duration(seconds: i)),
        user: User(id: 'otherUserId'),
      ),
    );

    setUp(() {
      when(() => mockChannel.cid).thenReturn('test:channel');
      when(() => mockChannel.state.messages).thenAnswer((_) => stateMessages);
      when(() => mockChannel.state.isUpToDate).thenReturn(true);
      when(() => mockChannel.state.unreadCount).thenReturn(0);
      when(() => mockChannel.state.clearMessages()).thenAnswer((_) {
        stateMessages = [];
      });
      when(
        () => mockChannel.query(
          preferOffline: any(named: 'preferOffline'),
          messagesPagination: any(named: 'messagesPagination'),
        ),
      ).thenAnswer((_) async {
        // Model `Channel.query` merging the new page onto the existing
        // window — dedupe by id is unnecessary here because the test
        // primes disjoint old/new sets.
        final newMessages = _generateMessages(30, prefix: 'new');
        stateMessages = [...stateMessages, ...newMessages];
        return Result.success(
          ChannelStateResponse(
            duration: '0ms',
            channelState: ChannelState(messages: newMessages),
          ),
        );
      });
    });

    tearDown(() {
      stateMessages = <Message>[];
      reset(mockChannel);
    });

    testWidgets(
      'clears the existing window before querying the latest messages',
      (tester) async {
        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        await streamChannel.reloadChannel();

        verifyInOrder([
          () => mockChannel.state.clearMessages(),
          () => mockChannel.query(
            preferOffline: any(named: 'preferOffline'),
            messagesPagination: any(named: 'messagesPagination'),
          ),
        ]);
      },
    );

    testWidgets(
      'queries with no around-anchor (loads the latest page)',
      (tester) async {
        final streamChannel = await _pumpStreamChannel(tester, mockChannel);

        await streamChannel.reloadChannel();

        final captured =
            verify(
                  () => mockChannel.query(
                    preferOffline: any(named: 'preferOffline'),
                    messagesPagination: captureAny(named: 'messagesPagination'),
                  ),
                ).captured.single
                as PaginationParams;

        expect(captured.idAround, isNull);
        expect(captured.createdAtAround, isNull);
      },
    );

    testWidgets(
      'state contains only the latest page after reloading (drops the '
      'previously loaded window)',
      (tester) async {
        // Seed the around-Y window that a prior `loadChannelAtMessage`
        // would have produced.
        stateMessages = _generateMessages(30, prefix: 'old');

        final streamChannel = await _pumpStreamChannel(tester, mockChannel);
        await streamChannel.reloadChannel();

        // Without the truncate the merge would land us on 60 messages
        // (old 30 + new 30). The fix yields just the latest page.
        expect(stateMessages, hasLength(30));
        expect(
          stateMessages.map((m) => m.id),
          everyElement(startsWith('new-')),
        );
      },
    );
  });

  group('with nothing loaded in the channel state', () {
    testWidgets('StreamChannel.getMessage fetches the message when it is not loaded', (tester) async {
      final mockChannel = _channelWithNothingLoaded();
      final message = Message(id: 'message-id');
      when(() => mockChannel.getManyMessages(['message-id'])).thenAnswer(
        (_) async => Result.success(GetManyMessagesResponse(duration: '0ms', messages: [message])),
      );
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final result = await streamChannel.getMessage('message-id');

      expect(result.getOrNull(), message);
    });

    testWidgets('StreamChannel.getMessage returns a failure when the message does not exist', (tester) async {
      final mockChannel = _channelWithNothingLoaded();
      when(() => mockChannel.getManyMessages(['message-id'])).thenAnswer(
        (_) async => const Result.success(GetManyMessagesResponse(duration: '0ms', messages: [])),
      );
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final result = await streamChannel.getMessage('message-id');

      expect(result.exceptionOrNull(), isA<StreamClientException>());
    });

    testWidgets('StreamChannel.getMessage returns the failure of the fetch', (tester) async {
      final mockChannel = _channelWithNothingLoaded();
      const error = StreamClientException(message: 'boom');
      when(() => mockChannel.getManyMessages(['message-id'])).thenAnswer((_) async => const Result.failure(error));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final result = await streamChannel.getMessage('message-id');

      expect(result.exceptionOrNull(), error);
    });

    testWidgets('StreamChannel.getReplies returns the failure of the fetch', (tester) async {
      final mockChannel = _channelWithNothingLoaded();
      const error = StreamClientException(message: 'boom');
      when(
        () => mockChannel.getReplies('parent-id', limit: 30),
      ).thenAnswer((_) async => const Result.failure(error));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final result = await streamChannel.getReplies('parent-id');

      expect(result.exceptionOrNull(), error);
    });
  });

  group('with one message loaded', () {
    final message = Message(id: 'message-id');
    const error = StreamClientException(message: 'boom');

    testWidgets('StreamChannel.queryMessages reports a failed page of older messages', (tester) async {
      final mockChannel = _channelWithMessages([message]);
      _stubQueryPage(mockChannel, lessThan: 'message-id', result: const Result.failure(error));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final errors = <Object>[];
      final subscription = streamChannel.queryTopMessages.listen(null, onError: errors.add);
      await streamChannel.queryMessages();
      await tester.pump();
      unawaited(subscription.cancel());

      expect(errors, [error]);
    });

    testWidgets('StreamChannel.queryMessages reports a failed page of newer messages', (tester) async {
      final mockChannel = _channelWithMessages([message]);
      _stubQueryPage(mockChannel, greaterThan: 'message-id', result: const Result.failure(error));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final errors = <Object>[];
      final subscription = streamChannel.queryBottomMessages.listen(null, onError: errors.add);
      await streamChannel.queryMessages(direction: QueryDirection.bottom);
      await tester.pump();
      unawaited(subscription.cancel());

      expect(errors, [error]);
    });
  });

  group('with one reply loaded in a thread', () {
    final reply = Message(id: 'reply-id', parentId: 'parent-id');
    const error = StreamClientException(message: 'boom');

    testWidgets('StreamChannel.queryReplies reports a failed page of older replies', (tester) async {
      final mockChannel = _channelWithThreads({
        'parent-id': [reply],
      });
      when(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      ).thenAnswer((_) async => const Result.failure(error));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      final errors = <Object>[];
      final subscription = streamChannel.queryTopMessages.listen(null, onError: errors.add);
      await streamChannel.queryReplies('parent-id');
      await tester.pump();
      unawaited(subscription.cancel());

      expect(errors, [error]);
    });

    testWidgets('StreamChannel.queryReplies stops paging older replies after a short page', (tester) async {
      final mockChannel = _channelWithThreads({
        'parent-id': [reply],
      });
      when(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      ).thenAnswer((_) async => Result.success(GetRepliesResponse(duration: '0ms', messages: [reply])));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      await streamChannel.queryReplies('parent-id');
      await streamChannel.queryReplies('parent-id');

      verify(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      ).called(1);
    });

    testWidgets('StreamChannel.getReplies ends the paging of older replies after a short page', (tester) async {
      final mockChannel = _channelWithThreads({
        'parent-id': [reply],
      });
      when(
        () => mockChannel.getReplies('parent-id', limit: 30, preferOffline: false),
      ).thenAnswer((_) async => Result.success(GetRepliesResponse(duration: '0ms', messages: [reply])));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      await streamChannel.getReplies('parent-id');
      await streamChannel.queryReplies('parent-id');

      verifyNever(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      );
    });

    testWidgets('StreamChannel.getReplies leaves the paging as it was after a failure', (tester) async {
      final mockChannel = _channelWithThreads({
        'parent-id': [reply],
      });
      when(
        () => mockChannel.getReplies('parent-id', limit: 30, preferOffline: false),
      ).thenAnswer((_) async => const Result.failure(error));
      when(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      ).thenAnswer((_) async => const Result.success(GetRepliesResponse(duration: '0ms', messages: [])));
      final streamChannel = await _pumpStreamChannel(tester, mockChannel);

      await streamChannel.getReplies('parent-id');
      await streamChannel.queryReplies('parent-id');

      verify(
        () => mockChannel.getReplies('parent-id', limit: 30, idLt: 'reply-id', preferOffline: false),
      ).called(1);
    });
  });
}

// A channel whose state holds no messages, threads or pinned messages, so every
// lookup has to fetch.
MockChannel _channelWithNothingLoaded() => _channelWithThreads({});

// A channel whose state holds only [messages].
MockChannel _channelWithMessages(List<Message> messages) {
  final channel = _channelWithThreads({});
  when(() => channel.state.messages).thenReturn(messages);
  return channel;
}

// Answers the query for the page of messages before [lessThan] or after
// [greaterThan] with [result].
void _stubQueryPage(
  MockChannel channel, {
  String? lessThan,
  String? greaterThan,
  required Result<ChannelStateResponse> result,
}) {
  when(
    () => channel.query(
      preferOffline: any(named: 'preferOffline'),
      messagesPagination: any(
        named: 'messagesPagination',
        that: isA<PaginationParams>()
            .having((it) => it.lessThan, 'lessThan', lessThan)
            .having((it) => it.greaterThan, 'greaterThan', greaterThan),
      ),
    ),
  ).thenAnswer((_) async => result);
}

// A channel whose state holds only the thread replies in [threads].
MockChannel _channelWithThreads(Map<String, List<Message>> threads) {
  final channel = MockChannel();
  addTearDown(channel.dispose);
  when(() => channel.cid).thenReturn('test:channel1');
  when(
    () => channel.query(
      preferOffline: any(named: 'preferOffline'),
      messagesPagination: any(named: 'messagesPagination'),
    ),
  ).thenAnswer((_) async => const Result.success(ChannelStateResponse(duration: '0ms', channelState: ChannelState())));
  when(() => channel.state.messages).thenReturn([]);
  when(() => channel.state.threads).thenReturn(threads);
  when(() => channel.state.pinnedMessages).thenReturn([]);
  when(() => channel.state.unreadCount).thenReturn(0);
  when(() => channel.state.isUpToDate).thenReturn(true);
  return channel;
}
