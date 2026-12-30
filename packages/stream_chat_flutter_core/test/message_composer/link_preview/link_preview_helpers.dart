import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';

/// Long enough for typing to settle past the link-preview debounce.
const pastDebounce = Duration(seconds: 1);

/// The error a preview fetch fails with, as when the server has no preview.
const previewError = StreamApiException(statusCode: 400, message: 'no preview');

/// A preview of `https://getstream.io` titled [title].
OGAttachmentResponse previewOf(String title) {
  return OGAttachmentResponse(duration: '1ms', ogScrapeUrl: 'https://getstream.io', title: title);
}

/// A composer on [channel] with [config], disposed when the test ends.
StreamMessageComposerController linkPreviewComposer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
}) {
  final composer = StreamMessageComposerController(channel: channel, config: config);
  addTearDown(composer.dispose);
  return composer;
}
