import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records the text the app copies, passing every platform call through.
///
/// Asserts read [lastCopiedText] rather than the device clipboard, which a
/// snapshot-restored emulator can empty.
abstract final class ClipboardRecorder {
  static String? get lastCopiedText => _lastCopiedText;
  static String? _lastCopiedText;

  static void clear() => _lastCopiedText = null;

  static void install(WidgetTester tester) {
    clear();
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = SystemChannels.platform;
    messenger.setMockMessageHandler(channel.name, (message) async {
      final reply = await messenger.delegate.send(channel.name, message);
      if (message != null && reply != null) {
        final call = channel.codec.decodeMethodCall(message);
        if (call.method == 'Clipboard.setData') {
          try {
            channel.codec.decodeEnvelope(reply);
            _lastCopiedText = (call.arguments as Map<Object?, Object?>)['text'] as String?;
          } on PlatformException {
            // The device rejected the copy, so there is nothing to record.
          }
        }
      }
      return reply;
    });
    addTearDown(() => messenger.setMockMessageHandler(channel.name, null));
  }
}
