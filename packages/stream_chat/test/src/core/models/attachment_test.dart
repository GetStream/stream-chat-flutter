import 'package:stream_chat/src/core/models/action.dart';
import 'package:stream_chat/src/core/models/attachment.dart';
import 'package:stream_chat/src/core/models/attachment_file.dart';
import 'package:stream_chat/src/core/models/attachment_transcript.dart';
import 'package:stream_chat/src/core/models/response/og_attachment_response.dart';
import 'package:test/test.dart';

import '../../utils.dart';

void main() {
  group('src/models/attachment', () {
    test('should parse json correctly', () {
      final attachment = Attachment.fromJson(jsonFixture('attachment.json'));
      expect(attachment.type, 'giphy');
      expect(attachment.title, 'awesome');
      expect(
        attachment.titleLink,
        'https://giphy.com/gifs/nrkp3-dance-happy-3o7TKnCdBx5cMg0qti',
      );
      expect(
        attachment.thumbUrl,
        'https://media0.giphy.com/media/3o7TKnCdBx5cMg0qti/giphy.gif',
      );
      expect(attachment.actions, isNotNull);
      expect(attachment.actions, isNotEmpty);
      expect(attachment.actions, hasLength(3));
      expect(attachment.actions![0], isA<Action>());
      expect(attachment.giphy, {
        'original': {'url': 'https://media0.giphy.com/media/3o7TKnCdBx5cMg0qti/giphy.gif'},
      });
      expect(attachment.custom, isEmpty);
    });

    test('should serialize to json correctly', () {
      final channel = Attachment(
        type: 'giphy',
        title: 'soo',
        titleLink: 'https://giphy.com/gifs/nrkp3-dance-happy-3o7TKnCdBx5cMg0qti',
      );

      expect(
        channel.toJson(),
        {
          'type': 'giphy',
          'title': 'soo',
          'title_link': 'https://giphy.com/gifs/nrkp3-dance-happy-3o7TKnCdBx5cMg0qti',
          'actions': [],
        },
      );
    });

    test('fileName, mimeType property and custom data manipulation', () {
      final file = AttachmentFile(size: 3, path: 'myfolder/myfile.txt');
      final attachment = Attachment(file: file);

      expect(attachment.fileSize, 3);
      expect(attachment.mimeType, 'text/plain');
      expect(attachment.toJson(), {'title': 'myfile.txt', 'actions': [], 'file_size': 3, 'mime_type': 'text/plain'});
      expect(Attachment.fromJson(attachment.toJson()).toJson(), {
        'title': 'myfile.txt',
        'actions': [],
        'file_size': 3,
        'mime_type': 'text/plain',
      });

      // Setting the size and mimeType using custom data should work fine
      var newAttachment = Attachment(
        custom: const {
          'file_size': 6,
          'mime_type': 'application/pdf',
        },
      );

      expect(newAttachment.custom['file_size'], 6);
      expect(newAttachment.custom['mime_type'], 'application/pdf');
      expect(newAttachment.fileSize, 6);
      expect(newAttachment.mimeType, 'application/pdf');

      // switching a new file should update size and mimeType
      final fileTwo = AttachmentFile(size: 12, path: 'myfolder/fileTwo.pdf');
      newAttachment = attachment.copyWith(file: fileTwo);

      expect(newAttachment.custom['file_size'], 12);
      expect(newAttachment.custom['mime_type'], 'application/pdf');
      expect(newAttachment.fileSize, 12);
      expect(newAttachment.mimeType, 'application/pdf');

      // if file is available, should override size and mimeType.
      final fileThree = AttachmentFile(size: 9, path: 'myfolder/fileThree.png');
      newAttachment = attachment.copyWith(
        file: fileThree,
        custom: {
          'file_size': 88,
          'mime_type': 'application/pdf',
        },
      );

      expect(newAttachment.custom['file_size'], 9);
      expect(newAttachment.custom['mime_type'], 'image/png');
      expect(newAttachment.fileSize, 9);
      expect(newAttachment.mimeType, 'image/png');
    });

    group('AttachmentType', () {
      test('should work with string equality', () {
        expect(AttachmentType.image == 'image', isTrue);
        expect(AttachmentType.file == 'file', isTrue);
        expect(AttachmentType.giphy == 'giphy', isTrue);
        expect(AttachmentType.video == 'video', isTrue);
        expect(AttachmentType.audio == 'audio', isTrue);
        expect(AttachmentType.voiceRecording == 'voiceRecording', isTrue);
        expect(AttachmentType.urlPreview == 'url_preview', isTrue);
      });

      test('should create from string correctly', () {
        expect(AttachmentType.fromJson('image'), AttachmentType.image);
        expect(AttachmentType.fromJson('file'), AttachmentType.file);
        expect(AttachmentType.fromJson('new'), const AttachmentType('new'));
      });

      test('should work in switch statements', () {
        const type = AttachmentType.image;

        final result = switch (type) {
          AttachmentType.image => 'image',
          AttachmentType.file => 'file',
          _ => 'other',
        };

        expect(result, 'image');
      });
    });

    group('AttachmentTypeHelper', () {
      test('should identify attachment types correctly', () {
        final imageAttachment = Attachment(type: 'image');
        expect(imageAttachment.isImage, isTrue);
        expect(imageAttachment.isFile, isFalse);

        final fileAttachment = Attachment(type: 'file');
        expect(fileAttachment.isFile, isTrue);
        expect(fileAttachment.isImage, isFalse);

        final giphyAttachment = Attachment(type: 'giphy');
        expect(giphyAttachment.isGiphy, isTrue);

        final videoAttachment = Attachment(type: 'video');
        expect(videoAttachment.isVideo, isTrue);

        final audioAttachment = Attachment(type: 'audio');
        expect(audioAttachment.isAudio, isTrue);

        final voiceAttachment = Attachment(type: 'voiceRecording');
        expect(voiceAttachment.isVoiceRecording, isTrue);

        // Test URL preview detection
        final urlAttachment = Attachment(
          type: 'url_preview',
          titleLink: 'https://example.com',
        );
        expect(urlAttachment.isUrlPreview, isTrue);

        // Test automatic URL preview detection
        final autoUrlAttachment = Attachment(
          ogScrapeUrl: 'https://example.com',
          titleLink: 'https://example.com',
        );
        expect(autoUrlAttachment.isUrlPreview, isTrue);
      });

      test('reports a scraped image without a title link as a url preview', () {
        final scrapedImageAttachment = Attachment(
          type: 'image',
          ogScrapeUrl: 'https://images.example.com/photo.jpg',
          imageUrl: 'https://images.example.com/photo.jpg',
        );

        expect(scrapedImageAttachment.type, AttachmentType.urlPreview);
      });

      test('serializes the original type of a scraped attachment', () {
        final scrapedVideoAttachment = Attachment(
          type: 'video',
          ogScrapeUrl: 'https://youtube.com/watch?v=xOX7MsrbaPY',
          titleLink: 'https://www.youtube.com/watch?v=xOX7MsrbaPY',
        );

        expect(scrapedVideoAttachment.toJson()['type'], 'video');
      });

      test('keeps the original type of a scraped attachment when copied', () {
        final scrapedImageAttachment = Attachment(
          type: 'image',
          ogScrapeUrl: 'https://images.example.com/photo.jpg',
        );

        final copy = scrapedImageAttachment.copyWith(title: 'Photo');

        expect(copy.toJson()['type'], 'image');
      });

      test('tells apart scraped attachments with different original types', () {
        const link = 'https://example.com/media';
        final scrapedImage = Attachment(id: 'og', type: 'image', ogScrapeUrl: link);
        final scrapedVideo = Attachment(id: 'og', type: 'video', ogScrapeUrl: link);

        expect(scrapedImage, isNot(scrapedVideo));
      });

      test('sends no type for a scraped link the server gave no type', () {
        const ogAttachment = OGAttachmentResponse(duration: '1ms', ogScrapeUrl: 'https://getstream.io/blog');

        final attachment = Attachment.fromOGAttachment(ogAttachment);

        expect(attachment.type, AttachmentType.urlPreview);
        expect(attachment.toJson(), isNot(contains('type')));
      });
    });

    group('voiceTranscript', () {
      Map<String, Object?> voiceRecordingJson({Object? transcript}) => {
        'type': 'voiceRecording',
        'asset_url': 'https://cdn.example.com/voice.m4a',
        'voice_transcript': ?transcript,
      };

      test('reads the text and languages of a transcribed recording', () {
        final attachment = Attachment.fromJson(
          voiceRecordingJson(
            transcript: {
              'status': 'completed',
              'text': 'See you at noon',
              'languages': [
                {'code': 'en'},
              ],
            },
          ),
        );

        expect(
          attachment.voiceTranscript,
          const AttachmentTranscript(
            status: .completed,
            text: 'See you at noon',
            languages: [TranscriptLanguage(code: 'en')],
          ),
        );
      });

      test('tells a recording with no speech apart from one not transcribed', () {
        final noSpeech = Attachment.fromJson(
          voiceRecordingJson(transcript: {'status': 'completed'}),
        );
        final notTranscribed = Attachment.fromJson(voiceRecordingJson());

        expect(
          noSpeech.voiceTranscript,
          const AttachmentTranscript(status: .completed),
        );
        expect(notTranscribed.voiceTranscript, isNull);
      });

      test('reads why a recording could not be transcribed', () {
        final attachment = Attachment.fromJson(
          voiceRecordingJson(
            transcript: {'status': 'failed', 'error': 'too_large'},
          ),
        );

        expect(attachment.voiceTranscript?.error, TranscriptError.tooLarge);
      });

      test('reads a failure reason the SDK does not name yet', () {
        final attachment = Attachment.fromJson(
          voiceRecordingJson(
            transcript: {'status': 'failed', 'error': 'quota_exceeded'},
          ),
        );

        expect(attachment.voiceTranscript?.error, 'quota_exceeded');
      });

      test('does not put the transcript in custom', () {
        final attachment = Attachment.fromJson(
          voiceRecordingJson(transcript: {'status': 'completed', 'text': 'Hi'}),
        );

        expect(attachment.custom, isNot(contains('voice_transcript')));
      });

      test('keeps the transcript through a database round trip', () {
        final attachment = Attachment(
          type: AttachmentType.voiceRecording,
          assetUrl: 'https://cdn.example.com/voice.m4a',
          voiceTranscript: const AttachmentTranscript(
            status: .completed,
            text: 'Hi',
            languages: [TranscriptLanguage(code: 'en')],
          ),
        );

        final restored = Attachment.fromData(attachment.toData());

        expect(restored.voiceTranscript, attachment.voiceTranscript);
      });

      test('takes the transcript of the attachment merged in', () {
        final untranscribed = Attachment(id: 'voice', type: AttachmentType.voiceRecording);
        final transcribed = Attachment(
          id: 'voice',
          type: AttachmentType.voiceRecording,
          voiceTranscript: const AttachmentTranscript(
            status: .completed,
            text: 'Hi',
          ),
        );

        final merged = untranscribed.merge(transcribed);

        expect(merged.voiceTranscript, transcribed.voiceTranscript);
      });
    });
  });

  test('Attachment.toJson writes the Giphy renditions, so an edited message keeps them', () {
    final attachment = Attachment(
      type: 'giphy',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(attachment.toJson()['giphy'], {
      'original': {'url': 'https://example.com/original.gif'},
    });
  });

  test('Attachment.toJson leaves out custom data named like a field', () {
    final attachment = Attachment(
      title: 'Cat',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
      custom: const {'title': 'custom', 'giphy': 'custom', 'caption': 'A cat'},
    );

    final json = attachment.toJson();

    expect(json['title'], 'Cat');
    expect(json['giphy'], {
      'original': {'url': 'https://example.com/original.gif'},
    });
    expect(json['caption'], 'A cat');
  });

  test('Attachment.fromData reads back the upload state written by toData, whatever the custom data holds', () {
    final attachment = Attachment(
      type: 'file',
      uploadState: const UploadState.success(),
      custom: const {'upload_state': 'custom', 'caption': 'A file'},
    );

    final stored = Attachment.fromData(attachment.toData());

    expect(stored.uploadState, const UploadState.success());
    expect(stored.custom['caption'], 'A file');
  });

  test('Attachment.copyWith keeps the Giphy renditions', () {
    final attachment = Attachment(
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(attachment.copyWith(title: 'Cat').giphy, attachment.giphy);
  });

  test('Attachment.fromData reads back the Giphy renditions written by toData', () {
    final attachment = Attachment(
      type: 'giphy',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(Attachment.fromData(attachment.toData()), attachment);
  });

  test('Attachment.toJson writes the Giphy renditions, so an edited message keeps them', () {
    final attachment = Attachment(
      type: 'giphy',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(attachment.toJson()['giphy'], {
      'original': {'url': 'https://example.com/original.gif'},
    });
  });

  test('Attachment.toJson leaves out custom data named like a field', () {
    final attachment = Attachment(
      title: 'Cat',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
      custom: const {'title': 'custom', 'giphy': 'custom', 'caption': 'A cat'},
    );

    final json = attachment.toJson();

    expect(json['title'], 'Cat');
    expect(json['giphy'], {
      'original': {'url': 'https://example.com/original.gif'},
    });
    expect(json['caption'], 'A cat');
  });

  test('Attachment.fromData reads back the upload state written by toData, whatever the custom data holds', () {
    final attachment = Attachment(
      type: 'file',
      uploadState: const UploadState.success(),
      custom: const {'upload_state': 'custom', 'caption': 'A file'},
    );

    final stored = Attachment.fromData(attachment.toData());

    expect(stored.uploadState, const UploadState.success());
    expect(stored.custom['caption'], 'A file');
  });

  test('Attachment.copyWith keeps the Giphy renditions', () {
    final attachment = Attachment(
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(attachment.copyWith(title: 'Cat').giphy, attachment.giphy);
  });

  test('Attachment.fromData reads back the Giphy renditions written by toData', () {
    final attachment = Attachment(
      type: 'giphy',
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
    );

    expect(Attachment.fromData(attachment.toData()), attachment);
  });
}
