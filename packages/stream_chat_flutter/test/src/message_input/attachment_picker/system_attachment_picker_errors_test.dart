import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../composer_controller.dart';

void main() {
  testWidgets('systemAttachmentPickerBuilder gives onError the refusal of a picked file', (tester) async {
    _useFilePicker(_FakeFilePickerPlatform(picked: _FakePlatformFile('virus.exe')));
    final controller = mockComposerController(
      validator: const StreamAttachmentValidator(fileUploadConfig: UploadConfig(blockedFileExtensions: ['.exe'])),
    );
    Object? reported;

    await _pumpSystemPicker(tester, controller, onError: (error, _) => reported = error);
    await _tapUploadFile(tester);

    expect(reported, isA<AttachmentBlockedError>());
  });

  testWidgets('systemAttachmentPickerBuilder gives onError the error the file picker threw', (tester) async {
    final thrown = StateError('no access');
    _useFilePicker(_FakeFilePickerPlatform(error: thrown));
    Object? reported;

    await _pumpSystemPicker(tester, mockComposerController(), onError: (error, _) => reported = error);
    await _tapUploadFile(tester);

    expect(reported, same(thrown));
  });

  testWidgets('systemAttachmentPickerBuilder adds a picked file the upload rules allow', (tester) async {
    _useFilePicker(_FakeFilePickerPlatform(picked: _FakePlatformFile('notes.txt')));
    final controller = mockComposerController();

    await _pumpSystemPicker(tester, controller, onError: (_, _) {});
    await _tapUploadFile(tester);

    expect(controller.value.attachments.single.file?.name, 'notes.txt');
  });
}

Future<void> _pumpSystemPicker(
  WidgetTester tester,
  StreamMessageComposerController controller, {
  required ErrorListener onError,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: StreamChatTheme(
        data: StreamChatThemeData(),
        child: Scaffold(
          body: Builder(
            builder: (context) => systemAttachmentPickerBuilder(
              context: context,
              controller: controller,
              onError: onError,
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

Future<void> _tapUploadFile(WidgetTester tester) async {
  final label = tester.element(find.byType(Scaffold)).translations.uploadAFileLabel;
  await tester.tap(find.text(label));
  await tester.pumpAndSettle();
}

void _useFilePicker(FilePickerPlatform platform) {
  final previous = FilePickerPlatform.instance;
  FilePickerPlatform.instance = platform;
  addTearDown(() => FilePickerPlatform.instance = previous);
}

// A file picker that returns [picked], or throws [error].
class _FakeFilePickerPlatform extends FilePickerPlatform {
  _FakeFilePickerPlatform({this.picked, this.error});

  final PlatformFile? picked;
  final Error? error;

  @override
  Future<PlatformFile?> pickFile({
    String? dialogTitle,
    String? initialDirectory,
    FileType type = FileType.any,
    List<String>? allowedExtensions,
    Function(FilePickerStatus)? onFileLoading,
    int compressionQuality = 0,
    AndroidOptions androidOptions = const AndroidOptions(),
    DarwinOptions darwinOptions = const DarwinOptions(),
    WindowsOptions windowsOptions = const WindowsOptions(),
    LinuxOptions linuxOptions = const LinuxOptions(),
    WebOptions webOptions = const WebOptions(),
  }) async {
    if (error case final error?) throw error;
    return picked;
  }
}

// A picked file named [name], held in memory.
final class _FakePlatformFile extends PlatformFile {
  _FakePlatformFile(this.name);

  final Uint8List _bytes = Uint8List.fromList(utf8.encode('picked'));

  @override
  final String name;

  @override
  Uri get uri => Uri.file('/picked/$name');

  @override
  XFile get xFile => XFile.fromData(_bytes, name: name, path: uri.toFilePath());

  @override
  int? lengthSync() => _bytes.length;

  @override
  Future<int> length() async => _bytes.length;

  @override
  Future<Uint8List> readAsBytes() async => _bytes;

  @override
  Stream<Uint8List> readAsByteStream() => Stream.value(_bytes);
}
