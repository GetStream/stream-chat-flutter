import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../composer_controller.dart';

void main() {
  test('MessageInputPlaceholder.resolve carries the command the message runs', () {
    final controller = mockComposerController();
    final giphy = Command(name: 'giphy');
    controller.setCommand(giphy);

    final placeholder = MessageInputPlaceholder.resolve(controller);

    expect(placeholder, isA<CommandPlaceholder>().having((it) => it.command, 'command', same(giphy)));
  });

  test('MessageInputPlaceholder.resolve lets a builder match on what the command is', () {
    final controller = mockComposerController()..setCommand(Command(name: 'ban', set: CommandSet.moderation));

    final isModeration = switch (MessageInputPlaceholder.resolve(controller)) {
      CommandPlaceholder(command: Command(set: CommandSet.moderation)) => true,
      _ => false,
    };

    expect(isModeration, isTrue);
  });
}
