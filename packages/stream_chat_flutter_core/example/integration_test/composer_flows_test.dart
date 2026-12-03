// End-to-end checks of the composer prototype against the demo app, run on a
// device: `flutter test integration_test -d <device>`.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';
import 'package:stream_chat_flutter_core_example/composer/custom_composer.dart';
import 'package:stream_chat_flutter_core_example/composer/demo_support.dart';
import 'package:stream_chat_flutter_core_example/composer/pages.dart';

// Defaults to the sample app's Stream app and its demo user `sahil`; another
// app or user can be passed with --dart-define.
const _apiKey = String.fromEnvironment('STREAM_API_KEY', defaultValue: 'kv7mcsxr24p8');
const _userId = String.fromEnvironment('STREAM_USER_ID', defaultValue: 'sahil');
const _token = String.fromEnvironment(
  'STREAM_USER_TOKEN',
  defaultValue:
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoic2FoaWwifQ.WnIUoB5gR2kcAsFhiDvkiD6zdHXZ-VSU2aQWWkhsvfo',
);

// Pass --dart-define=SLOW=true to pause after each step, so a person can follow
// the run on the device.
const _slow = bool.fromEnvironment('SLOW');

late StreamChatClient client;
late List<User> others;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    client = StreamChatClient(_apiKey);
    await client.connectUser(User(id: _userId), _token);
    final response = await client.queryUsers(pagination: const PaginationParams(limit: 10));
    others = response.users.where((user) => user.id != _userId).take(3).toList();
  });

  setUp(() => hooksEnabled.value = false);

  testWidgets('send: text goes out and the composer empties', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, 'hello from the prototype');
    await _tapSend(tester);

    await _waitFor(tester, () => _lastText(channel) == 'hello from the prototype');
    expect(_composerText(tester), isEmpty);
  });

  testWidgets('send from the app bar uses the same message', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, 'sent from the app bar');
    await tester.tap(find.byKey(const Key('appbar-send')));

    await _waitFor(tester, () => _lastText(channel) == 'sent from the app bar');
  });

  testWidgets('reply: the sent message quotes the original', (tester) async {
    final channel = await _freshChannel();
    final original = (await channel.sendMessage(Message(text: 'quote me'))).message;
    await _openChannel(tester, channel);

    await _longPress(tester, 'quote me');
    await tester.tap(find.byKey(const Key('action-reply')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Replying to'), findsOneWidget);
    await _type(tester, 'a reply');
    await _tapSend(tester);

    await _waitFor(tester, () => _last(channel)?.quotedMessageId == original.id);
  });

  testWidgets('edit: the original message is updated', (tester) async {
    final channel = await _freshChannel();
    await channel.sendMessage(Message(text: 'before edit'));
    await _openChannel(tester, channel);

    await _longPress(tester, 'before edit');
    await tester.tap(find.byKey(const Key('action-edit')));
    await tester.pumpAndSettle();
    expect(_composerText(tester), 'before edit');
    await _type(tester, 'after edit');
    await _tapSend(tester);

    await _waitFor(tester, () => channel.state!.messages.any((it) => it.text == 'after edit'));
    expect(channel.state!.messages.where((it) => it.text == 'before edit'), isEmpty);
  });

  testWidgets('edit: canceling puts back the draft', (tester) async {
    final channel = await _freshChannel();
    await channel.sendMessage(Message(text: 'editable'));
    await _openChannel(tester, channel);

    await _type(tester, 'my draft');
    await _longPress(tester, 'editable');
    await tester.tap(find.byKey(const Key('action-edit')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('cancel-mode')));
    await tester.pumpAndSettle();

    expect(_composerText(tester), 'my draft');
  });

  testWidgets('command: picking /giphy sets the command and canceling restores the text', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, '/gi');
    await tester.pumpAndSettle();
    await tester.tap(find.text('/giphy'));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('mode-title')), findsOneWidget);
    expect(_composerText(tester), isEmpty);
    await tester.tap(find.byKey(const Key('cancel-mode')));
    await tester.pumpAndSettle();

    expect(_composerText(tester), isEmpty);
  });

  testWidgets('mention: picking a member writes the mention and sends it', (tester) async {
    final channel = await _freshChannel();
    final other = others.first;
    await _openChannel(tester, channel);

    await _type(tester, 'hey @${other.name.substring(0, 2)}');
    await _waitFor(tester, () => find.text('@${other.name}').evaluate().isNotEmpty);
    await tester.tap(find.text('@${other.name}'));
    await tester.pumpAndSettle();
    expect(_composerText(tester), 'hey @${other.name} ');
    await _tapSend(tester);

    await _waitFor(tester, () => _last(channel)?.mentionedUsers.any((it) => it.id == other.id) ?? false);
  });

  testWidgets('mention: deleting its text drops the mention', (tester) async {
    final channel = await _freshChannel();
    final other = others.first;
    await _openChannel(tester, channel);

    await _type(tester, '@${other.name.substring(0, 2)}');
    await _waitFor(tester, () => find.text('@${other.name}').evaluate().isNotEmpty);
    await tester.tap(find.text('@${other.name}'));
    await tester.pumpAndSettle();
    await _type(tester, 'no mention any more');
    await _tapSend(tester);

    await _waitFor(tester, () => _lastText(channel) == 'no mention any more');
    expect(_last(channel)!.mentionedUsers, isEmpty);
  });

  testWidgets('attachments: an image is uploaded with the message', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await tester.tap(find.byKey(const Key('attach-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Attach 1 image'));
    await tester.pumpAndSettle();
    expect(find.byType(InputChip), findsOneWidget);
    await _tapSend(tester);

    await _waitFor(tester, () {
      final message = _last(channel);
      if (message == null) return false;
      if (!message.state.isCompleted) return false;
      return message.attachments.any((it) => it.type == AttachmentType.image && it.imageUrl != null);
    });
  });

  testWidgets('attachments: more than the per-controller limit are refused', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await tester.tap(find.byKey(const Key('attach-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Attach 4 images'));
    await tester.pump();

    expect(find.text('Up to 3 attachments'), findsOneWidget);
    expect(find.byType(InputChip), findsNothing);
  });

  testWidgets('link preview: it appears for a link and stays away once dismissed', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, 'look https://getstream.io');
    await _waitFor(tester, () => find.byKey(const Key('link-preview')).evaluate().isNotEmpty);
    await tester.tap(find.byKey(const Key('dismiss-preview')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('link-preview')), findsNothing);
    await _type(tester, 'look https://getstream.io ');
    await tester.pump(const Duration(seconds: 2));
    expect(find.byKey(const Key('link-preview')), findsNothing);
    await _tapSend(tester);

    await _waitFor(tester, () => _last(channel)?.state.isCompleted ?? false);
    expect(_last(channel)!.attachments.where((it) => it.ogScrapeUrl != null), isEmpty);
  });

  testWidgets('drafts: leaving the channel saves the draft and coming back restores it', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, 'unfinished thought');
    await _closePage(tester);
    await _waitFor(tester, () => channel.state!.draft?.message.text == 'unfinished thought');
    await _openChannel(tester, channel);

    expect(_composerText(tester), 'unfinished thought');
  });

  testWidgets('drafts: sending removes the saved draft', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);
    await _type(tester, 'draft then send');
    await _closePage(tester);
    await _waitFor(tester, () => channel.state!.draft != null);
    await _openChannel(tester, channel);

    await _tapSend(tester);

    await _waitFor(tester, () => channel.state!.draft == null);
  });

  testWidgets("drafts: switching channels in one pane keeps each channel's draft", (tester) async {
    final a = await _freshChannel();
    final b = await _freshChannel();
    final selected = ValueNotifier(a);
    addTearDown(selected.dispose);
    // The same keyed subtree the example's two-pane home screen uses: a new
    // channel disposes the old page's composer and builds the next one.
    await _pump(
      tester,
      ValueListenableBuilder<Channel>(
        valueListenable: selected,
        builder: (context, channel, _) => StreamChannel(
          key: ValueKey(channel.cid),
          channel: channel,
          child: ChannelPage(channel: channel),
        ),
      ),
    );

    await _type(tester, 'draft for A');
    selected.value = b;
    await tester.pumpAndSettle();
    await _waitFor(tester, () => a.state!.draft?.message.text == 'draft for A');
    expect(_composerText(tester), isEmpty);

    await _type(tester, 'draft for B');
    selected.value = a;
    await tester.pumpAndSettle();
    expect(_composerText(tester), 'draft for A');
    await _waitFor(tester, () => b.state!.draft?.message.text == 'draft for B');
  });

  testWidgets('typing: typing sends a typing event', (tester) async {
    final channel = await _freshChannel();
    final typing = Completer<void>();
    final subscription = client.on(EventType.typingStart).listen((event) {
      if (event.cid == channel.cid && !typing.isCompleted) typing.complete();
    });
    addTearDown(subscription.cancel);
    await _openChannel(tester, channel);

    await _type(tester, 'typing…');

    await _waitFor(tester, () => typing.isCompleted);
  });

  testWidgets('interceptors: onSend changes the sent text', (tester) async {
    final channel = await _freshChannel();
    hooksEnabled.value = true;
    await _openChannel(tester, channel);

    await _type(tester, 'hooked');
    await _tapSend(tester);

    await _waitFor(tester, () => _lastText(channel) == 'hooked [sent via hook]');
  });

  testWidgets('interceptors: onSaveDraft changes the saved draft', (tester) async {
    final channel = await _freshChannel();
    hooksEnabled.value = true;
    await _openChannel(tester, channel);

    await _type(tester, 'secret');
    await _closePage(tester);

    await _waitFor(tester, () => channel.state!.draft?.message.text == '[draft via hook] secret');
  });

  testWidgets('quick reply: sendMessage sends and leaves the draft alone', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await _type(tester, 'still typing');
    await tester.tap(find.byKey(const Key('quick-reply')));

    await _waitFor(tester, () => _lastText(channel) == 'On my way');
    expect(_composerText(tester), 'still typing');
  });

  testWidgets('thread: a reply goes to the thread and, when asked, to the channel', (tester) async {
    final channel = await _freshChannel();
    final parent = (await channel.sendMessage(Message(text: 'thread parent'))).message;
    await _openChannel(tester, channel);

    await _longPress(tester, 'thread parent');
    await tester.tap(find.byKey(const Key('action-thread')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('also-send-to-channel')));
    await tester.pumpAndSettle();
    await _type(tester, 'thread reply');
    await _tapSend(tester);

    await _waitFor(tester, () {
      final replies = channel.state!.threads[parent.id] ?? const [];
      return replies.any((it) => it.text == 'thread reply' && (it.showInChannel ?? false));
    });
  });

  testWidgets('voice: holding the mic sends a voice recording', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await tester.longPress(find.byKey(const Key('mic')));

    await _waitFor(tester, () {
      final message = _last(channel);
      if (message == null) return false;
      if (!message.state.isCompleted) return false;
      return message.attachments.any((it) => it.type == AttachmentType.voiceRecording && it.assetUrl != null);
    });
  });

  testWidgets('new chat: the first send creates the channel and opens it', (tester) async {
    await _pump(tester, const NewChatPage());
    await _waitFor(tester, () => find.byKey(Key('pick-${others[0].id}')).evaluate().isNotEmpty);

    await tester.tap(find.byKey(Key('pick-${others[0].id}')));
    await tester.pumpAndSettle();
    final text = 'first message ${DateTime.now().millisecondsSinceEpoch}';
    await _type(tester, text);
    await tester.tap(find.byKey(Key('pick-${others[1].id}')));
    await tester.pumpAndSettle();
    expect(_composerText(tester), text);
    await _tapSend(tester);

    await _waitFor(tester, () => find.byType(ChannelPage).evaluate().isNotEmpty);
    final page = tester.widget<ChannelPage>(find.byType(ChannelPage));
    final members = page.channel.state!.members.map((it) => it.userId).toSet();
    expect(members, containsAll([_userId, others[0].id, others[1].id]));
    expect(page.channel.state!.messages.any((it) => it.text == text), isTrue);
  });

  testWidgets('poll: creating a poll sends it as a message', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);

    await tester.tap(find.byKey(const Key('channel-menu')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create poll'));

    await _waitFor(tester, () => find.textContaining('Poll: ').evaluate().isNotEmpty);
    final snack = tester.widget<Text>(find.textContaining('Poll: ')).data!;
    debugPrint('POLL RESULT: $snack');
    expect(snack, contains('MessageComposerSendResult.succeeded'));
  });

  testWidgets('message sync: a deleted quote leaves the reply', (tester) async {
    final channel = await _freshChannel();
    final original = (await channel.sendMessage(Message(text: 'about to vanish'))).message;
    await _openChannel(tester, channel);
    await _longPress(tester, 'about to vanish');
    await tester.tap(find.byKey(const Key('action-reply')));
    await tester.pumpAndSettle();
    expect(find.textContaining('Replying to'), findsOneWidget);

    await tester.runAsync(() => channel.deleteMessage(original, hard: true));

    await _waitFor(tester, () => find.textContaining('Replying to').evaluate().isEmpty);
  });

  testWidgets('message sync: an edited quote is shown as edited', (tester) async {
    final channel = await _freshChannel();
    final original = (await channel.sendMessage(Message(text: 'quote v1'))).message;
    await _openChannel(tester, channel);
    await _longPress(tester, 'quote v1');
    await tester.tap(find.byKey(const Key('action-reply')));
    await tester.pumpAndSettle();

    await tester.runAsync(() => channel.updateMessage(original.copyWith(text: 'quote v2')));

    await _waitFor(tester, () => find.text('quote v2').evaluate().isNotEmpty);
  });

  testWidgets('performance: typing rebuilds the composer only when the status changes', (tester) async {
    final channel = await _freshChannel();
    await _openChannel(tester, channel);
    final field = find.byKey(const Key('composer-field'));

    await tester.enterText(field, 'h');
    await tester.pump();
    final before = composerBuilds.value;
    for (final text in ['he', 'hel', 'hell', 'hello']) {
      await tester.enterText(field, text);
      await tester.pump();
    }

    expect(composerBuilds.value - before, 0);
  });

  testWidgets('slow mode: a second message waits for the cooldown', (tester) async {
    final channel = await _freshChannel();
    final setUp = await channel.updatePartial(set: {'cooldown': 10});
    if (setUp case Failure(:final error)) {
      markTestSkipped('The demo user cannot turn on slow mode: $error');
      return;
    }
    await _openChannel(tester, channel);

    await _type(tester, 'first');
    await _tapSend(tester);
    await _waitFor(tester, () => _lastText(channel) == 'first');
    await _type(tester, 'second');

    await _waitFor(tester, () => find.textContaining('Slow mode: wait').evaluate().isNotEmpty);
    final send = tester.widget<IconButton>(find.byKey(const Key('send')));
    expect(send.onPressed, isNull);
  });

  testWidgets('frozen: a frozen channel shows the banner instead of the composer', (tester) async {
    final channel = await _freshChannel();
    final setUp = await channel.updatePartial(set: {'frozen': true});
    if (setUp case Failure(:final error)) {
      markTestSkipped('The demo user cannot freeze a channel: $error');
      return;
    }
    await _openChannel(tester, channel);

    await _waitFor(tester, () => find.text('This channel is frozen').evaluate().isNotEmpty);
  });

  testWidgets('offline: what send returns without a network', (tester) async {
    final channel = await _freshChannel();
    final composer = StreamMessageComposerController(
      channel: channel,
    );
    addTearDown(composer.dispose);
    await _pump(
      tester,
      Scaffold(
        body: Align(
          alignment: Alignment.bottomCenter,
          child: CustomComposer(controller: composer),
        ),
      ),
    );
    debugPrint('OFFLINE: waiting for the network to go down');
    await _waitFor(tester, () => client.connectionStatus == ConnectionStatus.disconnected, attempts: 900);

    composer.textEditingController.text = 'offline one';
    final first = composer.sendMessage();
    MessageComposerSendResult? firstResult;
    unawaited(first.then((it) => firstResult = it));
    await _waitFor(tester, () => composer.value.text.isEmpty);
    composer.textEditingController.text = 'offline two';
    final second = composer.sendMessage();
    MessageComposerSendResult? secondResult;
    unawaited(second.then((it) => secondResult = it));
    await _waitFor(
      tester,
      () => channel.state!.messages.where((it) => it.text?.startsWith('offline') ?? false).length == 2,
    );
    await tester.runAsync(() => Future<void>.delayed(const Duration(seconds: 3)));
    debugPrint(
      'OFFLINE RESULT: first=$firstResult second=$secondResult composerText="${composer.value.text}" '
      'states=${channel.state!.messages.map((it) => '${it.text}:${it.state}').join(' | ')}',
    );

    debugPrint('OFFLINE: waiting for the network to come back');
    await _waitFor(tester, () => client.connectionStatus == ConnectionStatus.connected, attempts: 900);
    await _waitFor(tester, () => firstResult != null && secondResult != null, attempts: 600);
    debugPrint(
      'OFFLINE AFTER RECONNECT: first=$firstResult second=$secondResult '
      'states=${channel.state!.messages.map((it) => '${it.text}:${it.state}').join(' | ')}',
    );
  }, tags: 'offline');
}

Future<Channel> _freshChannel() async {
  final id = 'composer-proto-${DateTime.now().microsecondsSinceEpoch}';
  final channel = client.channel(
    'messaging',
    id: id,
    custom: {
      'name': 'Composer prototype $id',
      'members': [_userId, ...others.map((user) => user.id)],
    },
  );
  await channel.watch();
  return channel;
}

Future<void> _pump(WidgetTester tester, Widget home) async {
  await tester.pumpWidget(
    MaterialApp(
      home: home,
      builder: (context, child) => StreamChatCore(client: client, child: child!),
    ),
  );
  await tester.pumpAndSettle();
  await _pause(tester);
}

Future<void> _pause(WidgetTester tester) async {
  if (!_slow) return;
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1200)));
  await tester.pump();
}

Future<void> _openChannel(WidgetTester tester, Channel channel) {
  return _pump(
    tester,
    StreamChannel(
      channel: channel,
      child: ChannelPage(channel: channel),
    ),
  );
}

Future<void> _closePage(WidgetTester tester) async {
  await tester.pumpWidget(const SizedBox());
  await tester.pump();
}

Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byKey(const Key('composer-field')), text);
  await tester.pump(const Duration(milliseconds: 500));
  await _pause(tester);
}

Future<void> _tapSend(WidgetTester tester) async {
  await tester.tap(find.byKey(const Key('send')));
  await tester.pump();
  await _pause(tester);
}

Future<void> _longPress(WidgetTester tester, String text) async {
  await _waitFor(tester, () => find.textContaining(text).evaluate().isNotEmpty);
  await tester.longPress(find.textContaining(text).first);
  await tester.pumpAndSettle();
  await _pause(tester);
}

String _composerText(WidgetTester tester) {
  return tester.widget<TextField>(find.byKey(const Key('composer-field'))).controller!.text;
}

Message? _last(Channel channel) => channel.state!.messages.lastOrNull;

String? _lastText(Channel channel) => _last(channel)?.text;

// Polls [condition] while letting the app and the network make progress.
Future<void> _waitFor(WidgetTester tester, bool Function() condition, {int attempts = 150}) async {
  for (var attempt = 0; attempt < attempts; attempt += 1) {
    if (condition()) return _pause(tester);
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 100)));
    await tester.pump();
  }
  fail('Condition not met after $attempts attempts.');
}
