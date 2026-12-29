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
    this.matchedTerms = const [],
  });

  /// Creates a new instance from [json].
  factory SearchMessageResult.fromJson(Map<String, dynamic> json) {
    final messageJson = {...json['message'] as Map<String, dynamic>};
    final channelJson = messageJson.remove('channel') as Map<String, dynamic>?;
    final matchedTerms = json['matched_terms'] as List<dynamic>?;

    return SearchMessageResult(
      message: Message.fromJson(messageJson),
      channel: channelJson == null ? null : ChannelModel.fromJson(channelJson),
      matchedTerms: [...?matchedTerms?.cast<String>()],
    );
  }

  /// The matching message.
  final Message message;

  /// The channel the message belongs to, or null when it is not known.
  ///
  /// It has members only when [SearchAllQuery.messagesIncludeMembers] is true.
  final ChannelModel? channel;

  /// The words of the message text that matched the search, in lowercase.
  ///
  /// They can differ from the searched words, such as "party" for a search of
  /// "parties". Empty when the API doesn't say which words matched.
  final List<String> matchedTerms;

  @override
  List<Object?> get props => [message, channel, matchedTerms];
}
