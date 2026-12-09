import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/attachment_codec.dart';

import 'stored_format.dart';

void main() {
  test('AttachmentData.toData writes every field, the file and the upload state, with custom data at the root', () {
    final attachment = Attachment(
      id: 'local-id',
      type: 'file',
      title: 'report.pdf',
      assetUrl: 'https://example.com/report.pdf',
      actions: const [Action(name: 'action', text: 'Send', type: 'button', value: 'send')],
      originalWidth: 100,
      originalHeight: 200,
      file: AttachmentFile(size: 42, path: '/tmp/report.pdf', name: 'report.pdf'),
      uploadState: const UploadState.inProgress(uploaded: 10, total: 42),
      custom: const {'caption': 'Q3'},
    );

    expectStored(attachment.toData(), {
      'type': 'file',
      'title': 'report.pdf',
      'asset_url': 'https://example.com/report.pdf',
      'actions': [
        {'name': 'action', 'style': 'default', 'text': 'Send', 'type': 'button', 'value': 'send'},
      ],
      'original_width': 100,
      'original_height': 200,
      'file': {'path': '/tmp/report.pdf', 'name': 'report.pdf', 'size': 42},
      'upload_state': {'uploaded': 10, 'total': 42, 'runtimeType': 'inProgress'},
      'id': 'local-id',
      'caption': 'Q3',
      'file_size': 42,
      'mime_type': 'application/pdf',
    });
  });

  test('AttachmentData.toData writes an action value that is null', () {
    final attachment = Attachment(
      actions: const [Action(name: 'a', text: 'Cancel', type: 'button')],
    );

    expectStored(attachment.toData()['actions'], [
      {'name': 'a', 'style': 'default', 'text': 'Cancel', 'type': 'button', 'value': null},
    ]);
  });

  test('AttachmentData.toData lets a custom id replace the local one', () {
    final attachment = Attachment(id: 'local-id', custom: const {'id': 'sent-id'});

    expect(attachment.toData()['id'], 'sent-id');
  });

  test('AttachmentData.toData leaves out a custom entry named like a field', () {
    final attachment = Attachment(
      type: 'image',
      uploadState: const UploadState.success(),
      custom: const {'type': 'custom', 'upload_state': 'custom'},
    );

    final data = attachment.toData();

    expect(data['type'], 'image');
    expect(data['upload_state'], {'runtimeType': 'success'});
  });

  test('AttachmentData.toData leaves out a custom entry named extra_data', () {
    final attachment = Attachment(custom: const {'extra_data': 'custom', 'caption': 'A file'});

    expect(attachment.toData(), isNot(contains('extra_data')));
  });

  test('attachmentFromData reads a custom id as the attachment id, out of the custom data', () {
    final stored = attachmentFromData(
      Attachment(id: 'local-id', custom: const {'id': 'sent-id', 'caption': 'A file'}).toData(),
    );

    expect(stored.id, 'sent-id');
    expect(stored.custom, {'caption': 'A file'});
  });

  test('attachmentFromData reads back the attachment written by toData', () {
    final attachment = Attachment(
      id: 'local-id',
      type: 'giphy',
      title: 'cat',
      thumbUrl: 'https://example.com/thumb.gif',
      actions: const [Action(name: 'image_action', text: 'Send', type: 'button', value: 'send')],
      giphy: _giphy(),
      uploadState: const UploadState.failed(error: 'offline'),
      custom: const {'caption': 'A cat'},
    );

    expect(attachmentFromData(attachment.toData()), attachment);
  });

  test('attachmentFromData reads back the upload state whatever the custom data holds', () {
    final attachment = Attachment(
      type: 'file',
      uploadState: const UploadState.success(),
      custom: const {'upload_state': 'custom', 'caption': 'A file'},
    );

    final stored = attachmentFromData(attachment.toData());

    expect(stored.uploadState, const UploadState.success());
    expect(stored.custom['caption'], 'A file');
  });

  test('attachmentFromData reads an attachment stored without an upload state as uploaded', () {
    expect(attachmentFromData(const {'type': 'image'}).uploadState, const UploadState.success());
  });

  test('GiphyImagesData.toData writes each rendition under its Giphy name, in the stored order', () {
    final data = _giphy().toData();

    expect(
      jsonEncode(data['fixed_height_still']),
      jsonEncode({
        'frames': '12',
        'height': '200',
        'size': '1024',
        'url': 'https://example.com/fixed_height_still.gif',
        'width': '300',
      }),
    );
    expect(data.keys, [
      'fixed_height',
      'fixed_height_downsampled',
      'fixed_height_still',
      'fixed_width',
      'fixed_width_downsampled',
      'fixed_width_still',
      'original',
    ]);
  });

  test('giphyImageDataFromData reads a value that is not text as empty', () {
    expect(giphyImageDataFromData(const {'url': 'u', 'width': 300}).width, isEmpty);
  });

  test('giphyImagesFromData reads a missing rendition or value as empty', () {
    final giphy = giphyImagesFromData(const {
      'original': {'url': 'https://example.com/original.gif'},
    });

    expect(giphy.original.url, 'https://example.com/original.gif');
    expect(giphy.original.width, isEmpty);
    expect(giphy.fixedWidth, const GiphyImageData(url: '', width: '', height: '', size: '', frames: ''));
  });

  test('attachmentFromData reads every unknown root entry as custom data', () {
    final stored = attachmentFromData(const {'id': 'a', 'type': 'image', 'caption': 'Q3'});

    expect(stored.custom, {'caption': 'Q3'});
  });

  test('uploadStateFromData reads back each upload state written by toData', () {
    const states = [
      UploadState.preparing(),
      UploadState.inProgress(uploaded: 1, total: 2),
      UploadState.success(),
      UploadState.failed(error: 'offline'),
    ];

    for (final state in states) {
      expect(uploadStateFromData(state.toData()), state);
    }
  });

  test('uploadStateFromData throws for an unknown kind', () {
    expect(() => uploadStateFromData(const {'runtimeType': 'paused'}), throwsFormatException);
  });
}

GiphyImages _giphy() {
  GiphyImageData rendition(String name) =>
      GiphyImageData(url: 'https://example.com/$name.gif', width: '300', height: '200', size: '1024', frames: '12');

  return GiphyImages(
    original: rendition('original'),
    fixedHeight: rendition('fixed_height'),
    fixedHeightStill: rendition('fixed_height_still'),
    fixedHeightDownsampled: rendition('fixed_height_downsampled'),
    fixedWidth: rendition('fixed_width'),
    fixedWidthStill: rendition('fixed_width_still'),
    fixedWidthDownsampled: rendition('fixed_width_downsampled'),
  );
}
