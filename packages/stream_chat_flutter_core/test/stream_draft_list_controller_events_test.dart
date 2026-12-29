// ignore_for_file: avoid_redundant_argument_values

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart' hide Success;
import 'package:stream_chat_flutter_core/src/paged_value_notifier.dart';
import 'package:stream_chat_flutter_core/src/stream_draft_list_controller.dart';

import 'draft_fixtures.dart';
import 'mocks.dart';

void main() {
  final client = MockClient();

  setUp(() {
    when(client.on).thenAnswer((_) => const Stream.empty());
  });

  tearDown(() {
    reset(client);
  });

  group('Event handling', () {
    late StreamController<Event> eventController;

    setUp(() {
      eventController = StreamController<Event>.broadcast();
      when(client.on).thenAnswer((_) => eventController.stream);
    });

    tearDown(() {
      eventController.close();
    });

    test('draft_updated event triggers draft update', () async {
      final drafts = generateDrafts();
      final queryResponse = Result.success(QueryDraftsResponse(duration: '0.01ms', drafts: drafts, next: ''));

      when(
        () => client.queryDrafts(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => queryResponse);

      final controller = StreamDraftListController.fromValue(
        PagedValue<String, Draft>(items: drafts),
        client: client,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      final updatedDraft = drafts[0].copyWith(
        message: DraftMessage(text: 'Updated via event'),
      );

      final event = Event(
        type: EventType.draftUpdated,
        draft: updatedDraft,
      );

      eventController.add(event);
      await pumpEventQueue();

      final hasUpdatedDraft = controller.value.asSuccess.items.any(
        (draft) => draft.message.text == 'Updated via event',
      );

      expect(hasUpdatedDraft, isTrue);
    });

    test('draft_deleted event triggers draft removal', () async {
      final drafts = generateDrafts();
      final queryResponse = Result.success(QueryDraftsResponse(duration: '0.01ms', drafts: drafts, next: ''));

      when(
        () => client.queryDrafts(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => queryResponse);

      final controller = StreamDraftListController.fromValue(
        PagedValue<String, Draft>(items: drafts),
        client: client,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      final initialItemCount = controller.value.asSuccess.items.length;

      final event = Event(
        type: EventType.draftDeleted,
        draft: drafts[0],
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(
        controller.value.asSuccess.items.length,
        equals(initialItemCount - 1),
      );

      expect(
        controller.value.asSuccess.items.any(
          (d) => d.channelCid == drafts[0].channelCid,
        ),
        isFalse,
      );
    });

    test('connection_recovered event triggers refresh', () async {
      final drafts = generateDrafts();
      var queryCallCount = 0;

      when(
        () => client.queryDrafts(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async {
        queryCallCount++;
        return Result.success(QueryDraftsResponse(duration: '0.01ms', drafts: drafts, next: ''));
      });

      final controller = StreamDraftListController.fromValue(
        PagedValue<String, Draft>(items: drafts),
        client: client,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      // Reset the counter after initial load
      queryCallCount = 0;

      // When connection recovered is triggered, verify another query is made
      final event = Event(type: EventType.connectionRecovered);
      eventController.add(event);

      // Give it enough time for the async operations to complete
      await pumpEventQueue(times: 10);

      // The controller should re-query during refresh
      expect(queryCallCount, equals(1));
    });

    test('custom event listener can prevent default handling', () async {
      final drafts = generateDrafts();
      final queryResponse = Result.success(QueryDraftsResponse(duration: '0.01ms', drafts: drafts, next: ''));

      when(
        () => client.queryDrafts(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => queryResponse);

      final controller = StreamDraftListController.fromValue(
        PagedValue<String, Draft>(items: drafts),
        client: client,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      final initialItems = List.of(controller.value.asSuccess.items);

      var listenerCalled = false;
      controller.eventListener = (event) {
        listenerCalled = true;
        return true;
      };

      final updatedDraft = drafts[0].copyWith(
        message: DraftMessage(
          text: 'Should not update',
        ),
      );

      final event = Event(
        type: EventType.draftUpdated,
        draft: updatedDraft,
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(listenerCalled, isTrue);
      expect(controller.value.asSuccess.items, equals(initialItems));
      expect(
        controller.value.asSuccess.items.any(
          (d) => d.message.text == 'Should not update',
        ),
        isFalse,
      );
    });
  });

  group('Subscription lifecycle', () {
    test('pause and resume correctly affect event subscription', () async {
      final drafts = generateDrafts();
      final eventController = StreamController<Event>.broadcast();
      when(client.on).thenAnswer((_) => eventController.stream);

      final response = Result.success(QueryDraftsResponse(duration: '0.01ms', drafts: drafts, next: ''));

      when(
        () => client.queryDrafts(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => response);

      final controller = StreamDraftListController.fromValue(
        PagedValue<String, Draft>(items: drafts),
        client: client,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      controller
        ..pauseEventsSubscription()
        ..resumeEventsSubscription();

      eventController.close();
    });
  });
}
