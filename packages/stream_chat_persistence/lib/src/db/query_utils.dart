import 'dart:math' as math;

/// Splits [input] into chunks that fit a single `WHERE col IN (...)` query.
///
/// Older SQLite builds allow at most 999 `?` placeholders per statement, so an
/// unbounded id list fails with `too many SQL variables`. The default [size]
/// of 900 leaves room for other bound parameters in the same statement, such
/// as an `AND userId = ?` filter.
Iterable<List<T>> chunked<T>(List<T> input, [int size = 900]) sync* {
  if (size <= 0) {
    throw ArgumentError.value(size, 'size', 'must be greater than 0');
  }
  for (var i = 0; i < input.length; i += size) {
    yield input.sublist(i, math.min(i + size, input.length));
  }
}
