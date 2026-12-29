/// @docImport '../api/responses.dart';
/// @docImport 'search_all_query.dart';
library;

import 'package:equatable/equatable.dart';

import 'channel_model.dart';
import 'message.dart';

/// A message matching a search, with the channel it belongs to.
///
/// See also:
///
///  * [SearchAllResponse.messages], which holds these.
final class SearchMessageResult extends Equatable {
  /// Creates a new [SearchMessageResult].
  const SearchMessageResult({
    required this.message,
    this.channel,
  });

  /// Creates a new instance from [json].
  factory SearchMessageResult.fromJson(Map<String, dynamic> json) {
    final messageJson = {...json['message'] as Map<String, dynamic>};
    final channelJson = messageJson.remove('channel') as Map<String, dynamic>?;

    return SearchMessageResult(
      message: Message.fromJson(messageJson),
      channel: channelJson == null ? null : ChannelModel.fromJson(channelJson),
    );
  }

  /// The matching message.
  final Message message;

  /// The channel the message belongs to, or null when it is not known.
  ///
  /// It has members only when [SearchAllQuery.messagesIncludeMembers] is true.
  final ChannelModel? channel;

  @override
  List<Object?> get props => [message, channel];
}
