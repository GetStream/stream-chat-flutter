import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records the text the app puts on the clipboard, while still passing every
/// platform call through to the device.
///
/// Asserts compare against [lastCopiedText] instead of reading the device
/// clipboard back. An emulator restored from a snapshot loses its host
/// clipboard bridge, which can replace the clip with an empty one, so a read
/// can come back `null` even though the app copied the right text.
abstract final class ClipboardRecorder {
  /// The text of the most recent `Clipboard.setData` call in this test, or
  /// `null` when the app hasn't copied anything yet.
  static String? lastCopiedText;

  /// Starts recording for the current test and stops when it ends.
  static void install(WidgetTester tester) {
    lastCopiedText = null;
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = SystemChannels.platform;
    messenger.setMockMessageHandler(channel.name, (message) async {
      if (message != null) {
        final call = channel.codec.decodeMethodCall(message);
        if (call.method == 'Clipboard.setData') {
          lastCopiedText = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
      }
      return messenger.delegate.send(channel.name, message);
    });
    addTearDown(() => messenger.setMockMessageHandler(channel.name, null));
  }
}
