import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/src/video/video_thumbnail_image.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_thumbnail/stream_thumbnail.dart';

Future<void> _pumpThumbnail(WidgetTester tester, Attachment video) {
  return tester.pumpWidget(
    MaterialApp(
      home: StreamChatTheme(
        data: StreamChatThemeData(),
        child: StreamVideoAttachmentThumbnail(video: video, width: 100, height: 100),
      ),
    ),
  );
}

StreamThumbnailSource? _thumbnailSource(WidgetTester tester) {
  final image = tester.widget<Image>(find.byType(Image)).image;
  return image is StreamVideoThumbnailImage ? image.source : null;
}

/// The channel `stream_thumbnail` asks the platform for thumbnail bytes on.
///
/// The tests answer it, so no thumbnail is left waiting on a platform that
/// never replies until its time limit.
const _thumbnailDataChannel = 'dev.flutter.pigeon.stream_thumbnail.StreamThumbnailHostApi.thumbnailData';

void main() {
  TestDefaultBinaryMessenger messenger() => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  setUp(() {
    messenger().setMockMessageHandler(
      _thumbnailDataChannel,
      (_) async => const StandardMessageCodec().encodeMessage(<Object?>[Uint8List(0)]),
    );
  });
  tearDown(() => messenger().setMockMessageHandler(_thumbnailDataChannel, null));

  testWidgets('a video with only an asset URL is thumbnailed from the network', (tester) async {
    await _pumpThumbnail(tester, Attachment(type: 'video', assetUrl: 'https://cdn.example.com/a.mp4'));

    expect(_thumbnailSource(tester), StreamThumbnailSource.network(Uri.parse('https://cdn.example.com/a.mp4')));
  });

  testWidgets('a video still uploading is thumbnailed from its local file', (tester) async {
    await _pumpThumbnail(
      tester,
      Attachment(
        type: 'video',
        file: AttachmentFile(path: '/videos/a.mp4', size: 100),
        uploadState: const UploadState.inProgress(uploaded: 10, total: 100),
      ),
    );

    expect(_thumbnailSource(tester), StreamThumbnailSource.file('/videos/a.mp4'));
  });

  testWidgets('an uploaded video is thumbnailed from its asset URL even when it names a file', (tester) async {
    await _pumpThumbnail(
      tester,
      Attachment(
        type: 'video',
        assetUrl: 'https://cdn.example.com/a.mp4',
        file: AttachmentFile(path: '/videos/a.mp4', size: 100),
        uploadState: const UploadState.success(),
      ),
    );

    expect(_thumbnailSource(tester), StreamThumbnailSource.network(Uri.parse('https://cdn.example.com/a.mp4')));
  });

  testWidgets('a video whose asset URL cannot be parsed shows the error placeholder', (tester) async {
    await _pumpThumbnail(tester, Attachment(type: 'video', assetUrl: 'http://[invalid'));

    expect(find.byType(StreamImageErrorPlaceholder), findsOneWidget);
  });

  testWidgets('a video with neither a file nor an asset URL shows the error placeholder', (tester) async {
    await _pumpThumbnail(tester, Attachment(type: 'video'));

    expect(find.byType(StreamImageErrorPlaceholder), findsOneWidget);
  });
}
