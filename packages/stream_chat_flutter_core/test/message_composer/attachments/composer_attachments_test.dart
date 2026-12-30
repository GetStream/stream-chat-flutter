// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

void main() {
  test('addAttachments adds the attachments to the message', () async {
    final composer = _composer(FakeChannel());

    await composer.addAttachments([_file('a.pdf'), _file('b.pdf')]);

    expect(composer.value.attachments, hasLength(2));
  });

  test('addAttachments reports the attachments it added', () async {
    final file = _file('a.pdf');
    final composer = _composer(FakeChannel());

    final result = await composer.addAttachments([file]);

    expect(result.accepted, [file]);
  });

  test('sendMessage sends the attachments', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);
    await composer.addAttachments([_file('a.pdf')]);

    await composer.sendMessage();

    expect(channel.sent.single.message.attachments, hasLength(1));
  });

  test('a message with only attachments may be sent', () async {
    final composer = _composer(FakeChannel());
    await composer.addAttachments([_file('a.pdf')]);

    expect(composer.canSend, isTrue);
  });

  test('removeAttachments removes the attachments from the message', () async {
    final (a, b, c) = (_file('a.pdf'), _file('b.pdf'), _file('c.pdf'));
    final composer = _composer(FakeChannel());
    await composer.addAttachments([a, b, c]);

    composer.removeAttachments([a.id, c.id]);

    expect(composer.value.attachments, [b]);
  });

  test('addAttachments adds an attachment the message already has only once', () async {
    final composer = _composer(FakeChannel());
    final photo = Attachment(id: 'photo', type: AttachmentType.image);
    await composer.addAttachments([photo]);

    final result = await composer.addAttachments([photo, photo]);

    expect(composer.value.attachments, [photo]);
    expect(result.accepted, isEmpty);
  });

  test('removeAttachments leaves the message alone for an id it does not have', () async {
    final composer = _composer(FakeChannel());
    final photo = Attachment(id: 'photo', type: AttachmentType.image);
    await composer.addAttachments([photo]);
    var notified = false;
    composer.addListener(() => notified = true);

    composer.removeAttachments(['unknown']);

    expect(composer.value.attachments, [photo]);
    expect(notified, isFalse);
  });

  test('addAttachments follows app settings that arrive after the controller', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);

    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(allowedFileExtensions: ['.pdf']),
    );
    final result = await composer.addAttachments([_file('notes.txt')]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test("resolveAttachmentValidator returns the config's validator when given", () {
    const validator = StreamAttachmentValidator(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.txt']),
    );
    const config = StreamMessageComposerConfig(attachmentValidator: validator);
    final composer = _composer(FakeChannel(), config: config);

    expect(composer.resolveAttachmentValidator(), same(validator));
  });

  test("resolveAttachmentValidator builds one from the app's upload rules", () {
    const pdfOnly = UploadConfig(allowedFileExtensions: ['.pdf']);
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(fileUploadConfig: pdfOnly);
    final composer = _composer(channel);

    final current = composer.resolveAttachmentValidator();

    expect(current.fileUploadConfig, pdfOnly);
  });

  test("a config's attachmentValidator decides the rules", () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.pdf']),
    );
    const validator = StreamAttachmentValidator(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.txt']),
    );
    const config = StreamMessageComposerConfig(attachmentValidator: validator);
    final composer = _composer(channel, config: config);

    final result = await composer.addAttachments([_file('doc.pdf'), _file('notes.txt')]);

    expect(result.rejected.single.attachment.file?.path, '/tmp/notes.txt');
  });

  test("with no attachmentValidator, the app's upload settings decide the rules", () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.pdf']),
    );
    final composer = _composer(channel);

    final result = await composer.addAttachments([_file('doc.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('addAttachments refuses every attachment when uploads are not allowed', () async {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    final result = await composer.addAttachments([_file('a.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentUploadNotAllowedError>());
  });

  test('addAttachments counts the link preview towards the attachment limit', () async {
    final composer = _composer(
      FakeChannel(),
      config: const StreamMessageComposerConfig(
        attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1),
      ),
      value: MessageComposerValue(
        text: 'see https://getstream.io',
        linkPreview: Attachment(ogScrapeUrl: 'https://getstream.io'),
      ),
    );

    final result = await composer.addAttachments([_file('a.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentLimitExceededError>());
  });

  test('addAttachments adds an attachment without a file', () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(
      fileUploadConfig: UploadConfig(allowedFileExtensions: ['.pdf']),
    );
    final composer = _composer(channel);

    await composer.addAttachments([Attachment(type: AttachmentType.file)]);

    expect(composer.value.attachments, hasLength(1));
  });

  test('addAttachments past the limit reports the limit', () async {
    final composer = _composer(
      FakeChannel(),
      config: const StreamMessageComposerConfig(
        attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2),
      ),
    );

    final result = await composer.addAttachments([_file('a.pdf'), _file('b.pdf'), _file('c.pdf')]);

    final limit = isA<AttachmentLimitExceededError>().having((it) => it.maxCount, 'max', 2);
    expect(result.rejected.first.reason, limit);
  });

  final cases = [
    (name: 'adds all that fit', existing: 0, sizes: [10, 20], accepted: 2, rejected: 0),
    (name: 'adds up to the limit', existing: 1, sizes: [10, 20], accepted: 2, rejected: 0),
    (name: 'past the limit rejects all', existing: 2, sizes: [10, 20], accepted: 0, rejected: 2),
    (name: 'rejects a file too large on its own', existing: 0, sizes: [10, 200], accepted: 1, rejected: 1),
    (name: 'past the limit rejects even those that fit', existing: 3, sizes: [10], accepted: 0, rejected: 1),
  ];
  for (final it in cases) {
    test('addAttachments ${it.name}', () async {
      final channel = FakeChannel();
      final composer = _composer(
        channel,
        config: const StreamMessageComposerConfig(
          attachmentValidator: StreamAttachmentValidator(
            fileUploadConfig: UploadConfig(sizeLimit: 100),
            maxAttachmentCount: 3,
          ),
        ),
        value: MessageComposerValue(
          attachments: [for (var i = 0; i < it.existing; i++) _file('existing$i.pdf')],
        ),
      );

      final files = [for (final size in it.sizes) _file('$size.pdf', size: size)];
      final result = await composer.addAttachments(files);

      expect(result.accepted, hasLength(it.accepted));
      expect(result.rejected, hasLength(it.rejected));
    });
  }
}

// A file attachment named [name], of [size] bytes.
Attachment _file(String name, {int size = 100}) {
  return Attachment(
    type: AttachmentType.file,
    file: AttachmentFile(path: '/tmp/$name', size: size),
  );
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  MessageComposerValue value = const MessageComposerValue(),
}) {
  final composer = StreamMessageComposerController(channel: channel, config: config, value: value);
  addTearDown(composer.dispose);
  return composer;
}
