import 'package:emojis/emoji.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:substring_highlight/substring_highlight.dart';

import '../src/fakes.dart';
import '../src/golden_theme.dart';
import '../src/mocks.dart';
import '../src/sample_users.dart';

/// Overlay for displaying emoji that can be used.
/// This is a verbatim copy of the sample in the docs to ensure it compiles.
class StreamEmojiAutocompleteOptions extends StatelessWidget {
  /// Constructor for creating a [StreamEmojiAutocompleteOptions]
  const StreamEmojiAutocompleteOptions({
    super.key,
    required this.query,
    this.onEmojiSelected,
    this.style = AutocompleteOptionsStyle.fixed,
  });

  /// Query for searching emoji.
  final String query;

  /// Callback called when an emoji is selected.
  final ValueSetter<Emoji>? onEmojiSelected;

  /// The visual style of the autocomplete options overlay.
  ///
  /// Defaults to [AutocompleteOptionsStyle.fixed].
  final AutocompleteOptionsStyle style;

  @override
  Widget build(BuildContext context) {
    final emojis = Emoji.all().where((it) {
      final normalizedQuery = query.toUpperCase();
      final normalizedShortName = it.shortName.toUpperCase();

      return normalizedShortName.contains(normalizedQuery);
    });

    if (emojis.isEmpty) return const SizedBox.shrink();

    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;

    final (:elevation, :margin, :shape) = style.resolve(colorScheme.borderDefault);

    return StreamAutocompleteOptions<Emoji>(
      options: emojis,
      elevation: elevation,
      margin: margin,
      shape: shape,
      maxHeight: 208,
      optionBuilder: (context, emoji) {
        return ListTile(
          dense: true,
          horizontalTitleGap: context.streamSpacing.sm,
          leading: StreamEmoji(emoji: StreamUnicodeEmoji(emoji.char), size: StreamEmojiSize.md),
          title: SubstringHighlight(
            text: emoji.shortName,
            term: query,
            textStyleHighlight: textTheme.bodyDefault.copyWith(
              color: colorScheme.accentPrimary,
              fontWeight: FontWeight.bold,
            ),
            textStyle: textTheme.bodyDefault.copyWith(
              color: colorScheme.textPrimary,
            ),
          ),
          onTap: onEmojiSelected == null ? null : () => onEmojiSelected!(emoji),
        );
      },
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  docsGoldenTest(
    'mention autocomplete trigger',
    fileName: 'autocomplete_trigger_mention',
    constraints: const BoxConstraints.tightFor(width: 375, height: 290),
    builder: () {
      final client = MockClient();
      final clientState = MockClientState();
      final channel = MockChannel();
      final channelState = MockChannelState();

      final members = [
        noahSmith,
        liamJohnson,
        miaThompson,
        ethanWilson,
      ].map((user) => Member(userId: user.id, user: user)).toList();

      setupMockChannel(
        client: client,
        clientState: clientState,
        channel: channel,
        channelState: channelState,
        members: members,
      );

      when(() => channelState.watchers).thenReturn([]);

      final messageComposerController = StreamMessageComposerController(channel: channel)..text = 'Hello @';
      addTearDown(messageComposerController.dispose);

      return StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          showLoading: false,
          channel: channel,
          child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _Autocomplete(
                  trigger: const StreamMentionTrigger(),
                  builder: _defaultView,
                  query: const StreamAutocompleteQuery(text: '', range: TextRange(start: 7, end: 7)),
                  controller: messageComposerController,
                ),
                StreamMessageComposer(controller: messageComposerController),
              ],
            ),
          ),
        ),
      );
    },
  );

  docsGoldenTest(
    'mention autocomplete trigger with mention types',
    fileName: 'autocomplete_trigger_mention_types',
    constraints: const BoxConstraints.tightFor(width: 375, height: 320),
    builder: () {
      final client = MockClient();
      final clientState = MockClientState();
      final channel = MockChannel(
        ownCapabilities: const [
          ChannelCapability.sendMessage,
          ChannelCapability.uploadFile,
          ChannelCapability.notifyChannel,
          ChannelCapability.notifyHere,
          ChannelCapability.notifyRole,
        ],
      );
      final channelState = MockChannelState();

      final members = [
        Member(userId: charlotteAnderson.id, user: charlotteAnderson),
      ];

      setupMockChannel(
        client: client,
        clientState: clientState,
        channel: channel,
        channelState: channelState,
        members: members,
      );

      when(() => channelState.watchers).thenReturn([]);

      when(() => client.searchRoles('c')).thenAnswer(
        (_) async => Result.success(
          SearchRolesResponse(
            duration: '0.01ms',
            roles: [
              Role(
                name: 'customer-success',
                custom: false,
                scopes: const [],
                createdAt: DateTime.utc(2024),
                updatedAt: DateTime.utc(2024),
              ),
            ],
          ),
        ),
      );

      final messageComposerController = StreamMessageComposerController(channel: channel)..text = 'Hello @c';
      addTearDown(messageComposerController.dispose);

      return StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          showLoading: false,
          channel: channel,
          child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _Autocomplete(
                  trigger: const StreamMentionTrigger(),
                  builder: _defaultView,
                  query: const StreamAutocompleteQuery(text: 'c', range: TextRange(start: 7, end: 8)),
                  controller: messageComposerController,
                ),
                StreamMessageComposer(controller: messageComposerController),
              ],
            ),
          ),
        ),
      );
    },
  );

  docsGoldenTest(
    'commands autocomplete trigger',
    fileName: 'autocomplete_trigger_commands',
    constraints: const BoxConstraints.tightFor(width: 375, height: 340),
    builder: () {
      final client = MockClient();
      final clientState = MockClientState();
      final channel = MockChannel();
      final channelState = MockChannelState();

      setupMockChannel(
        client: client,
        clientState: clientState,
        channel: channel,
        channelState: channelState,
      );

      when(() => channel.config).thenReturn(
        ChannelConfig(
          commands: [
            Command(
              name: 'giphy',
              description: 'Post a random gif to the channel',
              args: '[text]',
            ),
            Command(
              name: 'ban',
              description: 'Ban a user',
              args: '@username [text]',
            ),
            Command(
              name: 'flag',
              description: 'Flag a message',
              args: '[messageId]',
            ),
            Command(
              name: 'mute',
              description: 'Mute a user',
              args: '@username',
            ),
          ],
        ),
      );

      final messageComposerController = StreamMessageComposerController(channel: channel)..text = '/';
      addTearDown(messageComposerController.dispose);

      return StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          showLoading: false,
          channel: channel,
          child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _Autocomplete(
                  trigger: const StreamCommandTrigger(),
                  builder: _defaultView,
                  query: const StreamAutocompleteQuery(text: '', range: TextRange(start: 1, end: 1)),
                  controller: messageComposerController,
                ),
                StreamMessageComposer(controller: messageComposerController),
              ],
            ),
          ),
        ),
      );
    },
  );

  docsGoldenTest(
    'emoji autocomplete trigger',
    fileName: 'autocomplete_trigger_emoji',
    constraints: const BoxConstraints.tightFor(width: 375, height: 380),
    builder: () {
      final client = MockClient();
      final clientState = MockClientState();
      final channel = MockChannel();
      final channelState = MockChannelState();

      setupMockChannel(
        client: client,
        clientState: clientState,
        channel: channel,
        channelState: channelState,
      );

      final messageComposerController = StreamMessageComposerController(
        channel: channel,
        config: const StreamMessageComposerConfig(
          autocompleteTriggers: [...StreamMessageComposerConfig.defaultAutocompleteTriggers, EmojiTrigger()],
        ),
      )..text = 'Hello :smile';
      addTearDown(messageComposerController.dispose);

      return StreamChat(
        client: client,
        connectivityStream: Stream.value([ConnectivityResult.mobile]),
        child: StreamChannel(
          showLoading: false,
          channel: channel,
          child: Scaffold(
            body: Column(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                _Autocomplete(
                  trigger: const EmojiTrigger(),
                  builder: emojiAutocompleteView,
                  query: const StreamAutocompleteQuery(text: 'smile', range: TextRange(start: 7, end: 12)),
                  controller: messageComposerController,
                ),
                StreamMessageComposer(
                  controller: messageComposerController,
                  autocompleteBuilder: emojiAutocompleteView,
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

// The suggestions [builder] draws for what [trigger] finds for [query].
class _Autocomplete<T extends Object> extends StatefulWidget {
  const _Autocomplete({
    required this.trigger,
    required this.builder,
    required this.query,
    required this.controller,
  });

  final StreamAutocompleteTrigger<T> trigger;
  final StreamComponentBuilder<StreamAutocompleteViewProps> builder;
  final StreamAutocompleteQuery query;
  final StreamMessageComposerController controller;

  @override
  State<_Autocomplete<T>> createState() => _AutocompleteState<T>();
}

class _AutocompleteState<T extends Object> extends State<_Autocomplete<T>> {
  // Searched once, so a rebuild doesn't search again.
  late final _options = widget.trigger.search(widget.query, widget.controller);

  @override
  Widget build(BuildContext context) {
    return switch (_options) {
      final List<T> options => _build(context, options),
      final Future<List<T>> options => FutureBuilder(
        future: options,
        builder: (context, snapshot) => _build(context, snapshot.data ?? const []),
      ),
    };
  }

  Widget _build(BuildContext context, List<T> options) {
    if (options.isEmpty) return const SizedBox.shrink();
    final props = StreamAutocompleteViewProps(
      suggestions: StreamAutocompleteValue<T>(trigger: widget.trigger, query: widget.query, options: options),
      onSelect: widget.controller.selectSuggestion,
    );
    return widget.builder(context, props);
  }
}

Widget _defaultView(BuildContext context, StreamAutocompleteViewProps props) {
  return DefaultStreamAutocompleteView(props: props);
}

/// Suggests the emoji whose short name holds what is typed after `:`.
///
/// Picking one replaces the `:` and the name, so `:smi` becomes `😄 `.
///
/// This is a verbatim copy of the sample in the docs to ensure it compiles.
final class EmojiTrigger extends StreamAutocompleteTrigger<Emoji> {
  /// Creates the emoji trigger.
  const EmojiTrigger() : super(character: ':', onlyAfterSpace: true, minQueryLength: 2);

  @override
  List<Emoji> search(StreamAutocompleteQuery query, StreamMessageComposerController controller) {
    final normalizedQuery = query.text.toUpperCase();
    return [
      for (final emoji in Emoji.all())
        if (emoji.shortName.toUpperCase().contains(normalizedQuery)) emoji,
    ];
  }

  @override
  void select(Emoji option, StreamMessageComposerController controller) {
    controller.acceptSuggestion(option.char, keepTrigger: false);
  }
}

/// Draws the emoji suggestions with [StreamEmojiAutocompleteOptions], and
/// the rest as usual.
///
/// This is a verbatim copy of the sample in the docs to ensure it compiles.
Widget emojiAutocompleteView(BuildContext context, StreamAutocompleteViewProps props) {
  return switch (props.suggestions) {
    final StreamAutocompleteValue<Emoji> value when value.hasOptions => StreamEmojiAutocompleteOptions(
      query: value.query.text,
      onEmojiSelected: props.onSelect,
    ),
    _ => DefaultStreamAutocompleteView(props: props),
  };
}
