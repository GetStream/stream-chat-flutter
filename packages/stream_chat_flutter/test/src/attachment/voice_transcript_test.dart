import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../mocks.dart';

void main() {
  testWidgets('shows a transcript under its header', (tester) async {
    await tester.pumpWidget(_wrap(_transcript(text: 'See you at noon')));

    expect(find.text('Transcript'), findsOneWidget);
    expect(find.text('See you at noon'), findsOneWidget);
    expect(find.text('View full transcript'), findsNothing);
  });

  testWidgets('cuts a long transcript after its last whole word', (tester) async {
    await tester.pumpWidget(_wrap(_transcript(text: 'See you at noon', characterLimit: 9)));

    expect(find.text('See you…'), findsOneWidget);
  });

  testWidgets('cuts a transcript without spaces at the limit', (tester) async {
    await tester.pumpWidget(_wrap(_transcript(text: '明日の正午に会いましょう', characterLimit: 5)));

    expect(find.text('明日の正午…'), findsOneWidget);
  });

  testWidgets('never splits a character made of several code points', (tester) async {
    await tester.pumpWidget(_wrap(_transcript(text: '👋🏽👋🏽👋🏽', characterLimit: 2)));

    expect(find.text('👋🏽👋🏽…'), findsOneWidget);
  });

  testWidgets('opens a cut transcript in full in a sheet', (tester) async {
    final text = List.filled(120, 'word').join(' ');
    await tester.pumpWidget(_wrap(_transcript(text: text)));

    await tester.tap(find.text('View full transcript'));
    await tester.pumpAndSettle();

    expect(find.text(text), findsOneWidget);
  });

  testWidgets('shows a transcript that is on its way as transcribing', (tester) async {
    const pending = AttachmentTranscript(status: TranscriptStatus.pending);
    await tester.pumpWidget(_wrap(const StreamVoiceTranscript(transcript: pending)));

    expect(find.text('Transcribing…'), findsOneWidget);
  });

  testWidgets('shows a failed transcript as unavailable', (tester) async {
    const failed = AttachmentTranscript(status: TranscriptStatus.failed, error: TranscriptError.tooLarge);
    await tester.pumpWidget(_wrap(const StreamVoiceTranscript(transcript: failed)));

    expect(find.text('Transcript unavailable'), findsOneWidget);
  });

  testWidgets('shows a recording without speech as such', (tester) async {
    const noSpeech = AttachmentTranscript(status: TranscriptStatus.completed);
    await tester.pumpWidget(_wrap(const StreamVoiceTranscript(transcript: noSpeech)));

    expect(find.text('No speech detected'), findsOneWidget);
  });

  testWidgets('shows nothing for a stage it does not know yet', (tester) async {
    const unknown = AttachmentTranscript(status: TranscriptStatus('queued'));
    await tester.pumpWidget(_wrap(const StreamVoiceTranscript(transcript: unknown)));

    final content = find.descendant(of: find.byType(StreamVoiceTranscript), matching: find.byType(Text));
    expect(content, findsNothing);
  });

  testWidgets('lists the detected languages when asked to', (tester) async {
    await tester.pumpWidget(
      _wrap(_transcript(text: 'Hola', languages: ['es', 'en'], showLanguages: true)),
    );

    expect(find.text('Transcribed in Spanish, English'), findsOneWidget);
  });

  testWidgets('lists the languages above the link to the full transcript', (tester) async {
    await tester.pumpWidget(
      _wrap(_transcript(text: 'See you at noon', languages: ['en'], showLanguages: true, characterLimit: 9)),
    );

    final languages = tester.getTopLeft(find.text('Transcribed in English'));
    final link = tester.getTopLeft(find.text('View full transcript'));
    expect(languages.dy, lessThan(link.dy));
  });
}

Widget _transcript({
  required String text,
  List<String> languages = const [],
  bool showLanguages = false,
  int characterLimit = StreamVoiceTranscript.defaultCharacterLimit,
}) {
  return StreamVoiceTranscript(
    transcript: AttachmentTranscript(
      status: TranscriptStatus.completed,
      text: text,
      languages: [for (final code in languages) TranscriptLanguage(code: code)],
    ),
    showLanguages: showLanguages,
    characterLimit: characterLimit,
  );
}

Widget _wrap(Widget child) {
  return MaterialApp(
    home: StreamChat(
      client: MockClient(),
      connectivityStream: Stream.value(const [ConnectivityResult.mobile]),
      child: Scaffold(body: SingleChildScrollView(child: child)),
    ),
  );
}
