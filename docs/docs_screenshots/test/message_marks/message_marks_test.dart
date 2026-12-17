import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

import '../src/golden_theme.dart';
import '../src/mocks.dart';
import '../src/sample_users.dart';

const _waveform = <double>[
  0.1, 0.3, 0.5, 0.7, 0.9, 0.7, 0.5, 0.3, 0.1, 0.2, 0.4, 0.6, //
  0.8, 0.6, 0.4, 0.2, 0.5, 0.8, 0.6, 0.3, 0.1, 0.4, 0.7, 0.9,
  0.6, 0.3, 0.1, 0.4, 0.7, 0.5, 0.2, 0.6, 0.8, 0.4, 0.2,
];

Message _voiceRecording({
  required String id,
  required DateTime createdAt,
  int playedBy = 0,
}) {
  return Message(
    id: id,
    user: ownUser,
    state: MessageState.sent,
    createdAt: createdAt,
    attachments: [
      Attachment(
        type: AttachmentType.voiceRecording,
        assetUrl: 'https://example.com/$id.m4a',
        uploadState: const UploadState.success(),
        extraData: const {'duration': 12.0, 'waveform_data': _waveform},
      ),
    ],
    markGroups: {
      if (playedBy > 0)
        MessageMarkType.played: MarkGroup(
          count: playedBy,
          latestBy: [
            MessageMarker(
              userId: noahSmith.id,
              createdAt: createdAt.add(const Duration(minutes: 1)),
            ),
          ],
        ),
    },
  );
}

List<Message> _conversation() {
  return [
    Message(
      id: 'question',
      text: 'Can you walk me through the plan?',
      user: noahSmith,
      createdAt: DateTime(2024, 6, 1, 10, 0),
    ),
    _voiceRecording(
      id: 'played',
      createdAt: DateTime(2024, 6, 1, 10, 2),
      playedBy: 1,
    ),
    _voiceRecording(
      id: 'not-played',
      createdAt: DateTime(2024, 6, 1, 10, 5),
    ),
  ];
}

// Two members, so the mark reads "Played" rather than "Played by 1".
MockChannel _setupDirectChannel(MockClient client, List<Message> messages) {
  final clientState = MockClientState();
  final channel = MockChannel(
    type: 'messaging',
    id: 'noah',
    ownCapabilities: const [
      ChannelCapability.sendMessage,
      ChannelCapability.readEvents,
    ],
  );
  final channelState = MockChannelState();

  setupMockChannel(
    client: client,
    clientState: clientState,
    channel: channel,
    channelState: channelState,
    channelName: noahSmith.name,
    messages: messages,
    members: [
      Member(userId: ownUser.id, user: ownUser),
      Member(userId: noahSmith.id, user: noahSmith),
    ],
  );
  when(() => clientState.currentUser).thenReturn(ownUser);

  final config = ChannelConfig(
    readEvents: true,
    markTypes: const [MessageMarkType.played],
  );
  final model = ChannelModel(type: 'messaging', id: 'noah', config: config);
  when(() => channelState.channelState).thenReturn(
    ChannelState(channel: model, messages: messages),
  );

  final noahRead = [
    Read(
      user: noahSmith,
      lastRead: DateTime(2024, 6, 1, 10, 6),
      lastReadMessageId: 'not-played',
    ),
  ];
  when(() => channelState.read).thenReturn(noahRead);
  when(() => channelState.readStream).thenAnswer((_) => Stream.value(noahRead));

  return channel;
}

Widget _buildConversation(MockClient client) {
  final channel = _setupDirectChannel(client, _conversation());

  return StreamChat(
    client: client,
    connectivityStream: Stream.value([ConnectivityResult.mobile]),
    child: StreamChannel(
      showLoading: false,
      channel: channel,
      child: const Scaffold(body: StreamMessageListView()),
    ),
  );
}

class _HeardLocalizationsDelegate extends LocalizationsDelegate<StreamChatLocalizations> {
  const _HeardLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => locale.languageCode == 'en';

  @override
  Future<StreamChatLocalizations> load(Locale locale) {
    return SynchronousFuture(const _HeardLocalizationsEn());
  }

  @override
  bool shouldReload(_HeardLocalizationsDelegate old) => false;
}

class _HeardLocalizationsEn extends StreamChatLocalizationsEn {
  const _HeardLocalizationsEn();

  @override
  String get messagePlayedLabel => 'Heard';
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  docsGoldenTest(
    'message marks played label',
    fileName: 'message_marks_played',
    constraints: const BoxConstraints.tightFor(width: 375, height: 400),
    builder: () => _buildConversation(MockClient()),
  );

  docsGoldenTest(
    'message marks custom label',
    fileName: 'message_marks_custom_label',
    constraints: const BoxConstraints.tightFor(width: 375, height: 400),
    app: (home) => MaterialApp(
      theme: docsScreenshotsTheme(),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        _HeardLocalizationsDelegate(),
        ...GlobalStreamChatLocalizations.delegates,
      ],
      supportedLocales: const [Locale('en')],
      home: home,
    ),
    builder: () => _buildConversation(MockClient()),
  );
}
