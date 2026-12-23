import 'package:freezed_annotation/freezed_annotation.dart';

import '../message_mark.dart';

part 'query_message_marks_response.freezed.dart';

/// One page of the marks on a message.
///
/// See also:
///
///  * [StreamChatClient.queryMessageMarks], which returns it.
@freezed
class QueryMessageMarksResponse with _$QueryMessageMarksResponse {
  /// Creates a new [QueryMessageMarksResponse].
  const QueryMessageMarksResponse({
    required this.duration,
    required this.marks,
    this.next,
  });

  /// How long the request took to handle, such as `4.21ms`.
  final String duration;

  /// The marks on this page, newest first.
  final List<MessageMark> marks;

  /// The cursor for the next page, or null on the last page.
  final String? next;
}
