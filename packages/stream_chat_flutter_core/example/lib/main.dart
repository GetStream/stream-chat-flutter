import 'package:flutter/material.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'composer/pages.dart';

Future<void> main() async {
  /// Create a new instance of [StreamChatClient] passing the apikey obtained
  /// from your project dashboard.
  final client = StreamChatClient('b67pax5b2wdq');

  /// Set the current user. In a production scenario, this should be done using
  /// a backend to generate a user token using our server SDK.
  /// Please see the following for more information:
  /// https://getstream.io/chat/docs/ios_user_setup_and_tokens/
  await client.connectUser(
    User(
      id: 'cool-shadow-7',
      image: 'https://getstream.io/random_png/?id=cool-shadow-7&amp;name=Cool+shadow',
    ),
    '''eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJ1c2VyX2lkIjoiY29vbC1zaGFkb3ctNyJ9.gkOlCRb1qgy4joHPaxFwPOdXcGvSPvp6QY0S4mpRkVo''',
  );

  runApp(StreamExample(client: client));
}

/// Example application using Stream Chat core widgets.
/// Stream Chat Core is a set of Flutter wrappers which provide basic
/// functionality for building Flutter applications using Stream.
///
/// If you'd prefer using pre-made UI widgets for your app, please see our other
/// package, `stream_chat_flutter`.
class StreamExample extends StatelessWidget {
  /// Minimal example using Stream's core Flutter package.
  ///
  /// If you'd prefer using pre-made UI widgets for your app, please see our
  /// other package, `stream_chat_flutter`.
  const StreamExample({super.key, required this.client});

  /// Instance of Stream Client.
  /// Stream's [StreamChatClient] can be used to connect to our servers and
  /// set the default user for the application. Performing these actions
  /// trigger a websocket connection allowing for real-time updates.
  final StreamChatClient client;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Stream Chat Core Example',
    home: const HomeScreen(),
    builder: (context, child) => StreamChatCore(client: client, child: child!),
  );
}

/// Basic layout displaying a list of [Channel]s the user is a part of.
/// This is implemented using a [StreamChannelListController].
///
/// [StreamChannelListController] is a controller that lets you manage a list of
/// channels.
class HomeScreen extends StatefulWidget {
  /// Builds a basic layout displaying a list of [Channel]s the user is a
  /// part of.
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  // Wide windows show the selected channel next to the list.
  static const _twoPaneMinWidth = 840.0;

  Channel? _selected;

  /// Controller used for loading more data and controlling pagination in
  /// [StreamChannelListController].
  late final channelListController = StreamChannelListController(
    client: StreamChatCore.of(context).client,
    filter: .and([
      ChannelFilter.equal(ChannelFilterField.type, 'messaging'),
      ChannelFilter.in_(ChannelFilterField.members, [StreamChatCore.of(context).currentUser!.id]),
    ]),
  );

  @override
  void initState() {
    channelListController.doInitialLoad();
    super.initState();
  }

  @override
  void dispose() {
    channelListController.dispose();
    super.dispose();
  }

  void _open(Channel channel, {required bool twoPane}) {
    if (twoPane) return setState(() => _selected = channel);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => StreamChannel(
          channel: channel,
          child: ChannelPage(channel: channel),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final twoPane = constraints.maxWidth >= _twoPaneMinWidth;
        final list = _buildList(twoPane: twoPane);
        if (!twoPane) return list;

        final selected = _selected;
        return Row(
          children: [
            SizedBox(width: 360, child: list),
            const VerticalDivider(width: 1),
            Expanded(
              child: selected == null
                  ? const Scaffold(body: Center(child: Text('Pick a channel')))
                  // Keyed by channel, so switching disposes the old page's
                  // composer (saving its draft) and builds a new one for the
                  // next channel (restoring its draft). A composer is never
                  // reused across channels.
                  : StreamChannel(
                      key: ValueKey(selected.cid),
                      channel: selected,
                      child: ChannelPage(channel: selected),
                    ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildList({required bool twoPane}) => Scaffold(
    appBar: AppBar(title: const Text('Channels'), actions: const [HooksSwitch()]),
    floatingActionButton: FloatingActionButton.extended(
      key: const Key('new-chat'),
      onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const NewChatPage())),
      icon: const Icon(Icons.edit),
      label: const Text('New chat'),
    ),
    body: PagedValueListenableBuilder<int, Channel>(
      valueListenable: channelListController,
      builder: (context, value, child) {
        return value.when(
          (channels, nextPageKey, error) => LazyLoadScrollView(
            onEndOfPage: () async {
              if (nextPageKey != null) {
                channelListController.loadMore(nextPageKey);
              }
            },
            child: ListView.builder(
              /// We're using the channels length when there are no more
              /// pages to load and there are no errors with pagination.
              /// In case we need to show a loading indicator or and error
              /// tile we're increasing the count by 1.
              itemCount: (nextPageKey != null || error != null) ? channels.length + 1 : channels.length,
              itemBuilder: (BuildContext context, int index) {
                if (index == channels.length) {
                  if (error != null) {
                    return TextButton(
                      onPressed: () {
                        channelListController.retry();
                      },
                      child: Text(error.message),
                    );
                  }
                  return const CircularProgressIndicator();
                }

                final _item = channels[index];
                return ListTile(
                  title: Text(_item.name ?? ''),
                  subtitle: StreamBuilder<Message?>(
                    stream: _item.state!.lastMessageStream,
                    initialData: _item.state!.lastMessage,
                    builder: (context, snapshot) {
                      if (snapshot.hasData) {
                        return Text(snapshot.data!.text ?? '', maxLines: 1);
                      }

                      return const SizedBox();
                    },
                  ),
                  selected: twoPane && _item.cid == _selected?.cid,
                  onTap: () => _open(_item, twoPane: twoPane),
                );
              },
            ),
          ),
          loading: () => const Center(
            child: SizedBox(
              height: 100,
              width: 100,
              child: CircularProgressIndicator(),
            ),
          ),
          error: (e) => Center(
            child: Text(
              'Oh no, something went wrong. '
              'Please check your config. $e',
            ),
          ),
        );
      },
    ),
  );
}
