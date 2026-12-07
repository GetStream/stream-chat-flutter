import '../../../open_api/api.dart' as api;
import '../../core/models/mark_group.dart';
import '../../core/models/message_mark.dart';
import '../../core/models/own_mark.dart';

/// Maps a generated [api.MarkGroupResponse] to a [MarkGroup].
extension MarkGroupResponseMapper on api.MarkGroupResponse {
  /// Converts this response into a [MarkGroup].
  MarkGroup toModel() => MarkGroup(
    count: count,
    latestBy: [for (final marker in latestBy) marker.toModel()],
  );
}

/// Maps a generated [api.MessageMarkerResponse] to a [MessageMarker].
extension MessageMarkerResponseMapper on api.MessageMarkerResponse {
  /// Converts this response into a [MessageMarker].
  MessageMarker toModel() => MessageMarker(userId: userId, createdAt: createdAt);
}

/// Maps a generated [api.OwnMarkResponse] to an [OwnMark].
extension OwnMarkResponseMapper on api.OwnMarkResponse {
  /// Converts this response into an [OwnMark].
  OwnMark toModel() => OwnMark(type: MessageMarkType(type), createdAt: createdAt);
}
