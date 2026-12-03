import 'package:collection/collection.dart';
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show normalizeStringForSort;

/// The [users] whose name matches [query].
///
/// Every word of the query but the last must equal a word of the name, and
/// the last must start one. Accents and case are ignored, a user without a
/// name is matched by id, and the result is sorted by name.
@internal
List<User> searchForMention(Iterable<User> users, String query) {
  final queryTokens = _tokenize(normalizeStringForSort(query));
  return users
      .map((user) => (user: user, name: normalizeStringForSort(user.name)))
      .where((it) => _matches(queryTokens, it.name))
      .sortedBy((it) => it.name)
      .map((it) => it.user)
      .toList();
}

bool _matches(List<String> queryTokens, String name) {
  if (queryTokens.isEmpty) return true;
  final nameTokens = _tokenize(name);
  final words = queryTokens.take(queryTokens.length - 1);
  if (!words.every(nameTokens.contains)) return false;
  return nameTokens.any((it) => it.startsWith(queryTokens.last));
}

List<String> _tokenize(String value) {
  return value.split(_whitespacePattern).where((it) => it.isNotEmpty).toList();
}

final _whitespacePattern = RegExp(r'\s+');
