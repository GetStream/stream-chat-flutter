/// @docImport '../../client/client.dart';
/// @docImport '../api/responses.dart';
library;

import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import 'search_all.dart';

/// A query that searches messages, users and channels for [text] at once.
///
/// Messages match when their text contains the words of [text], and users when
/// their name does. Channels match when the current user is a member and their
/// name contains the words. In names, the last word can be incomplete.
///
/// ```dart
/// const query = SearchAllQuery(text: 'mateo');
///
/// final page = await client.searchAll(query);
/// final next = page.messages?.next;
/// if (next != null) {
///   final nextMessages = await client.searchAll(
///     query.copyWith(
///       entities: {SearchAllEntity.messages},
///       next: {SearchAllEntity.messages: next},
///     ),
///   );
/// }
/// ```
///
/// See also:
///
///  * [StreamChatClient.searchAll], which runs this query.
///  * [SearchAllResponse], which holds the results.
@immutable
final class SearchAllQuery extends Equatable {
  /// Creates a query that searches for [text].
  const SearchAllQuery({
    required this.text,
    this.entities,
    this.limit,
    this.next,
    this.channelsMatchMemberNames = false,
    this.messagesIncludeMembers = false,
  });

  /// The text to search for, between 1 and 80 Unicode code points once trimmed.
  final String text;

  /// The kinds of result to search for, or null for all of them.
  ///
  /// Must not be empty. The response holds a [SearchAllSection] for each one
  /// searched.
  final Set<SearchAllEntity>? entities;

  /// The number of results in each section, from 1 to 30, or null for 10.
  final int? limit;

  /// The cursors of the pages to get, or null for each section's first page.
  ///
  /// Each is taken from [SearchAllSection.next] of the previous page, under
  /// that section's [SearchAllEntity]. A section without a cursor starts from
  /// its first page.
  final Map<SearchAllEntity, String>? next;

  /// Whether channels also match by the names of their members.
  ///
  /// A channel matches when one of its members' names contains the words of
  /// [text], the current user's included. This finds channels that have no
  /// name, such as a direct conversation.
  final bool channelsMatchMemberNames;

  /// Whether the channel of each matching message comes with its members.
  ///
  /// At most four of them are included.
  final bool messagesIncludeMembers;

  /// Returns a copy with the given fields replaced.
  ///
  /// The cursors in [next] belong to the current [text]. To search for another
  /// text, pass an empty map as [next] to start from the first page.
  SearchAllQuery copyWith({
    String? text,
    Set<SearchAllEntity>? entities,
    int? limit,
    Map<SearchAllEntity, String>? next,
    bool? channelsMatchMemberNames,
    bool? messagesIncludeMembers,
  }) {
    return SearchAllQuery(
      text: text ?? this.text,
      entities: entities ?? this.entities,
      limit: limit ?? this.limit,
      next: next ?? this.next,
      channelsMatchMemberNames: channelsMatchMemberNames ?? this.channelsMatchMemberNames,
      messagesIncludeMembers: messagesIncludeMembers ?? this.messagesIncludeMembers,
    );
  }

  @override
  List<Object?> get props => [
    text,
    entities,
    limit,
    next,
    channelsMatchMemberNames,
    messagesIncludeMembers,
  ];
}
