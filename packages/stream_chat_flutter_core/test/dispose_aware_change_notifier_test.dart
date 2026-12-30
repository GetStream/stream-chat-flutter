// ignore_for_file: invalid_use_of_protected_member

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/src/paged_value_notifier.dart';

void main() {
  test('notifyListeners after dispose does nothing', () {
    final notifier = _Notifier()..dispose();

    expect(notifier.notifyListeners, returnsNormally);
  });

  test('disposed is false until dispose is called, then true', () {
    final notifier = _Notifier();
    final before = notifier.disposed;

    notifier.dispose();

    expect((before, notifier.disposed), (false, true));
  });
}

class _Notifier extends ChangeNotifier with DisposeAwareChangeNotifier {}
