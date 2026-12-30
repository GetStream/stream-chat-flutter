import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  final giphy = Command(name: 'giphy', description: 'Post a random gif');

  testWidgets('shows the name and description of the command', (tester) async {
    await _pumpItem(tester, child: StreamCommandItem(option: StreamCommandOption(giphy)));

    expect(find.text('Giphy'), findsOneWidget);
    expect(find.text('Post a random gif'), findsOneWidget);
  });

  testWidgets('dims a command that cannot run', (tester) async {
    final option = StreamCommandOption(giphy, blockedReason: CommandBlockedReason.editing);
    await _pumpItem(tester, child: StreamCommandItem(option: option));

    final opacity = find.ancestor(of: find.text('Giphy'), matching: find.byType(Opacity));
    expect(tester.widget<Opacity>(opacity).opacity, lessThan(1));
  });

  testWidgets('does not dim a command that can run', (tester) async {
    await _pumpItem(tester, child: StreamCommandItem(option: StreamCommandOption(giphy)));

    expect(find.ancestor(of: find.text('Giphy'), matching: find.byType(Opacity)), findsNothing);
  });

  testWidgets('is built by the command item component when one is registered', (tester) async {
    await _pumpItem(
      tester,
      child: StreamCommandItem(option: StreamCommandOption(giphy)),
      componentBuilders: StreamComponentBuilders(
        extensions: streamChatComponentBuilders(
          commandItem: (context, props) => Text('item for ${props.option.command.name}'),
        ),
      ),
    );

    expect(find.text('item for giphy'), findsOneWidget);
  });
}

// Pumps [child] in an app, under [componentBuilders] when given.
Future<void> _pumpItem(
  WidgetTester tester, {
  required Widget child,
  StreamComponentBuilders? componentBuilders,
}) async {
  Widget tree = MaterialApp(
    home: StreamChatTheme(
      data: StreamChatThemeData(),
      child: Scaffold(body: child),
    ),
  );

  if (componentBuilders != null) {
    tree = StreamComponentFactory(builders: componentBuilders, child: tree);
  }

  await tester.pumpWidget(tree);
  await tester.pumpAndSettle();
}
