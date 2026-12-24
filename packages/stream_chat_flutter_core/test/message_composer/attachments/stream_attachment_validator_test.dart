import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

void main() {
  group('when the app blocks file extensions', () {
    test('a file with a blocked extension is refused', () {
      final error = _rejection(_file('virus.exe'), const UploadConfig(blockedFileExtensions: ['.exe']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file with another extension passes', () {
      final error = _rejection(_file('doc.pdf'), const UploadConfig(blockedFileExtensions: ['.exe']));

      expect(error, isNull);
    });

    test('extensions are compared ignoring case', () {
      final error = _rejection(_file('virus.exe'), const UploadConfig(blockedFileExtensions: ['.EXE']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a .tar.gz entry lets .tar.gz files through, since only the last extension is compared', () {
      final error = _rejection(
        _file('archive.tar.gz'),
        const UploadConfig(blockedFileExtensions: ['.tar.gz']),
      );

      expect(error, isNull);
    });

    test('a .gz entry refuses .tar.gz files', () {
      final error = _rejection(_file('archive.tar.gz'), const UploadConfig(blockedFileExtensions: ['.gz']));

      expect(error, isA<AttachmentBlockedError>());
    });
  });

  test('a file with a blocked MIME type is refused', () {
    // `.exe` resolves to `application/x-msdownload`.
    final error = _rejection(
      _file('file.exe'),
      const UploadConfig(blockedMimeTypes: ['application/x-msdownload']),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  group('when the app allows only some file extensions', () {
    test('a file with an allowed extension passes', () {
      final error = _rejection(_file('doc.pdf'), const UploadConfig(allowedFileExtensions: ['.csv', '.pdf']));

      expect(error, isNull);
    });

    test('a file with another extension is refused', () {
      final error = _rejection(_file('notes.txt'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('an allowed MIME type does not make up for an extension that is not allowed', () {
      final error = _rejection(
        _file('doc.unknown'),
        const UploadConfig(allowedFileExtensions: ['.pdf'], allowedMimeTypes: ['application/pdf']),
      );

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file passing both the extension and the MIME type lists passes', () {
      final error = _rejection(
        _file('doc.pdf'),
        const UploadConfig(allowedFileExtensions: ['.pdf'], allowedMimeTypes: ['application/pdf']),
      );

      expect(error, isNull);
    });

    test('an entry without a leading dot matches', () {
      final error = _rejection(_file('report.pdf'), const UploadConfig(allowedFileExtensions: ['pdf']));

      expect(error, isNull);
    });

    test('a .tar.gz entry refuses .tar.gz files, since only the last extension is compared', () {
      final error = _rejection(
        _file('archive.tar.gz'),
        const UploadConfig(allowedFileExtensions: ['.tar.gz']),
      );

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a .gz entry accepts .tar.gz files', () {
      final error = _rejection(_file('archive.tar.gz'), const UploadConfig(allowedFileExtensions: ['.gz']));

      expect(error, isNull);
    });

    test('a .tar.gz entry refuses a plain .gz file', () {
      final error = _rejection(_file('archive.gz'), const UploadConfig(allowedFileExtensions: ['.tar.gz']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('a file without an extension is refused', () {
      final error = _rejection(_file('somefile'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>());
    });

    test('the error for a file without an extension names none', () {
      final error = _rejection(_file('somefile'), const UploadConfig(allowedFileExtensions: ['.pdf']));

      expect(error, isA<AttachmentBlockedError>().having((it) => it.fileExtension, 'extension', isNull));
    });
  });

  test('an allowed extension with a blocked MIME type is refused', () {
    final error = _rejection(
      _file('doc.pdf'),
      const UploadConfig(allowedFileExtensions: ['.pdf'], blockedMimeTypes: ['application/pdf']),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  test('a file larger than the size limit is refused', () {
    final error = _rejection(_file('big.pdf', size: 100), const UploadConfig(sizeLimit: 50));

    expect(error, isA<AttachmentTooLargeError>().having((it) => it.maxSize, 'max size', 50));
  });

  test('a blocked extension is reported before the size limit', () {
    final error = _rejection(
      _file('virus.exe', size: 100),
      const UploadConfig(blockedFileExtensions: ['.exe'], sizeLimit: 50),
    );

    expect(error, isA<AttachmentBlockedError>());
  });

  test('images follow the image upload rules', () {
    const validator = StreamAttachmentValidator(
      imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png']),
    );

    final result = validator.validate([_file('photo.png', type: AttachmentType.image)]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
  });

  test('other files follow the file upload rules', () {
    const validator = StreamAttachmentValidator(
      imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png']),
    );

    final result = validator.validate([_file('photo.png')]);

    expect(result.rejected, isEmpty);
  });

  test('a custom validateFile refuses what it does not allow', () {
    final validator = _ImagesOnly(const AppSettings());

    final result = validator.validate([_file('doc.pdf')]);

    expect(result.rejected.single.reason, isA<_NotAnImageError>());
  });

  test('a custom validateFile can build on the default one', () {
    const settings = AppSettings(imageUploadConfig: UploadConfig(blockedFileExtensions: ['.png']));
    final validator = _ImagesOnly(settings);

    final result = validator.validate([_file('photo.png', type: AttachmentType.image)]);

    expect(result.rejected.single.reason, isA<AttachmentBlockedError>());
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
// `null` when it passes.
StreamAttachmentValidationError? _rejection(Attachment attachment, UploadConfig uploads) {
  final validator = StreamAttachmentValidator(fileUploadConfig: uploads);
  return validator.validate([attachment]).rejected.firstOrNull?.reason;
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
