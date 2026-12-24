// ignore_for_file: public_member_api_docs

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:responsive_builder/responsive_builder.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

import 'debug/channel_page.dart';
import 'emoji_suggestions.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  /// Create a new instance of [StreamChatClient] passing the apikey obtained
  /// from your project dashboard.
  final client = StreamChatClient(
    's2dxdhpxd94g',
    logConfig: const StreamLogConfig(priority: StreamLogPriority.none),
  );

  /// Set the current user and connect the websocket. In a production
  /// scenario, this should be done using a backend to generate a user token
  /// using our server SDK.
  ///
  /// Please see the following for more information:
  /// https://getstream.io/chat/docs/ios_user_setup_and_tokens/
  await client.connectUser(
    User(id: 'super-band-9'),
    '''eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoic3VwZXItYmFuZC05In0.0L6lGoeLwkz0aZRUcpZKsvaXtNEDHBcezVTZ0oPq40A''',
  );

  runApp(
    MyApp(client: client),
  );
}

/// Example application using Stream Chat Flutter widgets.
///
/// Stream Chat Flutter is a set of Flutter widgets which provide full chat
/// functionalities for building Flutter applications using Stream. If you'd
/// prefer using minimal wrapper widgets for your app, please see our other
/// package, `stream_chat_flutter_core`.
class MyApp extends StatelessWidget {
  /// Example using Stream's Flutter package.
  ///
  /// If you'd prefer using minimal wrapper widgets for your app, please see
  /// our other package, `stream_chat_flutter_core`.
  const MyApp({
    super.key,
    required this.client,
  });

  /// Instance of Stream Client.
  ///
  /// Stream's [StreamChatClient] can be used to connect to our servers and
  /// set the default user for the application. Performing these actions
  /// trigger a websocket connection allowing for real-time updates.
  final StreamChatClient client;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      // themeMode: ThemeMode.dark,
      supportedLocales: const [
        Locale('en'),
        Locale('hi'),
        Locale('fr'),
        Locale('it'),
        Locale('es'),
      ],
      localizationsDelegates: GlobalStreamChatLocalizations.delegates,
      builder: (context, widget) => StreamChat(
        client: client,
        // Every composer suggests emoji after `:` too.
        configData: StreamChatConfigurationData(
          messageComposer: const StreamMessageComposerConfig(
            autocompleteTriggers: [
              ...StreamMessageComposerConfig.defaultAutocompleteTriggers,
              EmojiTrigger(),
            ],
          ),
        ),
        componentBuilders: StreamComponentBuilders(
          extensions: streamChatComponentBuilders(
            autocompleteView: (context, props) => switch (props.suggestions) {
              final StreamAutocompleteValue<Emoji> value => EmojiSuggestionList(
                suggestions: value,
                onSelect: props.onSelect,
              ),
              _ => DefaultStreamAutocompleteView(props: props),
            },
          ),
        ),
        child: widget,
      ),
      home: const ResponsiveChat(),
    );
  }
}

class ResponsiveChat extends StatelessWidget {
  const ResponsiveChat({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, sizingInformation) {
        if (sizingInformation.isDesktop || sizingInformation.isTablet) {
          return const SplitView();
        }

        return ChannelListPage(
          onTap: (c) => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StreamChannel(
                channel: c,
                child: ChannelPage(
                  onBackPressed: (context) {
                    Navigator.of(context, rootNavigator: true).pop();
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

class SplitView extends StatefulWidget {
  const SplitView({
    super.key,
  });

  @override
  _SplitViewState createState() => _SplitViewState();
}

class _SplitViewState extends State<SplitView> {
  Channel? selectedChannel;

  @override
  Widget build(BuildContext context) {
    return Flex(
      direction: Axis.horizontal,
      children: <Widget>[
        Flexible(
          child: ChannelListPage(
            onTap: (channel) {
              setState(() {
                selectedChannel = channel;
              });
            },
            selectedChannel: selectedChannel,
          ),
        ),
        Flexible(
          flex: 2,
          child: ClipPath(
            child: Scaffold(
              body: selectedChannel != null
                  ? StreamChannel(
                      key: ValueKey(selectedChannel!.cid),
                      channel: selectedChannel!,
                      child: const ChannelPage(showBackButton: false),
                    )
                  : Center(
                      child: Text(
                        'Pick a channel to show the messages 💬',
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }
}

class ChannelListPage extends StatefulWidget {
  const ChannelListPage({
    super.key,
    this.onTap,
    this.selectedChannel,
  });

  final void Function(Channel)? onTap;
  final Channel? selectedChannel;

  @override
  State<ChannelListPage> createState() => _ChannelListPageState();
}

class _ChannelListPageState extends State<ChannelListPage> {
  late final _listController = StreamChannelListController(
    client: StreamChat.of(context).client,
    filter: .in_(
      ChannelFilterField.members,
      [StreamChat.of(context).currentUser!.id],
    ),
    channelStateSort: [ChannelSort.desc(ChannelSortField.lastMessageAt)],
    limit: 20,
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    body: StreamChannelListView(
      onChannelTap: widget.onTap,
      controller: _listController,
      itemBuilder: (context, channels, index, defaultWidget) {
        return defaultWidget.copyWith(
          selected: channels[index] == widget.selectedChannel,
        );
      },
    ),
  );
}

class ChannelPage extends StatefulWidget {
  const ChannelPage({
    super.key,
    this.showBackButton = true,
    this.onBackPressed,
  });

  final bool showBackButton;
  final void Function(BuildContext)? onBackPressed;

  @override
  State<ChannelPage> createState() => _ChannelPageState();
}

class _ChannelPageState extends State<ChannelPage> {
  StreamMessageComposerController? _composer;
  StreamMessageComposerController get messageComposerController => _composer!;
  final focusNode = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // The composer controller is bound to the channel it writes to.
    final channel = StreamChannel.of(context).channel;
    if (_composer?.channel == channel) return;
    _composer?.dispose();
    _composer = StreamMessageComposerController(
      channel: channel,
      config: StreamChatConfiguration.of(context).messageComposer,
    );
  }

  @override
  Widget build(BuildContext context) {
    // Show the unread count of the other channels on the back button,
    // excluding the currently open one.
    final unreadIndicator = switch (StreamChannel.of(context).channel.cid) {
      final cid? => StreamUnreadIndicator(excludeCid: cid),
      _ => const StreamUnreadIndicator(),
    };

    return Scaffold(
      appBar: StreamChannelHeader(
        leading: switch ((widget.showBackButton, widget.onBackPressed)) {
          (true, final cb?) => StreamBackButton(
            unreadIndicator: unreadIndicator,
            onPressed: () => cb(context),
          ),
          (true, null) => StreamBackButton(unreadIndicator: unreadIndicator),
          _ => const SizedBox(),
        },
        trailing: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return StreamChannel(
                    channel: StreamChannel.of(context).channel,
                    child: const DebugChannelPage(),
                  );
                },
              ),
            );
          },
          child: StreamChannelAvatar(
            size: .lg,
            channel: StreamChannel.of(context).channel,
          ),
        ),
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamMessageListView(
              config: const StreamMessageListViewConfiguration(swipeToReply: true),
              threadBuilder: (_, parent) => ThreadPage(parent: parent!),
              onReplyTap: reply,
            ),
          ),
          StreamMessageComposer(
            enableVoiceRecording: true,
            focusNode: focusNode,
            controller: messageComposerController,
          ),
        ],
      ),
    );
  }

  void reply(Message message) {
    messageComposerController.quote(message);
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    focusNode.dispose();
    _composer?.dispose();
    super.dispose();
  }
}

class ThreadPage extends StatelessWidget {
  const ThreadPage({
    super.key,
    required this.parent,
  });

  final Message parent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: StreamThreadHeader(
        parent: parent,
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: StreamMessageListView(
              parentMessage: parent,
            ),
          ),
          // Messages written here go to the parent's thread.
          StreamMessageComposer(
            enableVoiceRecording: true,
            parentId: parent.id,
          ),
        ],
      ),
    );
  }
}
