import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/attachment_codec.dart';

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

    expect(attachment.toData(), {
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

    expect(attachment.toData()['actions'], [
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

  test('attachmentFromData reads back the attachment written by toData', () {
    final attachment = Attachment(
      id: 'local-id',
      type: 'giphy',
      title: 'cat',
      thumbUrl: 'https://example.com/thumb.gif',
      actions: const [Action(name: 'image_action', text: 'Send', type: 'button', value: 'send')],
      giphy: const {
        'original': {'url': 'https://example.com/original.gif'},
      },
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
