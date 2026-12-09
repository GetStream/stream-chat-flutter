import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

Attachment _voiceRecording(Map<String, Object?> transcript) => Attachment.fromJson({
  'type': 'voiceRecording',
  'voice_transcript': transcript,
});

void main() {
  test('Attachment.fromJson reads a transcript with no status as completed', () {
    final attachment = _voiceRecording(const {'text': 'Hi'});

    expect(attachment.voiceTranscript?.status, TranscriptStatus.completed);
  });

  test('Attachment.fromJson reads a transcript with no status but an error as failed', () {
    final attachment = _voiceRecording(const {'error': 'too_large'});

    expect(attachment.voiceTranscript?.status, TranscriptStatus.failed);
  });

  test('Attachment.toJson writes the status it derived for a transcript read without one', () {
    final attachment = _voiceRecording(const {'text': 'Hi'});

    expect(attachment.toJson()['voice_transcript'], containsPair('status', 'completed'));
  });

  test('Attachment.toData stores a transcript under its v1 keys', () {
    final attachment = Attachment(
      id: 'voice',
      type: AttachmentType.voiceRecording,
      voiceTranscript: const AttachmentTranscript(
        status: .failed,
        text: 'Hi',
        languages: [
          TranscriptLanguage(code: 'en'),
          TranscriptLanguage(code: 'de'),
        ],
        error: .tooLarge,
      ),
    );

    expect(attachment.toData()['voice_transcript'], {
      'status': 'failed',
      'text': 'Hi',
      'languages': [
        {'code': 'en'},
        {'code': 'de'},
      ],
      'error': 'too_large',
    });
  });

  test('Attachment.toData stores a pending transcript with empty languages and no text or error', () {
    final attachment = Attachment(
      id: 'voice',
      type: AttachmentType.voiceRecording,
      voiceTranscript: const AttachmentTranscript(status: .pending),
    );

    expect(attachment.toData()['voice_transcript'], {'status': 'pending', 'languages': <Object?>[]});
  });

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
