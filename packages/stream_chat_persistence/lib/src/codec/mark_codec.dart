import 'package:stream_chat/stream_chat.dart';

/// Writes a [MarkGroup] in the format the local database stores.
extension MarkGroupData on MarkGroup {
  /// Serializes this group, its latest markers included.
  Map<String, Object?> toData() => {
    'count': count,
    'latest_by': [...latestBy.map((it) => it.toData())],
  };
}

/// Reads a [MarkGroup] written by [MarkGroupData.toData].
///
/// A missing count reads as zero and missing markers as none.
MarkGroup markGroupFromData(Map<String, Object?> data) => MarkGroup(
  count: (data['count'] as num?)?.toInt() ?? 0,
  latestBy: [
    ...?(data['latest_by'] as List<Object?>?)?.map((it) => messageMarkerFromData(it! as Map<String, Object?>)),
  ],
);

/// Writes a [MessageMarker] in the format the local database stores.
extension MessageMarkerData on MessageMarker {
  /// Serializes who marked the message and when.
  Map<String, Object?> toData() => {
    'user_id': userId,
    'created_at': createdAt.toIso8601String(),
  };
}

/// Reads a [MessageMarker] written by [MessageMarkerData.toData].
MessageMarker messageMarkerFromData(Map<String, Object?> data) => MessageMarker(
  userId: data['user_id']! as String,
  createdAt: DateTime.parse(data['created_at']! as String),
);

/// Writes an [OwnMark] in the format the local database stores.
extension OwnMarkData on OwnMark {
  /// Serializes the mark's type and when it was put.
  Map<String, Object?> toData() => {
    'type': type,
    'created_at': createdAt.toIso8601String(),
  };
}

/// Reads an [OwnMark] written by [OwnMarkData.toData].
OwnMark ownMarkFromData(Map<String, Object?> data) => OwnMark(
  type: data['type']! as MessageMarkType,
  createdAt: DateTime.parse(data['created_at']! as String),
);
