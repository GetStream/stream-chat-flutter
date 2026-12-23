import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:stream_chat/stream_chat.dart';

import '../codec/reaction_group_codec.dart';
import 'converter.dart';

/// A [TypeConverter] that stores a message's [ReactionGroup]s as JSON text.
class ReactionGroupsConverter extends MapConverter<ReactionGroup> {
  @override
  Map<String, ReactionGroup> fromSql(String fromDb) {
    final json = jsonDecode(fromDb) as Map<String, dynamic>;
    return json.map(
      (key, e) {
        final group = reactionGroupFromData(e as Map<String, Object?>);
        return MapEntry(key, group);
      },
    );
  }

  @override
  String toSql(Map<String, ReactionGroup> value) {
    return jsonEncode(
      value.map(
        (k, e) => MapEntry(k, e.toData()),
      ),
    );
  }
}
