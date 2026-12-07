import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import 'scheduled_messages_harness.dart';

void main() {
  final harness = useScheduledMessageClient();

  test('loadScheduledMessages loads every page and replaces them all with the result', () async {
    await harness.hold([fakeScheduledMessage('gone')]);
    final later = fakeScheduledMessage('later', scheduledAt: DateTime.utc(2026, 11, 3));
    final sooner = fakeScheduledMessage('sooner', scheduledAt: DateTime.utc(2026, 11, 1));
    harness
      ..stubPage(null, () async => fakePage([later], next: 'page-2'))
      ..stubPage('page-2', () async => fakePage([sooner]));

    final loaded = (await harness.client.loadScheduledMessages()).getOrThrow();

    expect(idsOf(loaded.scheduledMessages), ['sooner', 'later']);
    expect(loaded.hasLoadedAll, isTrue);
    expect(idsOf(harness.client.state.scheduledMessages), ['sooner', 'later']);
  });

  test('loadScheduledMessages after one that failed starts again from the first page', () async {
    await harness.hold([fakeScheduledMessage('gone')]);
    harness
      ..stubPage(null, () async => fakePage([fakeScheduledMessage('first')], next: 'page-2'))
      ..stubPage('page-2', () async => const Result.failure(offline));
    await expectLater(harness.client.loadScheduledMessages(), completesWithFailure(offline));
    harness.stubPage('page-2', () async => fakePage([]));

    await harness.client.loadScheduledMessages();

    expect(idsOf(harness.client.state.scheduledMessages), ['first']);
    expect(harness.client.state.scheduledMessageListState.hasLoadedAll, isTrue);
  });

  test('loadScheduledMessages asked for while it runs shares it', () async {
    final page = Completer<Result<api.QueryScheduledMessagesResponse>>();
    harness.stubPage(null, () => page.future);

    final first = harness.client.loadScheduledMessages();
    final second = harness.client.loadScheduledMessages();
    page.complete(fakePage([fakeScheduledMessage('a')]));

    expect((await second).getOrThrow(), same((await first).getOrThrow()));
    verify(
      () => harness.defaultApi.queryScheduledMessages(
        queryScheduledMessagesRequest: any(named: 'queryScheduledMessagesRequest'),
      ),
    ).called(1);
  });
}
