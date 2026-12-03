import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import 'fakes.dart';
import 'mocks.dart';

void main() {
  testWidgets('StreamChat provides the composerConfig it is given to the tree', (tester) async {
    final composerConfig = StreamMessageComposerConfig(
      draftsEnabled: false,
      linkPreviews: null,
      fileStore: FakeFileStore(),
    );
    StreamMessageComposerConfig? provided;

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChat(
          client: MockClient(),
          configData: StreamChatConfigurationData(composerConfig: composerConfig),
          child: Builder(
            builder: (context) {
              provided = StreamChatConfiguration.of(context).composerConfig;
              return const SizedBox();
            },
          ),
        ),
      ),
    );

    expect(provided, same(composerConfig));
  });

  test('StreamChatConfigurationData gives a composerConfig without a file store one that copies files', () {
    final configData = StreamChatConfigurationData(composerConfig: const StreamMessageComposerConfig());

    expect(configData.composerConfig.fileStore, isNotNull);
  });

  test('StreamChatConfigurationData keeps the file store of the composerConfig it is given', () {
    final fileStore = FakeFileStore();

    final configData = StreamChatConfigurationData(composerConfig: StreamMessageComposerConfig(fileStore: fileStore));

    expect(configData.composerConfig.fileStore, same(fileStore));
  });
}
