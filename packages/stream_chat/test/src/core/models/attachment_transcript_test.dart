import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('AttachmentTranscript.isFailure is false for a pending transcript', () {
    const transcript = AttachmentTranscript(status: .pending);

    expect(transcript.isFailure, isFalse);
  });

  test('AttachmentTranscript.isFailure is false for a completed transcript', () {
    const transcript = AttachmentTranscript(status: .completed, text: 'Hi');

    expect(transcript.isFailure, isFalse);
  });

  test('AttachmentTranscript.isFailure is true for a failed transcript without an error', () {
    const transcript = AttachmentTranscript(status: .failed);

    expect(transcript.isFailure, isTrue);
  });

  test('AttachmentTranscript.isFailure is true for a transcript in an unknown stage with an error', () {
    const transcript = AttachmentTranscript(status: TranscriptStatus('queued'), error: .unavailable);

    expect(transcript.isFailure, isTrue);
  });

  test('AttachmentTranscript.hasNoSpeech is true for a completed transcript without text', () {
    const transcript = AttachmentTranscript(status: .completed);

    expect(transcript.hasNoSpeech, isTrue);
  });

  test('AttachmentTranscript.hasNoSpeech is true for a completed transcript with blank text', () {
    const transcript = AttachmentTranscript(status: .completed, text: '  ');

    expect(transcript.hasNoSpeech, isTrue);
  });

  test('AttachmentTranscript.hasNoSpeech is false for a completed transcript with text', () {
    const transcript = AttachmentTranscript(status: .completed, text: 'Hi');

    expect(transcript.hasNoSpeech, isFalse);
  });

  test('AttachmentTranscript.hasNoSpeech is false for a pending transcript', () {
    const transcript = AttachmentTranscript(status: .pending);

    expect(transcript.hasNoSpeech, isFalse);
  });
}
