import 'package:stream_chat/src/core/models/action.dart';
import 'package:stream_chat/src/core/models/attachment.dart';
import 'package:stream_chat/src/core/models/attachment_file.dart';
import 'package:stream_chat/src/core/models/attachment_transcript.dart';
import 'package:stream_chat/src/core/models/response/og_attachment_response.dart';
import 'package:test/test.dart';

import '../../client/message_fixtures.dart';

void main() {
  Attachment attachment({String caption = 'A cat'}) => Attachment(
    id: 'a1',
    type: 'image',
    actions: const [Action(name: 'a', text: 'Send', type: 'button')],
    custom: {'caption': caption},
  );

  test('Attachment equals another built from the same values, with the same hash code', () {
    expect(attachment(), attachment());
    expect(attachment().hashCode, attachment().hashCode);
  });

  test('Attachment differs from one whose custom data differs', () {
    expect(attachment(), isNot(attachment(caption: 'A dog')));
  });

  group('src/models/attachment', () {
    test('fileName, mimeType property and custom data manipulation', () {
      final file = AttachmentFile(size: 3, path: 'myfolder/myfile.txt');
      final attachment = Attachment(file: file);

      expect(attachment.fileSize, 3);
      expect(attachment.mimeType, 'text/plain');
      expect(attachment.title, 'myfile.txt');
      expect(attachment.custom, {'file_size': 3, 'mime_type': 'text/plain'});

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

      test('keeps the original type of a scraped attachment as its raw type', () {
        final scrapedVideoAttachment = Attachment(
          type: 'video',
          ogScrapeUrl: 'https://youtube.com/watch?v=xOX7MsrbaPY',
          titleLink: 'https://www.youtube.com/watch?v=xOX7MsrbaPY',
        );

        expect(scrapedVideoAttachment.rawType, 'video');
      });

      test('keeps the original type of a scraped attachment when copied', () {
        final scrapedImageAttachment = Attachment(
          type: 'image',
          ogScrapeUrl: 'https://images.example.com/photo.jpg',
        );

        final copy = scrapedImageAttachment.copyWith(title: 'Photo');

        expect(copy.rawType, 'image');
      });

      test('tells apart scraped attachments with different original types', () {
        const link = 'https://example.com/media';
        final scrapedImage = Attachment(id: 'og', type: 'image', ogScrapeUrl: link);
        final scrapedVideo = Attachment(id: 'og', type: 'video', ogScrapeUrl: link);

        expect(scrapedImage, isNot(scrapedVideo));
      });

      test('has no raw type for a scraped link the server gave no type', () {
        const ogAttachment = OGAttachmentResponse(duration: '1ms', ogScrapeUrl: 'https://getstream.io/blog');

        final attachment = Attachment.fromOGAttachment(ogAttachment);

        expect(attachment.type, AttachmentType.urlPreview);
        expect(attachment.rawType, isNull);
      });
    });

    group('voiceTranscript', () {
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

  test('Attachment.copyWith keeps the Giphy renditions', () {
    final attachment = Attachment(
      giphy: giphyImagesFixture(),
    );

    expect(attachment.copyWith(title: 'Cat').giphy, attachment.giphy);
  });
}
