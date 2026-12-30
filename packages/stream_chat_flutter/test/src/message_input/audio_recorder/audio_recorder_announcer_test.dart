import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/src/message_input/audio_recorder/audio_recorder_announcer.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

void main() {
  final paused = RecordStatePaused(
    audioRecording: Attachment(type: AttachmentType.voiceRecording),
  );

  Future<String?> announcement(
    WidgetTester tester, {
    required AudioRecorderState from,
    required AudioRecorderState to,
    bool wasLastCancelled = false,
  }) async {
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    return audioRecorderAnnouncement(
      tester.element(find.byType(SizedBox)),
      previous: from,
      current: to,
      wasLastCancelled: wasLastCancelled,
    );
  }

  testWidgets('announces that a recording paused', (tester) async {
    final message = await announcement(tester, from: const RecordStateRecordingLocked(), to: paused);
    expect(message, 'Recording paused');
  });

  testWidgets('announces that a recording resumed', (tester) async {
    final message = await announcement(tester, from: paused, to: const RecordStateRecordingLocked());
    expect(message, 'Recording resumed');
  });

  testWidgets('announces that a paused recording stopped', (tester) async {
    final stopped = RecordStateStopped(audioRecording: paused.audioRecording);
    final message = await announcement(tester, from: paused, to: stopped);
    expect(message, 'Recording stopped');
  });

  testWidgets('announces that a paused recording was completed', (tester) async {
    final message = await announcement(tester, from: paused, to: const RecordStateIdle());
    expect(message, 'Recording complete');
  });

  testWidgets('announces that a paused recording was canceled', (tester) async {
    final message = await announcement(
      tester,
      from: paused,
      to: const RecordStateIdle(),
      wasLastCancelled: true,
    );
    expect(message, 'Recording cancelled');
  });
}
