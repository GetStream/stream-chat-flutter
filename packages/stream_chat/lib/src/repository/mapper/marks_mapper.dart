import '../../../open_api/api.dart' as api;
import '../../core/models/mark_group.dart';
import '../../core/models/message_mark.dart';
import '../../core/models/own_mark.dart';
import '../../core/models/response/query_message_marks_response.dart';
import '../../core/models/response/send_message_mark_response.dart';
import 'users_mapper.dart';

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

/// Maps a generated [api.MessageMarkResponse] to a [MessageMark].
extension MessageMarkResponseMapper on api.MessageMarkResponse {
  /// Converts this response into a [MessageMark].
  MessageMark toModel() => MessageMark(
    type: MessageMarkType(type),
    messageId: messageId,
    userId: userId,
    createdAt: createdAt,
  );
}

/// Maps a generated [api.MessageMarkWithUserResponse] to a [MessageMark].
extension MessageMarkWithUserResponseMapper on api.MessageMarkWithUserResponse {
  /// Converts this response into a [MessageMark].
  MessageMark toModel() => MessageMark(
    type: MessageMarkType(type),
    messageId: messageId,
    userId: userId,
    user: user.toModel(),
    createdAt: createdAt,
  );
}

/// Maps a generated [api.CreateMessageMarkResponse] to a
/// [SendMessageMarkResponse].
extension CreateMessageMarkResponseMapper on api.CreateMessageMarkResponse {
  /// Converts this response into a [SendMessageMarkResponse].
  SendMessageMarkResponse toModel() => SendMessageMarkResponse(
    duration: duration,
    mark: mark.toModel(),
    created: created,
  );
}

/// Maps a generated [api.QueryMessageMarksResponse] to a
/// [QueryMessageMarksResponse].
extension QueryMessageMarksResponseMapper on api.QueryMessageMarksResponse {
  /// Converts this response into a [QueryMessageMarksResponse].
  QueryMessageMarksResponse toModel() => QueryMessageMarksResponse(
    duration: duration,
    marks: [for (final mark in marks) mark.toModel()],
    next: next,
  );
}
