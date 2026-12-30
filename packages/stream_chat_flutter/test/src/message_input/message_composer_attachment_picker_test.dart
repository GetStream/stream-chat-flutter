import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';
import 'message_composer_harness.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  // The tabbed picker, where custom options show a view, is the one used on
  // mobile.
  setUp(() => CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android);
  tearDown(() => CurrentPlatform.debugCurrentPlatformOverride = null);

  testWidgets('focusing the input closes the picker after an app focus node is removed', (tester) async {
    final channel = composerChannel();
    final controller = composerController(channel: channel);
    final appFocusNode = FocusNode();
    addTearDown(appFocusNode.dispose);

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller, focusNode: appFocusNode),
    );
    // The same composer, now with a focus node of its own.
    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(controller: controller),
    );
    await tester.tap(
      find.descendant(of: find.byType(DefaultStreamMessageComposerLeading), matching: find.byType(StreamButton)),
    );
    await tester.pumpAndSettle();
    expect(find.byType(StreamTabbedAttachmentPicker), findsOneWidget);

    tester.widget<EditableText>(find.byType(EditableText)).focusNode.requestFocus();
    await tester.pumpAndSettle();

    expect(find.byType(StreamTabbedAttachmentPicker), findsNothing);
  });

  testWidgets('opening then closing the picker announces each once', (tester) async {
    await _pumpComposerPage(tester);

    await tester.tap(_attachmentButton);
    await tester.pumpAndSettle();
    await tester.tap(_attachmentButton);
    await tester.pumpAndSettle();

    final a11y = tester.element(find.byType(StreamMessageComposer)).translations.accessibility;
    expect(tester.takeAnnouncements().map((it) => it.message), [
      a11y.attachmentPickerOpenedAnnouncement,
      a11y.attachmentPickerClosedAnnouncement,
    ]);
  });

  testWidgets('tapping the button while the picker closes reopens it', (tester) async {
    await _pumpComposerPage(tester);
    await tester.tap(_attachmentButton);
    await tester.pumpAndSettle();
    tester.takeAnnouncements();

    await tester.tap(_attachmentButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(_attachmentButton);
    await tester.pumpAndSettle();

    final a11y = tester.element(find.byType(StreamMessageComposer)).translations.accessibility;
    expect(find.byType(StreamTabbedAttachmentPicker), findsOneWidget);
    expect(tester.takeAnnouncements().map((it) => it.message), [a11y.attachmentPickerOpenedAnnouncement]);
  });

  testWidgets('an option closes the picker with Navigator.maybePop', (tester) async {
    await _pumpComposerPage(tester);
    await _openOption(tester);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamTabbedAttachmentPicker), findsNothing);
  });

  testWidgets('an option closing the picker leaves the page open', (tester) async {
    await _pumpComposerPage(tester);
    await _openOption(tester);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamMessageComposer), findsOneWidget);
  });

  testWidgets('StreamMessageComposer sets a command picked in the attachment picker', (tester) async {
    final controller = await _pumpComposerPage(tester, commands: [Command(name: 'giphy')]);
    await _openCommands(tester);

    await tester.tap(find.text('Giphy'));
    await tester.pumpAndSettle();

    expect(controller.value.command?.name, 'giphy');
  });

  testWidgets('StreamMessageComposer closes the attachment picker once a command is picked', (tester) async {
    await _pumpComposerPage(tester, commands: [Command(name: 'giphy')]);
    await _openCommands(tester);

    await tester.tap(find.text('Giphy'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamTabbedAttachmentPicker), findsNothing);
  });

  testWidgets('StreamMessageComposer focuses its input once a command is picked', (tester) async {
    await _pumpComposerPage(tester, commands: [Command(name: 'giphy')]);
    await _openCommands(tester);

    await tester.tap(find.text('Giphy'));
    await tester.pumpAndSettle();

    expect(tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus, isTrue);
  });

  testWidgets('StreamMessageComposer explains why a command picked in the attachment picker cannot run', (
    tester,
  ) async {
    final ban = Command(name: 'ban', set: CommandSet.moderation);
    final controller = await _pumpComposerPage(tester, commands: [ban]);
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _openCommands(tester);

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    final translations = tester.element(find.byType(StreamMessageComposer)).translations;
    expect(find.text(translations.commandUnavailableWhileQuotingError), findsOneWidget);
  });

  testWidgets('StreamMessageComposer gives onError a command the attachment picker refused', (tester) async {
    Object? reported;
    final ban = Command(name: 'ban', set: CommandSet.moderation);
    final controller = await _pumpComposerPage(tester, commands: [ban], onError: (error, _) => reported = error);
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _openCommands(tester);

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    expect(reported, isA<CommandBlockedError>().having((it) => it.reason, 'reason', CommandBlockedReason.quoting));
  });

  testWidgets('StreamMessageComposer shows no snackbar for a refused command onError handles', (tester) async {
    final ban = Command(name: 'ban', set: CommandSet.moderation);
    final controller = await _pumpComposerPage(tester, commands: [ban], onError: (_, _) {});
    controller.quote(Message(id: 'quoted', text: 'hi'));
    await _openCommands(tester);

    await tester.tap(find.text('Ban'));
    await tester.pumpAndSettle();

    expect(find.byType(StreamSnackbar), findsNothing);
  });
}

// Opens the picker on its commands.
Future<void> _openCommands(WidgetTester tester) async {
  await tester.tap(
    find.descendant(of: find.byType(DefaultStreamMessageComposerLeading), matching: find.byType(StreamButton)),
  );
  await tester.pumpAndSettle();
  final commandIcon = tester.element(find.byType(StreamMessageComposer)).streamIcons.command;
  await tester.tap(find.byIcon(commandIcon));
  await tester.pumpAndSettle();
}

// Opens the picker on the custom option, whose view closes it.
Future<void> _openOption(WidgetTester tester) async {
  await tester.tap(
    find.descendant(of: find.byType(DefaultStreamMessageComposerLeading), matching: find.byType(StreamButton)),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.byIcon(Icons.flag));
  await tester.pumpAndSettle();
}

// Pushes a page with a composer for a channel with [commands], whose picker
// has an extra option that closes the picker with Navigator.maybePop.
Future<StreamMessageComposerController> _pumpComposerPage(
  WidgetTester tester, {
  List<Command> commands = const [],
  ErrorListener? onError,
}) async {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel();
  final channelState = MockChannelState();
  final member = Member(
    userId: 'user-id',
    user: User(id: 'user-id'),
  );

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.config).thenReturn(ChannelConfig(commands: commands));
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channelState.members).thenReturn([member]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([member]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));

  final controller = StreamMessageComposerController(channel: channel);
  addTearDown(controller.dispose);

  final composerPage = MaterialPageRoute<void>(
    builder: (_) => StreamChannel(
      channel: channel,
      child: Scaffold(
        body: StreamMessageComposer(
          controller: controller,
          onError: onError,
          attachmentPickerOptionsBuilder: (context, defaultOptions) => [
            ...defaultOptions,
            TabbedAttachmentPickerOption(
              key: 'done',
              icon: Icons.flag,
              supportedTypes: const [],
              optionViewBuilder: (context, controller) => TextButton(
                onPressed: () => Navigator.maybePop(context),
                child: const Text('Done'),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  await tester.pumpWidget(
    MaterialApp(
      builder: (context, child) => StreamChat(client: client, child: child),
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => Navigator.push(context, composerPage),
          child: const Text('Open'),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
  return controller;
}

final _attachmentButton = find.descendant(
  of: find.byType(DefaultStreamMessageComposerLeading),
  matching: find.byType(StreamButton),
);
