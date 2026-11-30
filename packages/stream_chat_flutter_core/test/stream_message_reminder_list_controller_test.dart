// ignore_for_file: avoid_redundant_argument_values, cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart' hide Success;
import 'package:stream_chat_flutter_core/src/paged_value_notifier.dart';
import 'package:stream_chat_flutter_core/src/stream_message_reminder_list_controller.dart';
import 'package:stream_chat_flutter_core/src/stream_message_reminder_list_event_handler.dart';

import 'mocks.dart';

MessageReminder generateMessageReminder({
  String? channelCid,
  String? messageId,
  String? userId,
  DateTime? remindAt,
  DateTime? createdAt,
  String? text,
}) {
  return MessageReminder(
    channelCid: channelCid ?? 'messaging:123',
    messageId: messageId ?? 'message_123',
    userId: userId ?? 'user_123',
    remindAt: remindAt ?? DateTime.now().add(const Duration(hours: 1)),
    createdAt: createdAt ?? DateTime.now(),
    message: Message(
      id: messageId ?? 'message_123',
      text: text ?? 'Test reminder message',
      user: User(id: userId ?? 'user_123'),
      createdAt: createdAt ?? DateTime.now(),
    ),
  );
}

List<MessageReminder> generateMessageReminders({
  int count = 2,
  List<String>? texts,
  List<String>? channelCids,
  List<String>? messageIds,
  List<String>? userIds,
  int? startId,
}) {
  final now = DateTime.now();
  final baseId = startId ?? 123;

  return List.generate(count, (index) {
    final channelCid = channelCids != null && index < channelCids.length
        ? channelCids[index]
        : 'messaging:${baseId + index}';
    final messageId = messageIds != null && index < messageIds.length ? messageIds[index] : 'message_${baseId + index}';
    final userId = userIds != null && index < userIds.length ? userIds[index] : 'user_${baseId + index}';
    final text = texts != null && index < texts.length ? texts[index] : 'Reminder ${index + 1}';

    return generateMessageReminder(
      channelCid: channelCid,
      messageId: messageId,
      userId: userId,
      text: text,
      remindAt: now.add(Duration(hours: index + 1)),
      createdAt: now.subtract(Duration(minutes: index)),
    );
  });
}

void main() {
  final client = MockClient();

  setUp(() {
    when(client.on).thenAnswer((_) => const Stream.empty());
  });

  tearDown(() {
    reset(client);
  });

  group('Initialization', () {
    test('should start in loading state when created with client', () {
      final controller = StreamMessageReminderListController(client: client);
      expect(controller.value, isA<Loading>());
    });

    test('should preserve provided value when created with fromValue', () {
      final reminders = generateMessageReminders();
      final value = PagedValue<String, MessageReminder>(items: reminders);
      final controller = StreamMessageReminderListController.fromValue(
        value,
        client: client,
      );

      expect(controller.value, same(value));
      expect(controller.value.asSuccess.items, equals(reminders));
    });
  });

  group('Initial loading', () {
    test('StreamMessageReminderListController.doInitialLoad loads the first page and the cursor of the next', () async {
      final reminders = generateMessageReminders();
      final response = Result.success(
        QueryRemindersResponse(duration: '0.01ms', reminders: reminders, next: 'next-cursor'),
      );

      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => response);

      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      verify(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: 30,
        ),
      ).called(1);

      expect(controller.value, isA<Success<String, MessageReminder>>());
      expect(controller.value.asSuccess.items, equals(reminders));
      expect(controller.value.asSuccess.nextPageKey, 'next-cursor');
    });

    test('an empty sort queries without a sort term', () async {
      final sorts = <Object?>[];

      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((invocation) async {
        sorts.add(invocation.namedArguments[const Symbol('sort')]);
        return Result.success(QueryRemindersResponse(duration: '0.01ms', reminders: generateMessageReminders()));
      });

      final controller = StreamMessageReminderListController(
        client: client,
        sort: MessageReminderSort.empty,
      );

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(sorts.single, isEmpty);
    });

    test('StreamMessageReminderListController.doInitialLoad reports a failed query as an error', () async {
      const chatError = StreamNetworkException(message: 'Network error');
      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => const Result.failure(chatError));

      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(controller.value, isA<Error>());
      expect((controller.value as Error).error, equals(chatError));
    });

    test(
      'StreamMessageReminderListController.doInitialLoad wraps a failure that is not a chat exception',
      () async {
        final cause = StateError('boom');
        when(
          () => client.queryReminders(
            filter: any(named: 'filter'),
            sort: any(named: 'sort'),
            limit: any(named: 'limit'),
            next: any(named: 'next'),
          ),
        ).thenAnswer((_) async => Result.failure(cause));

        final controller = StreamMessageReminderListController(client: client);

        await controller.doInitialLoad();
        await pumpEventQueue();

        final error = controller.value.mapOrNull(null, error: (it) => it.error);
        expect(error, isA<StreamClientException>().having((it) => it.cause, 'cause', cause));
      },
    );
  });

  group('Pagination', () {
    test('StreamMessageReminderListController.loadMore appends the last page and stops paging', () async {
      const nextKey = 'next_page_token';
      final existingReminders = generateMessageReminders();
      // Due after the existing ones, which come first in the default sort.
      final additionalReminders = [
        generateMessageReminder(
          channelCid: 'messaging:789',
          messageId: 'message_789',
          userId: 'user_789',
          text: 'Reminder 3',
          remindAt: DateTime.now().add(const Duration(hours: 3)),
        ),
      ];

      final response = Result.success(QueryRemindersResponse(duration: '0.01ms', reminders: additionalReminders));

      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => response);

      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(
          items: existingReminders,
          nextPageKey: nextKey,
        ),
        client: client,
      );

      await controller.loadMore(nextKey);
      await pumpEventQueue();

      verify(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: 10,
          next: nextKey,
        ),
      ).called(1);

      final mergedReminders = [...existingReminders, ...additionalReminders];

      expect(controller.value.asSuccess.items, equals(mergedReminders));

      expect(controller.value.asSuccess.nextPageKey, isNull);
    });

    test('StreamMessageReminderListController.loadMore keeps the cursor of the following page', () async {
      const nextKey = 'next_page_token';
      const page = Result.success(
        QueryRemindersResponse(duration: '0.01ms', reminders: [], next: 'later-cursor'),
      );
      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer((_) async => page);

      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(items: generateMessageReminders(), nextPageKey: nextKey),
        client: client,
      );

      await controller.loadMore(nextKey);
      await pumpEventQueue();

      expect(controller.value.asSuccess.nextPageKey, 'later-cursor');
    });

    test(
      'StreamMessageReminderListController.loadMore keeps the loaded reminders and reports a failed query',
      () async {
        const nextKey = 'next_page_token';
        final existingReminders = generateMessageReminders();
        const chatError = StreamNetworkException(message: 'Network error');

        when(
          () => client.queryReminders(
            filter: any(named: 'filter'),
            sort: any(named: 'sort'),
            limit: any(named: 'limit'),
            next: any(named: 'next'),
          ),
        ).thenAnswer((_) async => const Result.failure(chatError));

        final controller = StreamMessageReminderListController.fromValue(
          PagedValue<String, MessageReminder>(
            items: existingReminders,
            nextPageKey: nextKey,
          ),
          client: client,
        );

        await controller.loadMore(nextKey);
        await pumpEventQueue();

        expect(controller.value.isSuccess, isTrue);
        expect(controller.value.asSuccess.items, equals(existingReminders));
        expect(controller.value.asSuccess.error, equals(chatError));
      },
    );
  });

  group('Message Reminder CRUD operations', () {
    test('updateReminder replaces existing reminder with same predicate', () {
      final reminders = generateMessageReminders(
        texts: ['Reminder 1', 'Reminder 2'],
      );
      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(items: reminders),
        client: client,
      );

      final newRemindAt = DateTime.now().add(const Duration(hours: 2));
      final updatedReminder = reminders[0].copyWith(
        remindAt: newRemindAt,
      );

      final result = controller.updateReminder(updatedReminder);

      expect(result, isTrue);
      expect(
        controller.value.asSuccess.items.any((r) => r.remindAt == newRemindAt),
        isTrue,
      );
      expect(controller.value.asSuccess.items.length, equals(reminders.length));
    });

    test('updateReminder adds reminder when no matching reminder exists', () {
      final reminders = generateMessageReminders();
      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(items: reminders),
        client: client,
      );

      final newReminder = generateMessageReminder(
        channelCid: 'messaging:789',
        messageId: 'message_789',
        userId: 'user_789',
        text: 'New Reminder',
      );

      final result = controller.updateReminder(newReminder);

      expect(result, isTrue);
      expect(
        controller.value.asSuccess.items.length,
        equals(reminders.length + 1),
      );
      expect(
        controller.value.asSuccess.items.any(
          (r) => r.message?.text == newReminder.message?.text,
        ),
        isTrue,
      );
    });

    test('deleteReminder removes reminder and returns true when reminder exists', () {
      final reminders = generateMessageReminders();
      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(items: reminders),
        client: client,
      );

      final result = controller.deleteReminder(reminders[0]);

      expect(result, isTrue);
      expect(
        controller.value.asSuccess.items.length,
        equals(reminders.length - 1),
      );
      expect(
        controller.value.asSuccess.items.any(
          (r) => r.messageId == reminders[0].messageId && r.userId == reminders[0].userId,
        ),
        isFalse,
      );
    });

    test('deleteReminder returns false when reminder does not exist', () {
      final reminders = generateMessageReminders();
      final controller = StreamMessageReminderListController.fromValue(
        PagedValue<String, MessageReminder>(items: reminders),
        client: client,
      );

      final nonExistentReminder = generateMessageReminder(
        channelCid: 'messaging:999',
        messageId: 'message_999',
        userId: 'user_999',
        text: 'Non-existent Reminder',
      );

      final result = controller.deleteReminder(nonExistentReminder);

      expect(result, isFalse);
      expect(controller.value.asSuccess.items.length, equals(reminders.length));
    });
  });

  group('Event handling', () {
    late StreamController<ChatEvent> eventController;
    final initialReminders = generateMessageReminders();

    setUp(() {
      eventController = StreamController<ChatEvent>.broadcast();
      when(client.on).thenAnswer((_) => eventController.stream);

      when(
        () => client.queryReminders(
          filter: any(named: 'filter'),
          sort: any(named: 'sort'),
          limit: any(named: 'limit'),
          next: any(named: 'next'),
        ),
      ).thenAnswer(
        (_) async => Result.success(QueryRemindersResponse(duration: '0.01ms', reminders: initialReminders)),
      );
    });

    tearDown(() {
      eventController.close();
    });

    test('reminder_created event triggers reminder addition', () async {
      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(controller.value.isSuccess, isTrue);
      expect(controller.value.asSuccess.items, equals(initialReminders));

      final newReminder = generateMessageReminder(
        channelCid: 'messaging:new',
        messageId: 'message_new',
        userId: 'user_new',
        text: 'Created via event',
      );

      final event = ReminderCreatedEvent(
        cid: newReminder.channelCid,
        messageId: newReminder.messageId,
        userId: newReminder.userId,
        reminder: newReminder,
      );

      eventController.add(event);
      await pumpEventQueue();

      final hasNewReminder = controller.value.asSuccess.items.any(
        (reminder) => reminder.message?.text == 'Created via event',
      );

      expect(hasNewReminder, isTrue);
      expect(
        controller.value.asSuccess.items.length,
        equals(initialReminders.length + 1),
      );
    });

    test('reminder_updated event triggers reminder update', () async {
      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(controller.value.isSuccess, isTrue);
      expect(controller.value.asSuccess.items, equals(initialReminders));

      final updatedReminder = initialReminders[0].copyWith(
        remindAt: DateTime.now().add(const Duration(hours: 5)),
      );

      final event = ReminderUpdatedEvent(
        cid: updatedReminder.channelCid,
        messageId: updatedReminder.messageId,
        userId: updatedReminder.userId,
        reminder: updatedReminder,
      );

      eventController.add(event);
      await pumpEventQueue();

      final hasUpdatedReminder = controller.value.asSuccess.items.any(
        (reminder) => reminder.remindAt == updatedReminder.remindAt,
      );

      expect(hasUpdatedReminder, isTrue);
      expect(
        controller.value.asSuccess.items.length,
        equals(initialReminders.length),
      );
    });

    test('a due reminder reaches onMessageReminderUpdated as the event it arrived as', () async {
      final handler = _RecordingReminderHandler();
      final controller = StreamMessageReminderListController(client: client, eventHandler: handler);

      await controller.doInitialLoad();
      await pumpEventQueue();

      final reminder = initialReminders[0];
      final event = NotificationReminderDueEvent(
        cid: reminder.channelCid,
        messageId: reminder.messageId,
        userId: reminder.userId,
        reminder: reminder,
        isLocal: false,
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(handler.updated, [same(event)]);
    });

    test('reminder_deleted event triggers reminder removal', () async {
      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(controller.value.isSuccess, isTrue);
      expect(controller.value.asSuccess.items, equals(initialReminders));

      final initialItemCount = controller.value.asSuccess.items.length;

      final event = ReminderDeletedEvent(
        cid: initialReminders[0].channelCid,
        messageId: initialReminders[0].messageId,
        userId: initialReminders[0].userId,
        reminder: initialReminders[0],
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(
        controller.value.asSuccess.items.length,
        equals(initialItemCount - 1),
      );

      expect(
        controller.value.asSuccess.items.any(
          (r) => r.messageId == initialReminders[0].messageId && r.userId == initialReminders[0].userId,
        ),
        isFalse,
      );
    });

    test('custom event listener can prevent default handling', () async {
      final controller = StreamMessageReminderListController(client: client);

      await controller.doInitialLoad();
      await pumpEventQueue();

      expect(controller.value.isSuccess, isTrue);
      expect(controller.value.asSuccess.items, equals(initialReminders));

      final initialItems = List.of(controller.value.asSuccess.items);

      var listenerCalled = false;
      controller.eventListener = (event) {
        listenerCalled = true;
        return true;
      };

      final updatedReminder = initialReminders[0].copyWith(
        remindAt: DateTime.now().add(const Duration(hours: 10)),
      );

      final event = ReminderUpdatedEvent(
        cid: updatedReminder.channelCid,
        messageId: updatedReminder.messageId,
        userId: updatedReminder.userId,
        reminder: updatedReminder,
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(listenerCalled, isTrue);
      expect(controller.value.asSuccess.items, equals(initialItems));
      expect(
        controller.value.asSuccess.items.any(
          (r) => r.remindAt == updatedReminder.remindAt,
        ),
        isFalse,
      );
    });

    test('ignores events when value is not in success state', () async {
      final controller = StreamMessageReminderListController(client: client);

      // Controller starts in loading state
      expect(controller.value.isNotSuccess, isTrue);

      var eventHandled = false;
      controller.eventListener = (event) {
        eventHandled = true;
        return false;
      };

      final reminder = generateMessageReminder();
      final event = ReminderCreatedEvent(
        cid: reminder.channelCid,
        messageId: reminder.messageId,
        userId: reminder.userId,
        reminder: reminder,
      );

      eventController.add(event);
      await pumpEventQueue();

      expect(eventHandled, isFalse);
    });
  });
}

// Records each event the reminder list's default handling treats as an
// update.
class _RecordingReminderHandler extends StreamMessageReminderListEventHandler {
  final updated = <HasReminder>[];

  @override
  void onMessageReminderUpdated(HasReminder event, StreamMessageReminderListController controller) {
    updated.add(event);
    super.onMessageReminderUpdated(event, controller);
  }
}
