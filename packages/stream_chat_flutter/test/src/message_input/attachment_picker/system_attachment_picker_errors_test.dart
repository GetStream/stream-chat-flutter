import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../composer_controller.dart';
import '../../fakes.dart';
import '../message_composer_harness.dart';

void main() {
  testWidgets('systemAttachmentPickerBuilder hands a picked file to onAddAttachments', (tester) async {
    _useFilePicker(_FakeFilePickerPlatform(picked: _FakePlatformFile('notes.txt')));
    final controller = mockComposerController();
    final added = <Attachment>[];

    await _pumpSystemPicker(
      tester,
      controller,
      onAddAttachments: (attachments) async {
        added.addAll(attachments);
        return true;
      },
    );
    await _tapUploadFile(tester);

    expect(added.single.file?.name, 'notes.txt');
    expect(controller.value.attachments, isEmpty);
  });

  testWidgets('systemAttachmentPickerBuilder gives onError the error the file picker threw', (tester) async {
    final thrown = StateError('no access');
    _useFilePicker(_FakeFilePickerPlatform(error: thrown));
    Object? reported;

    await _pumpSystemPicker(tester, mockComposerController(), onError: (error, _) => reported = error);
    await _tapUploadFile(tester);

    expect(reported, same(thrown));
  });

  testWidgets('StreamSystemAttachmentPicker enables an option with no supportedTypes', (tester) async {
    var tapped = false;
    final option = SystemAttachmentPickerOption(
      supportedTypes: const [],
      icon: Icons.star,
      title: 'Custom',
      onTap: (context, controller) async => tapped = true,
    );

    await tester.pumpWidget(
      MaterialApp(
        home: StreamChatTheme(
          data: StreamChatThemeData(),
          child: Scaffold(
            body: StreamSystemAttachmentPicker(controller: mockComposerController(), options: {option}),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Custom'));

    expect(tapped, isTrue);
  });

  testWidgets('StreamMessageComposer reports a file picked in the system picker that the upload rules refuse', (
    tester,
  ) async {
    _useFilePicker(_FakeFilePickerPlatform(picked: _FakePlatformFile('virus.exe')));
    useFakeRecordPlatform();
    final channel = composerChannel();
    final controller = StreamMessageComposerController(
      channel: channel,
      config: StreamMessageComposerConfig(
        fileStore: FakeFileStore(),
        attachmentValidator: const StreamAttachmentValidator(
          fileUploadConfig: UploadConfig(blockedFileExtensions: ['.exe']),
        ),
      ),
    );
    addTearDown(controller.dispose);
    Object? reported;

    await pumpComposer(
      tester,
      channel: channel,
      composer: StreamMessageComposer(
        controller: controller,
        useSystemAttachmentPicker: true,
        onError: (error, _) => reported = error,
      ),
    );
    await tester.tap(
      find.descendant(of: find.byType(DefaultStreamMessageComposerLeading), matching: find.byType(StreamButton)),
    );
    await tester.pumpAndSettle();
    await _tapUploadFile(tester);

    expect(reported, isA<AttachmentBlockedError>());
    expect(controller.value.attachments, isEmpty);
  });
}

Future<void> _pumpSystemPicker(
  WidgetTester tester,
  StreamMessageComposerController controller, {
  AddAttachmentsCallback? onAddAttachments,
  ErrorListener? onError,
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
              onAddAttachments: onAddAttachments ?? (_) async => true,
              onPollCreated: (_) {},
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
