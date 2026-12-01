import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

/// Records the text the app copies, passing every platform call through.
///
/// Asserts read [lastCopiedText] rather than the device clipboard, which a
/// snapshot-restored emulator can empty.
abstract final class ClipboardRecorder {
  /// The text the app last copied in this test, or null if it copied none.
  static String? get lastCopiedText => _lastCopiedText;
  static String? _lastCopiedText;

  /// Forgets the last copy, so a later assert has to see a new one.
  static void clear() => _lastCopiedText = null;

  /// Starts recording for the current test and stops when it ends.
  static void install(WidgetTester tester) {
    clear();
    final messenger = tester.binding.defaultBinaryMessenger;
    const channel = SystemChannels.platform;
    messenger.setMockMessageHandler(channel.name, (message) async {
      if (message != null) {
        final call = channel.codec.decodeMethodCall(message);
        if (call.method == 'Clipboard.setData') {
          _lastCopiedText = (call.arguments as Map<Object?, Object?>)['text'] as String?;
        }
      }
      return messenger.delegate.send(channel.name, message);
    });
    addTearDown(() => messenger.setMockMessageHandler(channel.name, null));
  }
}
