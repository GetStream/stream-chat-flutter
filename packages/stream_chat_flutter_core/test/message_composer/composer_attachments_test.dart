// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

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

    channel.client.appSettings = const AppSettings(fileUploadConfig: UploadConfig(allowedFileExtensions: ['.pdf']));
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

  test("resolveAttachmentValidator builds one from the given settings, or else the app's", () {
    const pdfOnly = UploadConfig(allowedFileExtensions: ['.pdf']);
    const txtOnly = UploadConfig(allowedFileExtensions: ['.txt']);
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(fileUploadConfig: pdfOnly);
    final composer = _composer(channel);

    final given = composer.resolveAttachmentValidator(const AppSettings(fileUploadConfig: txtOnly));
    final current = composer.resolveAttachmentValidator();

    expect(given.fileUploadConfig, txtOnly);
    expect(current.fileUploadConfig, pdfOnly);
  });

  test("a config's attachmentValidator decides the rules", () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(fileUploadConfig: UploadConfig(blockedFileExtensions: ['.pdf']));
    const validator = StreamAttachmentValidator(
      fileUploadConfig: UploadConfig(blockedFileExtensions: ['.txt']),
    );
    final composer = _composer(channel, config: const StreamMessageComposerConfig(attachmentValidator: validator));

    final result = await composer.addAttachments([_file('doc.pdf'), _file('notes.txt')]);

    expect(result.rejected.single.attachment.file?.path, '/tmp/notes.txt');
  });

  test("with no attachmentValidator, the app's upload settings decide the rules", () async {
    final channel = FakeChannel();
    channel.client.appSettings = const AppSettings(fileUploadConfig: UploadConfig(blockedFileExtensions: ['.pdf']));
    final composer = _composer(channel);

    final result = await composer.addAttachments([_file('doc.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('addAttachments refuses every attachment when uploads are not allowed', () async {
    final composer = _composer(FakeChannel(capabilities: const [ChannelCapability.sendMessage]));

    final result = await composer.addAttachments([_file('a.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentUploadNotAllowedError>());
  });

  group('when the attachments would exceed the attachment limit', () {
    test('addAttachments refuses all of them', () async {
      final composer = _composer(
        FakeChannel(),
        config: const StreamMessageComposerConfig(
          attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2),
        ),
      );

      final result = await composer.addAttachments([_file('a.pdf'), _file('b.pdf'), _file('c.pdf')]);

      expect(result.rejected.map((it) => it.reason), everyElement(isA<AttachmentLimitExceededError>()));
    });

    test('addAttachments adds none of them', () async {
      final composer = _composer(
        FakeChannel(),
        config: const StreamMessageComposerConfig(
          attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2),
        ),
      );

      await composer.addAttachments([_file('a.pdf'), _file('b.pdf'), _file('c.pdf')]);

      expect(composer.value.attachments, isEmpty);
    });

    test('the error carries the limit', () async {
      final composer = _composer(
        FakeChannel(),
        config: const StreamMessageComposerConfig(
          attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2),
        ),
      );

      final result = await composer.addAttachments([_file('a.pdf'), _file('b.pdf'), _file('c.pdf')]);

      expect(result.rejected.first.reason, isA<AttachmentLimitExceededError>().having((it) => it.maxCount, 'max', 2));
    });
  });

  test('addAttachments adds attachments up to exactly the attachment limit', () async {
    final composer = _composer(
      FakeChannel(),
      config: const StreamMessageComposerConfig(attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2)),
    );

    await composer.addAttachments([_file('a.pdf'), _file('b.pdf')]);

    expect(composer.value.attachments, hasLength(2));
  });

  test('addAttachments counts the link preview towards the attachment limit', () async {
    final composer = _composer(
      FakeChannel(),
      config: const StreamMessageComposerConfig(attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1)),
      value: MessageComposerValue(
        text: 'see https://getstream.io',
        linkPreview: Attachment(ogScrapeUrl: 'https://getstream.io'),
      ),
    );

    final result = await composer.addAttachments([_file('a.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentLimitExceededError>());
  });

  test('addAttachments adds an attachment without a file', () async {
    final composer = _composer(FakeChannel(), uploads: const UploadConfig(allowedFileExtensions: ['.pdf']));

    await composer.addAttachments([Attachment(type: AttachmentType.file)]);

    expect(composer.value.attachments, hasLength(1));
  });

  group('when the app blocks file extensions', () {
    test('a file with a blocked extension is refused', () async {
      final error = await _rejection(_file('virus.exe'), const UploadConfig(blockedFileExtensions: ['.exe']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file with another extension is added', () async {
      final error = await _rejection(_file('doc.pdf'), const UploadConfig(blockedFileExtensions: ['.exe']));

      expect(error, isNull);
    });

    test('extensions are compared ignoring case', () async {
      final error = await _rejection(_file('virus.exe'), const UploadConfig(blockedFileExtensions: ['.EXE']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a .tar.gz entry lets .tar.gz files through, since only the last extension is compared', () async {
      final error = await _rejection(_file('archive.tar.gz'), const UploadConfig(blockedFileExtensions: ['.tar.gz']));

      expect(error, isNull);
    });

    test('a .gz entry refuses .tar.gz files', () async {
      final error = await _rejection(_file('archive.tar.gz'), const UploadConfig(blockedFileExtensions: ['.gz']));

      expect(error, isA<AttachmentBlockedError>());
    });
  });

  test('a file with a blocked MIME type is refused', () async {
    // `.exe` resolves to `application/x-msdownload`.
    final error = await _rejection(
      _file('file.exe'),
      const UploadConfig(blockedMimeTypes: ['application/x-msdownload']),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  group('when the app allows only some file extensions', () {
    test('a file with an allowed extension is added', () async {
      final error = await _rejection(_file('doc.pdf'), const UploadConfig(allowedFileExtensions: ['.csv', '.pdf']));

      expect(error, isNull);
    });

    test('a file with another extension is refused', () async {
      final error = await _rejection(_file('notes.txt'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('an allowed MIME type does not make up for an extension that is not allowed', () async {
      final error = await _rejection(
        _file('doc.unknown'),
        const UploadConfig(allowedFileExtensions: ['.pdf'], allowedMimeTypes: ['application/pdf']),
      );

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file passing both the extension and the MIME type lists is added', () async {
      final error = await _rejection(
        _file('doc.pdf'),
        const UploadConfig(allowedFileExtensions: ['.pdf'], allowedMimeTypes: ['application/pdf']),
      );

      expect(error, isNull);
    });

    test('an entry without a leading dot matches', () async {
      final error = await _rejection(_file('report.pdf'), const UploadConfig(allowedFileExtensions: ['pdf']));

      expect(error, isNull);
    });

    test('a .tar.gz entry refuses .tar.gz files, since only the last extension is compared', () async {
      final error = await _rejection(_file('archive.tar.gz'), const UploadConfig(allowedFileExtensions: ['.tar.gz']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a .gz entry accepts .tar.gz files', () async {
      final error = await _rejection(_file('archive.tar.gz'), const UploadConfig(allowedFileExtensions: ['.gz']));

      expect(error, isNull);
    });

    test('a .tar.gz entry refuses a plain .gz file', () async {
      final error = await _rejection(_file('archive.gz'), const UploadConfig(allowedFileExtensions: ['.tar.gz']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file without an extension is refused', () async {
      final error = await _rejection(_file('somefile'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('the error for a file without an extension names none', () async {
      final error = await _rejection(_file('somefile'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>().having((it) => it.fileExtension, 'extension', isNull));
    });
  });

  test('an allowed extension with a blocked MIME type is refused', () async {
    final error = await _rejection(
      _file('doc.pdf'),
      const UploadConfig(allowedFileExtensions: ['.pdf'], blockedMimeTypes: ['application/pdf']),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  test('a file larger than the size limit is refused', () async {
    final error = await _rejection(_file('big.pdf', size: 100), const UploadConfig(sizeLimit: 50));

    expect(error, isA<AttachmentTooLargeError>().having((it) => it.maxSize, 'max size', 50));
  });

  test('a blocked extension is reported before the size limit', () async {
    final error = await _rejection(
      _file('virus.exe', size: 100),
      const UploadConfig(blockedFileExtensions: ['.exe'], sizeLimit: 50),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  test('images follow the image upload rules', () async {
    final channel = FakeChannel(
      client: FakeClient(
        appSettings: const AppSettings(imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png'])),
      ),
    );
    final composer = _composer(channel);

    final result = await composer.addAttachments([_file('photo.png', type: AttachmentType.image)]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('other files follow the file upload rules', () async {
    final channel = FakeChannel(
      client: FakeClient(
        appSettings: const AppSettings(imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png'])),
      ),
    );
    final composer = _composer(channel);

    final result = await composer.addAttachments([_file('photo.png')]);

    expect(result.rejected, isEmpty);
  });

  test('a custom attachment validation refuses what it does not allow', () async {
    final config = StreamMessageComposerConfig(attachmentValidator: _ImagesOnly(const AppSettings()));
    final composer = _composer(FakeChannel(), config: config);

    final result = await composer.addAttachments([_file('doc.pdf')]);

    expect(result.rejected.single.reason, isA<_NotAnImageError>());
  });

  test('a custom attachment validation can build on the default one', () async {
    const settings = AppSettings(imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png']));
    final config = StreamMessageComposerConfig(attachmentValidator: _ImagesOnly(settings));
    final composer = _composer(FakeChannel(), config: config);

    final result = await composer.addAttachments([_file('photo.png', type: AttachmentType.image)]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('addAttachments adds the files that pass and refuses the rest', () async {
    final composer = _composer(FakeChannel(), uploads: const UploadConfig(blockedFileExtensions: ['.exe']));

    final result = await composer.addAttachments([_file('doc.pdf'), _file('virus.exe')]);

    expect((result.accepted.length, result.rejected.length), (1, 1));
  });

  // The count limit, then the upload rules for each file, with a limit of
  // 3 attachments and 100 bytes a file.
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
        value: MessageComposerValue(attachments: [for (var i = 0; i < it.existing; i++) _file('existing$i.pdf')]),
      );

      final result = await composer.addAttachments([for (final size in it.sizes) _file('$size.pdf', size: size)]);

      expect(result.accepted, hasLength(it.accepted));
      expect(result.rejected, hasLength(it.rejected));
    });
  }

  test('addAttachments past the limit rejects with the limit error', () async {
    final composer = _composer(
      FakeChannel(),
      config: const StreamMessageComposerConfig(attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1)),
      value: MessageComposerValue(attachments: [_file('existing.pdf')]),
    );

    final result = await composer.addAttachments([_file('more.pdf')]);

    expect(result.rejected.single.reason, isA<AttachmentLimitExceededError>());
  });
}

// A file attachment named [name], whose MIME type follows from its
// extension.
Attachment _file(String name, {String type = AttachmentType.file, int size = 100}) {
  return Attachment(
    type: type,
    file: AttachmentFile(path: '/tmp/$name', size: size),
  );
}

// The error [attachment] is refused with under the file [uploads] rules, or
// `null` when it is added.
Future<StreamAttachmentValidationError?> _rejection(Attachment attachment, UploadConfig uploads) async {
  final composer = _composer(FakeChannel(), uploads: uploads);
  final result = await composer.addAttachments([attachment]);
  return result.rejected.firstOrNull?.reason;
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
  MessageComposerValue value = const MessageComposerValue(),
  UploadConfig? uploads,
}) {
  if (uploads != null) channel.client.appSettings = AppSettings(fileUploadConfig: uploads);
  final composer = StreamMessageComposerController(channel: channel, config: config, value: value);
  addTearDown(composer.dispose);
  return composer;
}

// Allows only images, on top of the app's upload rules.
final class _ImagesOnly extends StreamAttachmentValidator {
  _ImagesOnly(AppSettings settings)
    : super(
        fileUploadConfig: settings.fileUploadConfig,
        imageUploadConfig: settings.imageUploadConfig,
      );

  @override
  StreamAttachmentValidationError? validateFile(StreamAttachmentFileValidationDetails details) {
    if (details.attachment.type != AttachmentType.image) return const _NotAnImageError();
    return super.validateFile(details);
  }
}

final class _NotAnImageError extends StreamAttachmentValidationError {
  const _NotAnImageError() : super('Only images can be attached.');
}
