import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('reads a transcript without a status as completed', () {
    final transcript = AttachmentTranscript.fromJson(const {'text': 'Hi'});

    expect(transcript.status, TranscriptStatus.completed);
  });

  test('reads a transcript without a status but with an error as failed', () {
    final transcript = AttachmentTranscript.fromJson(const {'error': 'too_large'});

    expect(transcript.status, TranscriptStatus.failed);
  });

  test('writes the status it read', () {
    final transcript = AttachmentTranscript.fromJson(const {'text': 'Hi'});

    expect(transcript.toJson(), containsPair('status', 'completed'));
  });

  test('a pending transcript is not a failure', () {
    const transcript = AttachmentTranscript(status: .pending);

    expect(transcript.isFailure, isFalse);
  });

  test('a completed transcript is not a failure', () {
    const transcript = AttachmentTranscript(status: .completed, text: 'Hi');

    expect(transcript.isFailure, isFalse);
  });

  test('a failed transcript without an error is a failure', () {
    const transcript = AttachmentTranscript(status: .failed);

    expect(transcript.isFailure, isTrue);
  });

  test('a transcript in an unknown stage with an error is a failure', () {
    const transcript = AttachmentTranscript(status: TranscriptStatus('queued'), error: .unavailable);

    expect(transcript.isFailure, isTrue);
  });

  test('a completed transcript without text has no speech', () {
    const transcript = AttachmentTranscript(status: .completed);

    expect(transcript.hasNoSpeech, isTrue);
  });

  test('a completed transcript with blank text has no speech', () {
    const transcript = AttachmentTranscript(status: .completed, text: '  ');

    expect(transcript.hasNoSpeech, isTrue);
  });

  test('a completed transcript with text has speech', () {
    const transcript = AttachmentTranscript(status: .completed, text: 'Hi');

    expect(transcript.hasNoSpeech, isFalse);
  });

  test('a pending transcript is not counted as having no speech', () {
    const transcript = AttachmentTranscript(status: .pending);

    expect(transcript.hasNoSpeech, isFalse);
  });
}
