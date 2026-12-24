import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

MockClient searchClient(Future<SearchAllResponse> Function(SearchAllQuery query) answer) {
  final client = MockClient();
  final clientState = client.state;
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'me', name: 'Me'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'me', name: 'Me')));
  when(() => client.searchAll(any(), cancelToken: any(named: 'cancelToken'))).thenAnswer(
    (invocation) => answer(invocation.positionalArguments.single as SearchAllQuery),
  );
  final channel = MockChannel();
  when(() => client.channel(any(), id: any(named: 'id'))).thenReturn(channel);
  return client;
}

Widget searchView(
  MockClient client, {
  StreamUnifiedSearchOptions options = const StreamUnifiedSearchOptions(),
  StreamUnifiedSearchChannelTapCallback? onChannelTap,
  StreamUnifiedSearchMessageTapCallback? onMessageTap,
  StreamUnifiedSearchUserTapCallback? onUserTap,
  StreamUnifiedSearchSeeAllTapCallback? onSeeAllTap,
}) {
  return SearchControllerHost(
    client: client,
    options: options,
    builder: (controller) => StreamUnifiedSearchView(
      controller: controller,
      onChannelTap: onChannelTap,
      onMessageTap: onMessageTap,
      onUserTap: onUserTap,
      onSeeAllTap: onSeeAllTap,
    ),
  );
}

// Puts [child] in an app whose every screen has [client] and [builders], as
// the screens pushed from it need.
Widget wrapSearch(
  MockClient client,
  Widget child, {
  Iterable<StreamComponentBuilderExtension<Object>>? builders,
}) {
  return MaterialApp(
    builder: (context, app) => StreamChat(
      client: client,
      componentBuilders: switch (builders) {
        final builders? => StreamComponentBuilders(extensions: builders),
        null => null,
      },
      child: app,
    ),
    home: Scaffold(body: child),
  );
}

Future<void> search(
  WidgetTester tester,
  String text,
) async {
  await tester.enterText(find.byType(TextField), text);
  await tester.pump(const Duration(milliseconds: 500));
  await tester.pump();
}

ChannelState channelResult(
  String id,
  String name,
) {
  return ChannelState(
    channel: ChannelModel(type: 'messaging', id: id, extraData: {'name': name}, memberCount: 3),
  );
}

GetMessageResponse messageResult(String text) {
  return GetMessageResponse()
    ..message = Message(
      id: 'message-$text',
      text: text,
      user: User(id: 'mateo', name: 'Mateo'),
    )
    ..channel = ChannelModel(type: 'messaging', id: 'general', extraData: const {'name': 'General'});
}

// Owns the search controller, like a screen that shows the view does.
class SearchControllerHost extends StatefulWidget {
  const SearchControllerHost({
    super.key,
    required this.client,
    required this.options,
    required this.builder,
  });

  final MockClient client;
  final StreamUnifiedSearchOptions options;
  final Widget Function(StreamUnifiedSearchController controller) builder;

  @override
  State<SearchControllerHost> createState() => _SearchControllerHostState();
}

class _SearchControllerHostState extends State<SearchControllerHost> {
  late final _controller = StreamUnifiedSearchController(client: widget.client, options: widget.options);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(_controller);
}
