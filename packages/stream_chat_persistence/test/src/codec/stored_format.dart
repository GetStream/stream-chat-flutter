import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';

/// Expects [actual] to encode to exactly the JSON text [expected] does, so
/// the order of the keys is pinned along with their values.
void expectStored(Object? actual, Object? expected) => expect(jsonEncode(actual), jsonEncode(expected));
