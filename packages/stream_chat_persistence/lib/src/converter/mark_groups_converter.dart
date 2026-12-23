import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:stream_chat/stream_chat.dart';

import '../codec/mark_codec.dart';

/// Stores [Message.markGroups] as json in a [String] column.
class MarkGroupsConverter extends TypeConverter<Map<MessageMarkType, MarkGroup>, String> {
  @override
  Map<MessageMarkType, MarkGroup> fromSql(String fromDb) {
    final json = jsonDecode(fromDb) as Map<String, dynamic>;
    return json.map(
      (type, group) {
        final markGroup = markGroupFromData(group as Map<String, Object?>);
        return MapEntry(MessageMarkType(type), markGroup);
      },
    );
  }

  @override
  String toSql(Map<MessageMarkType, MarkGroup> value) {
    final json = value.map((type, group) => MapEntry(type, group.toData()));
    return jsonEncode(json);
  }
}
