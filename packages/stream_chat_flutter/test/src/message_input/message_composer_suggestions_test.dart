import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../fakes.dart';
import '../mocks.dart';

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  final sam = User(id: 'sam', name: 'Sam');

  group('while the field has focus', () {
    testWidgets('draws the options with the case for their option type', (tester) async {
      await _pumpComposer(tester, triggers: [_TagTrigger()], autocompleteBuilder: _drawByType);

      await _type(tester, '#ro');

      expect(find.text('tags'), findsOneWidget);
      expect(find.text('ints'), findsNothing);
    });

    testWidgets('picks a tapped option', (tester) async {
      final tags = _TagTrigger();
      await _pumpComposer(tester, triggers: [tags], autocompleteBuilder: _tags());
      await _type(tester, '#ro');

      await tester.tap(find.text('rocket'));
      await tester.pump();

      expect(tags.selected, ['rocket']);
    });

    testWidgets('draws nothing while the first search runs', (tester) async {
      final tags = _TagTrigger()..pending = Completer();
      await _pumpComposer(tester, triggers: [tags], autocompleteBuilder: _tags());

      await _type(tester, '#ro');

      expect(find.byType(StreamAutocompleteOptions<String>), findsNothing);
    });

    testWidgets('asserts when no case draws the options of a custom trigger', (tester) async {
      await _pumpComposer(tester, triggers: [_TagTrigger()]);
      // Each frame asserts, which takeException reports as one combined error.
      final errors = <Object>[];
      final onError = FlutterError.onError;
      addTearDown(() => FlutterError.onError = onError);
      FlutterError.onError = (details) => errors.add(details.exception);

      await _type(tester, '#ro');

      FlutterError.onError = onError;
      expect(errors, isNotEmpty);
      expect(errors, everyElement(isA<AssertionError>()));
    });

    testWidgets('does not rebuild the suggestions for a change outside the query', (tester) async {
      var builds = 0;
      final controller = await _pumpComposer(
        tester,
        triggers: [_TagTrigger()],
        autocompleteBuilder: _label('tags', onBuild: () => builds++),
      );
      await _type(tester, '#ro');
      final before = builds;

      controller.addMention(const StreamHereMention());
      await tester.pump();

      expect(builds, before);
    });
  });

  group('when the search failed', () {
    testWidgets('draws nothing for a failed mention search', (tester) async {
      final channel = _channel(members: [Member(user: sam)], memberCount: 50);
      when(
        () => channel.queryMembers(
          filter: any(named: 'filter'),
          pagination: any(named: 'pagination'),
        ),
      ).thenThrow(StateError('offline'));
      final controller = await _pumpComposer(tester, channel: channel);

      await _type(tester, '@sa');

      expect(controller.suggestions.value?.error, isNotNull);
      expect(find.byType(StreamAutocompleteOptions<StreamMention>), findsNothing);
    });

    testWidgets('does not assert for a custom trigger whose search failed', (tester) async {
      final tags = _TagTrigger()..error = StateError('offline');
      await _pumpComposer(tester, triggers: [tags]);

      await _type(tester, '#ro');

      expect(tester.takeException(), isNull);
    });

    testWidgets('closes a failed search on a tap outside', (tester) async {
      final tags = _TagTrigger()..error = StateError('offline');
      final controller = await _pumpComposer(
        tester,
        triggers: [tags],
        autocompleteBuilder: _tags(),
      );
      await _type(tester, '#ro');

      await tester.tapAt(const Offset(10, 10));
      await tester.pump();

      expect(controller.suggestions.value, isNull);
    });

    testWidgets('runs a custom builder, which can show the error', (tester) async {
      final tags = _TagTrigger()..error = StateError('offline');
      await _pumpComposer(tester, triggers: [tags], autocompleteBuilder: _drawTagError);

      await _type(tester, '#ro');

      expect(find.text('failed: Bad state: offline'), findsOneWidget);
    });
  });

  testWidgets('draws nothing for suggestions found before the field is focused', (tester) async {
    final controller = await _pumpComposer(
      tester,
      triggers: [_TagTrigger()],
      autocompleteBuilder: _tags(),
    );

    controller.textEditingValue = const TextEditingValue(
      text: '#ro',
      selection: TextSelection.collapsed(offset: 3),
    );
    await _settle(tester);

    expect(controller.suggestions.value?.hasOptions, isTrue);
    expect(find.text('rocket'), findsNothing);
  });

  testWidgets('hides the suggestions when the field loses focus', (tester) async {
    final controller = await _pumpComposer(
      tester,
      triggers: [_TagTrigger()],
      autocompleteBuilder: _tags(),
    );
    await _type(tester, '#ro');

    tester.widget<EditableText>(find.byType(EditableText)).focusNode.unfocus();
    await tester.pumpAndSettle();

    expect(find.byType(StreamAutocompleteOptions<String>), findsNothing);
    expect(controller.suggestions.value, isNotNull);
  });

  testWidgets('shows the suggestions again when the field regains focus', (tester) async {
    await _pumpComposer(tester, triggers: [_TagTrigger()], autocompleteBuilder: _tags());
    await _type(tester, '#ro');
    final focusNode = tester.widget<EditableText>(find.byType(EditableText)).focusNode;
    focusNode.unfocus();
    await tester.pumpAndSettle();

    focusNode.requestFocus();
    await tester.pumpAndSettle();

    expect(find.byType(StreamAutocompleteOptions<String>), findsOneWidget);
  });

  testWidgets('dismisses the suggestions on a tap outside', (tester) async {
    final controller = await _pumpComposer(
      tester,
      triggers: [_TagTrigger()],
      autocompleteBuilder: _tags(),
    );
    await _type(tester, '#ro');

    await tester.tapAt(const Offset(20, 20));
    await tester.pump();

    expect(controller.suggestions.value, isNull);
  });

  testWidgets('dismisses the suggestions when the attachment picker opens', (tester) async {
    final controller = await _pumpComposer(
      tester,
      triggers: [_TagTrigger()],
      autocompleteBuilder: _tags(),
    );
    controller.textEditingValue = const TextEditingValue(
      text: '#ro',
      selection: TextSelection.collapsed(offset: 3),
    );
    await _settle(tester);

    await tester.tap(
      find.descendant(of: find.byType(DefaultStreamMessageComposerLeading), matching: find.byType(StreamButton)),
    );
    await tester.pumpAndSettle();

    expect(controller.suggestions.value, isNull);
  });

  group('in a composer that creates its own controller', () {
    testWidgets('uses the app-wide composer config', (tester) async {
      final appConfig = ValueNotifier(
        StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: [_TagTrigger()]),
      );
      addTearDown(appConfig.dispose);
      await _pumpOwnComposer(tester, appConfig: appConfig);

      await _type(tester, '#ro');

      expect(find.text('rocket'), findsOneWidget);
    });

    testWidgets('keeps its controller when the app-wide config changes', (tester) async {
      final appConfig = ValueNotifier(
        StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: [_TagTrigger()]),
      );
      addTearDown(appConfig.dispose);
      await _pumpOwnComposer(tester, appConfig: appConfig);
      await _type(tester, '#ro');

      appConfig.value = StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: [_TagTrigger()]);
      await tester.pumpAndSettle();

      expect(find.text('#ro'), findsOneWidget);
      expect(find.text('rocket'), findsOneWidget);
    });
  });
}

// Waits out the debounce and lets the search finish.
Future<void> _settle(WidgetTester tester) async {
  await tester.pump(const Duration(milliseconds: 301));
  await tester.pumpAndSettle();
}

// Types [text] into the field, which focuses it.
Future<void> _type(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(EditableText), text);
  await _settle(tester);
}

MockChannel _channel({
  List<Member> members = const [],
  int? memberCount,
}) {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(
    ownCapabilities: const [ChannelCapability.sendMessage, ChannelCapability.uploadFile],
  );
  final channelState = MockChannelState();

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.client).thenReturn(client);
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channel.config).thenReturn(ChannelConfig());
  when(() => channel.memberCount).thenReturn(memberCount ?? members.length);
  when(channel.getRemainingCooldown).thenReturn(0);
  when(() => channelState.members).thenReturn(members);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value(members));
  when(() => channelState.watchers).thenReturn(const []);
  when(() => channelState.messages).thenReturn(const []);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value(const []));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  return channel;
}

// Pumps a composer whose controller has [triggers], or the default ones.
Future<StreamMessageComposerController> _pumpComposer(
  WidgetTester tester, {
  MockChannel? channel,
  List<StreamAutocompleteTrigger> triggers = StreamMessageComposerConfig.defaultAutocompleteTriggers,
  StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder,
}) async {
  final composerChannel = channel ?? _channel();
  final controller = StreamMessageComposerController(
    channel: composerChannel,
    config: StreamMessageComposerConfig(draftsEnabled: false, autocompleteTriggers: triggers),
  );
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: composerChannel.client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          channel: composerChannel,
          child: Scaffold(
            body: Column(
              children: [
                const Expanded(child: SizedBox.expand()),
                StreamMessageComposer(
                  controller: controller,
                  autocompleteBuilder: autocompleteBuilder,
                  enableVoiceRecording: true,
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return controller;
}

// Pumps a composer without a controller, under an app whose composer config is
// the one [appConfig] holds, drawing tags with [_tags].
Future<void> _pumpOwnComposer(
  WidgetTester tester, {
  required ValueNotifier<StreamMessageComposerConfig> appConfig,
}) async {
  final channel = _channel();
  await tester.pumpWidget(
    MaterialApp(
      home: ValueListenableBuilder(
        valueListenable: appConfig,
        builder: (context, messageComposer, _) => StreamChat(
          client: channel.client,
          configData: StreamChatConfigurationData(messageComposer: messageComposer),
          connectivityStream: Stream.value([ConnectivityResult.mobile]),
          child: StreamChannel(
            channel: channel,
            child: Scaffold(
              body: Column(
                children: [
                  const Expanded(child: SizedBox.expand()),
                  StreamMessageComposer(autocompleteBuilder: _tags()),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

// Shows the error of a failed tag search, and nothing otherwise.
Widget _drawTagError(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions.error) {
    final error? => Text('failed: $error'),
    null => const SizedBox.shrink(),
  };
}

// Suggests the tags that start with what was typed after `#`. A search waits
// for [pending] when it is set, and throws [error] when that is set.
final class _TagTrigger extends StreamAutocompleteTrigger<String> {
  _TagTrigger() : super(character: '#');

  final selected = <String>[];
  Completer<List<String>>? pending;
  Error? error;

  @override
  FutureOr<List<String>> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    if (pending case final pending?) return pending.future;
    if (error case final error?) throw error;
    return [
      for (final tag in const ['rocket', 'ruby'])
        if (tag.startsWith(query.text)) tag,
    ];
  }

  @override
  void select(String option, StreamMessageComposerController controller) {
    selected.add(option);
    controller.acceptSuggestion(option);
  }
}

// Lists tags in a [StreamAutocompleteOptions] card, each row as a plain text.
StreamComponentBuilder<StreamAutocompleteViewProps> _tags() {
  return (context, props) => switch (props.suggestions) {
    final StreamAutocompleteValue<String> value when value.hasOptions => StreamAutocompleteOptions(
      options: value.options,
      optionBuilder: (context, tag) => ListTile(
        title: Text(tag),
        onTap: () => props.onSelect?.call(tag),
      ),
    ),
    final StreamAutocompleteValue<String> _ => const SizedBox.shrink(),
    _ => DefaultStreamAutocompleteView(props: props),
  };
}

// Shows [label] in place of the options.
StreamComponentBuilder<StreamAutocompleteViewProps> _label(String label, {VoidCallback? onBuild}) {
  return (context, props) {
    onBuild?.call();
    if (!props.suggestions.hasOptions) return const SizedBox.shrink();
    return Text(label);
  };
}

// Names the option type of the suggestions it draws.
Widget _drawByType(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions) {
    StreamAutocompleteValue<int>() => const Text('ints'),
    StreamAutocompleteValue<String>() => const Text('tags'),
    _ => DefaultStreamAutocompleteView(props: props),
  };
}
