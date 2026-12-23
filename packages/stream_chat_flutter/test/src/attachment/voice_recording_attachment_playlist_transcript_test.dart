import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

final _currentUser = OwnUser(id: 'me', name: 'Luke Skywalker');

void main() {
  setUpAll(() => registerFallbackValue(Message()));

  testWidgets('asks for a transcript when Transcribe is tapped', (tester) async {
    final channel = _channel();
    final message = _voiceMessage();
    await tester.pumpWidget(_wrap(channel, _playlist(message)));
    await tester.pump();

    await tester.tap(find.text('Transcribe'));
    await tester.pump();

    verify(() => channel.transcribeMessage(message)).called(1);
  });

  testWidgets('announces the Transcribe link as a button', (tester) async {
    final handle = tester.ensureSemantics();
    await tester.pumpWidget(_wrap(_channel(), _playlist(_voiceMessage())));
    await tester.pump();

    expect(
      tester.getSemantics(find.text('Transcribe')),
      matchesSemantics(label: 'Transcribe', isButton: true, hasTapAction: true),
    );
    handle.dispose();
  });

  testWidgets('does not offer to transcribe in a channel that has not loaded', (tester) async {
    final channel = _channel();
    when(() => channel.state).thenReturn(null);
    await tester.pumpWidget(_wrap(channel, _playlist(_voiceMessage())));
    await tester.pump();

    expect(find.text('Transcribe'), findsNothing);
  });

  testWidgets('offers to transcribe a recording without one in a channel that transcribes on its own', (tester) async {
    final channel = _channel(config: ChannelConfig(voiceTranscription: true));
    await tester.pumpWidget(_wrap(channel, _playlist(_voiceMessage())));
    await tester.pump();

    expect(find.text('Transcribe'), findsOneWidget);
  });

  testWidgets('does not offer to transcribe without the capability', (tester) async {
    final channel = _channel(ownCapabilities: const []);
    await tester.pumpWidget(_wrap(channel, _playlist(_voiceMessage())));
    await tester.pump();

    expect(find.text('Transcribe'), findsNothing);
  });

  testWidgets('does not offer to transcribe a message that is still sending', (tester) async {
    final message = _voiceMessage().copyWith(state: MessageState.sending());
    await tester.pumpWidget(_wrap(_channel(), _playlist(message)));
    await tester.pump();

    expect(find.text('Transcribe'), findsNothing);
  });

  testWidgets('tells the user when asking for a transcript fails', (tester) async {
    final channel = _channel();
    when(
      () => channel.transcribeMessage(any()),
    ).thenAnswer(
      (_) async => const Result.failure(
        StreamApiException(
          code: StreamErrorCode.internalError,
          message: 'internal error',
          statusCode: 500,
        ),
      ),
    );
    await tester.pumpWidget(_wrap(channel, _playlist(_voiceMessage())));
    await tester.pump();

    await tester.tap(find.text('Transcribe'));
    await tester.pumpAndSettle();

    expect(find.text("Couldn't transcribe the voice message"), findsOneWidget);
  });

  testWidgets('shows the transcript of a transcribed recording', (tester) async {
    final message = _voiceMessage(
      transcript: const AttachmentTranscript(status: .completed, text: 'See you at noon'),
    );
    await tester.pumpWidget(_wrap(_channel(), _playlist(message)));
    await tester.pump();

    expect(find.text('See you at noon'), findsOneWidget);
    expect(find.text('Transcribe'), findsNothing);
  });

  testWidgets('shows a transcript that arrives after the recording is shown', (tester) async {
    final channel = _channel();
    await tester.pumpWidget(_wrap(channel, _playlist(_voiceMessage())));
    await tester.pump();

    final transcribed = _voiceMessage(
      transcript: const AttachmentTranscript(status: .completed, text: 'See you at noon'),
    );
    await tester.pumpWidget(_wrap(channel, _playlist(transcribed)));
    await tester.pump();

    expect(find.text('See you at noon'), findsOneWidget);
  });

  group('with the voice transcript configuration', () {
    const transcript = AttachmentTranscript(
      status: .completed,
      text: 'See you at noon',
      languages: [TranscriptLanguage(code: 'es')],
    );

    testWidgets('cuts a transcript at the configured character limit', (tester) async {
      final configData = StreamChatConfigurationData(
        voiceTranscript: const StreamVoiceTranscriptConfiguration(characterLimit: 9),
      );
      final body = _playlist(_voiceMessage(transcript: transcript));
      await tester.pumpWidget(_wrap(_channel(), body, configData: configData));
      await tester.pump();

      expect(find.text('See you…'), findsOneWidget);
    });

    testWidgets('lists the detected languages when configured to', (tester) async {
      final configData = StreamChatConfigurationData(
        voiceTranscript: const StreamVoiceTranscriptConfiguration(showLanguages: true),
      );
      final body = _playlist(_voiceMessage(transcript: transcript));
      await tester.pumpWidget(_wrap(_channel(), body, configData: configData));
      await tester.pump();

      expect(find.text('Transcribed in Spanish'), findsOneWidget);
    });
  });
}

Widget _playlist(Message message) {
  return StreamVoiceRecordingAttachmentPlaylist(
    message: message,
    voiceRecordings: message.attachments,
  );
}

Message _voiceMessage({AttachmentTranscript? transcript}) {
  return Message(
    id: 'voice-note',
    createdAt: DateTime(2026, 12, 2, 9),
    user: User(id: 'han', name: 'Han Solo'),
    state: .sent,
    attachments: [
      Attachment(
        id: 'voice',
        type: AttachmentType.voiceRecording,
        assetUrl: 'https://cdn.example.com/voice.m4a',
        uploadState: const .success(),
        voiceTranscript: transcript,
        custom: {
          'duration': 4,
          'waveform_data': List.filled(50, 0.5),
        },
      ),
    ],
  );
}

MockChannel _channel({
  ChannelConfig? config,
  List<ChannelCapability> ownCapabilities = const [.transcribeVoiceMessage],
}) {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = MockChannel(ownCapabilities: ownCapabilities);

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(_currentUser);
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(_currentUser));
  when(() => channel.client).thenReturn(client);
  when(() => channel.config).thenReturn(config);
  final channelState = MockChannelState();
  when(() => channel.state).thenReturn(channelState);
  when(() => channel.transcribeMessage(any())).thenAnswer(
    (invocation) async => Result.success(
      TranscribeMessageResponse(
        duration: '0.01ms',
        message: invocation.positionalArguments.single as Message,
      ),
    ),
  );
  return channel;
}

Widget _wrap(
  MockChannel channel,
  Widget body, {
  StreamChatConfigurationData? configData,
}) {
  return MaterialApp(
    home: StreamChat(
      client: channel.client,
      configData: configData,
      connectivityStream: Stream.value(const [ConnectivityResult.mobile]),
      child: StreamChannel(
        channel: channel,
        child: Scaffold(body: SingleChildScrollView(child: body)),
      ),
    ),
  );
}
