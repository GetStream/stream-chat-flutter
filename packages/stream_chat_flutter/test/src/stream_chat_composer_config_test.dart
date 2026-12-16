import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'fakes.dart';
import 'mocks.dart';

void main() {
  testWidgets('StreamChat provides the messageComposer it is given to the tree', (tester) async {
    final messageComposer = StreamMessageComposerConfig(
      draftsEnabled: false,
      linkPreviews: null,
      fileStore: FakeFileStore(),
    );
    StreamMessageComposerConfig? provided;

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChat(
          client: MockClient(),
          configData: StreamChatConfigurationData(messageComposer: messageComposer),
          child: Builder(
            builder: (context) {
              provided = StreamChatConfiguration.of(context).messageComposer;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    expect(provided, same(messageComposer));
  });

  test('StreamChatConfigurationData gives a messageComposer without a file store one that copies files', () {
    final configData = StreamChatConfigurationData(messageComposer: const StreamMessageComposerConfig());

    expect(configData.messageComposer.fileStore, isNotNull);
  });

  test('StreamChatConfigurationData keeps the file store of the messageComposer it is given', () {
    final fileStore = FakeFileStore();

    final configData = StreamChatConfigurationData(messageComposer: StreamMessageComposerConfig(fileStore: fileStore));

    expect(configData.messageComposer.fileStore, same(fileStore));
  });
}
