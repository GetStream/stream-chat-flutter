import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

const _pollId = 'poll-a';
const _pizza = PollOption(id: 'option-pizza', text: 'Pizza');

void main() {
  setUpAll(() {
    registerFallbackValue(const PaginationParams());
  });

  testWidgets('does not list a vote cast for an option', (tester) async {
    final ben = User(id: 'ben', name: 'Ben');
    final emit = await _pumpCommentsSheet(tester);

    emit(
      PollVoteCastedEvent(
        poll: _lunchPoll(),
        pollVote: PollVote(id: 'vote-ben', pollId: _pollId, optionId: _pizza.id, user: ben),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Ben'), findsNothing);
  });

  testWidgets('lists an answer cast for the poll', (tester) async {
    final ben = User(id: 'ben', name: 'Ben');
    final emit = await _pumpCommentsSheet(tester);

    emit(
      PollAnswerCastedEvent(
        poll: _lunchPoll(),
        pollVote: PollVote(id: 'answer-ben', pollId: _pollId, answerText: 'Pasta!', user: ben),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Pasta!'), findsOneWidget);
  });
}

Poll _lunchPoll() => Poll(id: _pollId, name: 'Lunch: pizza or sushi?', options: const [_pizza]);

// Pumps the comments sheet with no comments loaded, and returns a function that emits a channel event to the sheet.
Future<void Function(ChatEvent event)> _pumpCommentsSheet(WidgetTester tester) async {
  final events = StreamController<ChatEvent>.broadcast();
  addTearDown(events.close);

  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(eventStream: events.stream);
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'salvatore'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'salvatore')));
  when(() => channel.client).thenReturn(client);
  when(() => channel.state).thenReturn(channelState);
  when(
    () => channel.queryPollVotes(
      _pollId,
      filter: any(named: 'filter'),
      sort: any(named: 'sort'),
      limit: any(named: 'limit'),
      next: any(named: 'next'),
      prev: any(named: 'prev'),
    ),
  ).thenAnswer((_) async => const Result.success(QueryPollVotesResponse(duration: '1ms', votes: [])));

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        child: StreamChannel.value(
          channel: channel,
          child: Scaffold(
            body: StreamPollCommentsSheet(
              poll: _lunchPoll(),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();

  return events.add;
}
