import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../src/golden_theme.dart';
import '../src/mocks.dart';
import '../src/sample_users.dart';

const _waveform = <double>[
  0.1, 0.3, 0.5, 0.7, 0.9, 0.7, 0.5, 0.3, 0.1, 0.2, 0.4, 0.6, //
  0.8, 0.6, 0.4, 0.2, 0.5, 0.8, 0.6, 0.3, 0.1, 0.4, 0.7, 0.9,
  0.6, 0.3, 0.1, 0.4, 0.7, 0.5, 0.2, 0.6, 0.8, 0.4, 0.2,
];

const _shortTranscript = AttachmentTranscript(
  status: TranscriptStatus.completed,
  text: 'Running ten minutes late, grab us a table by the window.',
  languages: [TranscriptLanguage(code: 'en')],
);

const _longTranscript = AttachmentTranscript(
  status: TranscriptStatus.completed,
  text:
      'Quick update on the launch. Design signed off on the new onboarding '
      'screens this morning, so we can start building them today. The API '
      'changes for the profile page are merged and deployed to staging, and '
      'QA will run the full regression pass tomorrow. The only open item is '
      'the copy for the empty states, which marketing promised by Thursday. '
      'If that slips, we ship with the current text and update it in the '
      'next release. Let me know if you see anything blocking.',
  languages: [TranscriptLanguage(code: 'en')],
);

const _customAttachmentTheme = StreamVoiceRecordingAttachmentThemeData(
  transcriptStyle: StreamVoiceTranscriptStyle(
    headerTextStyle: TextStyle(
      color: Colors.deepPurple,
      fontWeight: FontWeight.w600,
    ),
    textStyle: TextStyle(fontStyle: FontStyle.italic),
  ),
);

Message _voiceNote({
  required String id,
  required DateTime createdAt,
  AttachmentTranscript? transcript,
}) {
  return Message(
    id: id,
    user: noahSmith,
    state: MessageState.sent,
    createdAt: createdAt,
    attachments: [
      Attachment(
        type: AttachmentType.voiceRecording,
        assetUrl: 'https://example.com/$id.m4a',
        uploadState: const UploadState.success(),
        extraData: const {'duration': 12.0, 'waveform_data': _waveform},
        voiceTranscript: transcript,
      ),
    ],
  );
}

// A one-to-one channel with Noah where the current user can ask for
// transcripts.
MockChannel _setupDirectChannel(MockClient client, List<Message> messages) {
  final clientState = MockClientState();
  final channel = MockChannel(
    type: 'messaging',
    id: 'noah',
    ownCapabilities: const [
      ChannelCapability.sendMessage,
      ChannelCapability.transcribeVoiceMessage,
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

  final model = ChannelModel(type: 'messaging', id: 'noah');
  when(() => channelState.channelState).thenReturn(
    ChannelState(channel: model, messages: messages),
  );

  return channel;
}

Widget _buildConversation(
  List<Message> messages, {
  StreamChatThemeData? themeData,
  StreamChatConfigurationData? configData,
}) {
  final client = MockClient();
  final channel = _setupDirectChannel(client, messages);

  return StreamChat(
    client: client,
    themeData: themeData,
    configData: configData,
    connectivityStream: Stream.value([ConnectivityResult.mobile]),
    child: StreamChannel(
      showLoading: false,
      channel: channel,
      child: const Scaffold(body: StreamMessageListView()),
    ),
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  docsGoldenTest(
    'voice transcript transcribe link',
    fileName: 'voice_transcript_transcribe',
    constraints: const BoxConstraints.tightFor(width: 375, height: 200),
    builder: () => _buildConversation([
      _voiceNote(id: 'voice-note', createdAt: DateTime(2024, 6, 1, 10, 0)),
    ]),
  );

  docsGoldenTest(
    'voice transcript states',
    fileName: 'voice_transcript_states',
    constraints: const BoxConstraints.tightFor(width: 375, height: 470),
    builder: () => _buildConversation([
      _voiceNote(
        id: 'transcribed',
        createdAt: DateTime(2024, 6, 1, 10, 0),
        transcript: _shortTranscript,
      ),
      _voiceNote(
        id: 'no-speech',
        createdAt: DateTime(2024, 6, 1, 10, 5),
        transcript: const AttachmentTranscript(
          status: TranscriptStatus.completed,
          text: '',
        ),
      ),
      _voiceNote(
        id: 'unavailable',
        createdAt: DateTime(2024, 6, 1, 10, 10),
        transcript: const AttachmentTranscript(
          status: TranscriptStatus.failed,
          error: TranscriptError.unavailable,
        ),
      ),
    ]),
  );

  docsGoldenTest(
    'voice transcript cut long text',
    fileName: 'voice_transcript_long',
    constraints: const BoxConstraints.tightFor(width: 375, height: 380),
    builder: () => _buildConversation([
      _voiceNote(
        id: 'long',
        createdAt: DateTime(2024, 6, 1, 10, 0),
        transcript: _longTranscript,
      ),
    ]),
  );

  docsGoldenTest(
    'voice transcript full sheet',
    fileName: 'voice_transcript_sheet',
    constraints: const BoxConstraints.tightFor(width: 375, height: 667),
    whilePerforming: (tester) async {
      await tester.tap(find.text('View full transcript'));
      await tester.pumpAndSettle();
      return null;
    },
    builder: () => _buildConversation([
      _voiceNote(
        id: 'long',
        createdAt: DateTime(2024, 6, 1, 10, 0),
        transcript: _longTranscript,
      ),
    ]),
  );

  docsGoldenTest(
    'voice transcript detected languages',
    fileName: 'voice_transcript_languages',
    constraints: const BoxConstraints.tightFor(width: 375, height: 230),
    builder: () => _buildConversation(
      [
        _voiceNote(
          id: 'spanish',
          createdAt: DateTime(2024, 6, 1, 10, 0),
          transcript: const AttachmentTranscript(
            status: TranscriptStatus.completed,
            text:
                'Llego diez minutos tarde, guárdanos una mesa junto a la '
                'ventana.',
            languages: [TranscriptLanguage(code: 'es')],
          ),
        ),
      ],
      configData: StreamChatConfigurationData(
        voiceTranscript: const StreamVoiceTranscriptConfiguration(
          showLanguages: true,
        ),
      ),
    ),
  );

  docsGoldenTest(
    'voice transcript custom style',
    fileName: 'voice_transcript_custom_style',
    constraints: const BoxConstraints.tightFor(width: 375, height: 220),
    builder: () => _buildConversation(
      [
        _voiceNote(
          id: 'styled',
          createdAt: DateTime(2024, 6, 1, 10, 0),
          transcript: _shortTranscript,
        ),
      ],
      themeData: StreamChatThemeData(
        voiceRecordingAttachmentTheme: _customAttachmentTheme,
      ),
    ),
  );
}
