import 'dart:async';

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../message_composer/stream_mention.dart';
import 'internal/message_composer_mention_search.dart';
import 'stream_message_composer_autocomplete_source.dart';

part 'stream_mention_autocomplete_source.freezed.dart';

/// An option to mention someone or something.
@freezed
final class MentionOption extends StreamMessageComposerAutocompleteOption with _$MentionOption {
  /// Creates an option to mention [mention].
  const MentionOption(this.mention);

  /// The mention offered.
  @override
  final StreamMention mention;
}

/// The source of mentions, typed after `@` in the SDK's composer.
///
/// It offers people, roles, groups, `@here` and `@channel`.
/// People are the channel's members and watchers, matched by name, or every
/// user of the app if [includesAllAppUsers] is true. Before the channel
/// exists, they are the members it will be created with. Roles, groups,
/// `@here` and `@channel` are offered when the current user may notify them.
base class StreamMentionAutocompleteSource extends StreamMessageComposerAutocompleteSource {
  /// Creates the mention source.
  const StreamMentionAutocompleteSource({
    this.limit = 10,
    this.includesAllAppUsers = false,
  });

  /// The most people a search returns.
  final int limit;

  /// Whether every user of the app can be mentioned, not only members.
  final bool includesAllAppUsers;

  @override
  Future<List<StreamMessageComposerAutocompleteOption>> search(
    StreamMessageComposerAutocompleteQuery query,
  ) async {
    final channel = query.channel;
    final text = query.text;
    final (roles, groups, users) = await (
      _roles(channel, text),
      _groups(channel, text),
      _users(channel, text),
    ).wait;
    final normalized = text.toLowerCase();
    bool matches(String word) => word.startsWith(normalized);
    final exists = channel.state != null;
    final offersChannel = exists && channel.canNotifyChannel && matches('channel');
    final offersHere = exists && channel.canNotifyHere && matches('here');

    return [
      if (offersChannel) const MentionOption(StreamChannelMention()),
      if (offersHere) const MentionOption(StreamHereMention()),
      ...roles.map((it) => MentionOption(StreamRoleMention(role: it.name))),
      ...groups.map((it) => MentionOption(StreamGroupMention(userGroup: it))),
      ...users.map((it) => MentionOption(StreamUserMention(user: it))),
    ];
  }

  Future<List<Role>> _roles(Channel channel, String text) async {
    if (text.isEmpty || channel.state == null || !channel.canNotifyRole) {
      return const [];
    }
    final result = await channel.client.searchRoles(text);
    return result.map((it) => it.roles).getOrDefault(const []);
  }

  Future<List<UserGroup>> _groups(Channel channel, String text) async {
    if (text.isEmpty || channel.state == null || !channel.canNotifyGroup) {
      return const [];
    }
    final result = await channel.client.searchUserGroups(
      text,
      teamId: channel.team,
    );
    return result.map((it) => it.userGroups).getOrDefault(const []);
  }

  // A failed search offers no people, rather than failing the whole list.
  Future<List<User>> _users(Channel channel, String text) async {
    final currentUserId = channel.client.state.currentUser?.id;
    final result = await runSafely(() => _candidates(channel, text));
    final users = result.getOrDefault(const <User>[]);
    return users.where((it) => it.id != currentUserId).take(limit).toList();
  }

  Future<Iterable<User>> _candidates(Channel channel, String text) async {
    final client = channel.client;
    if (includesAllAppUsers) {
      final response = await client.queryUsers(
        filter: text.isEmpty
            ? null
            : UserFilter.or([
                UserFilter.autoComplete(UserFilterField.id, text),
                UserFilter.autoComplete(UserFilterField.name, text),
              ]),
        sort: [UserSort.asc(UserSortField.id)],
        pagination: PaginationParams(limit: limit + 1),
      );
      return response.users;
    }

    final state = channel.state;
    if (state == null) {
      final pendingIds = switch (channel.custom['members']) {
        final List<Object?> ids => ids.whereType<String>().toList(),
        _ => const <String>[],
      };
      if (pendingIds.isEmpty) return const [];
      // Fetched once: the client keeps the users it queried.
      final known = [for (final id in pendingIds) ?client.state.users[id]];
      if (known.length == pendingIds.length) {
        return searchForMention(known, text);
      }
      final response = await client.queryUsers(
        filter: UserFilter.in_(UserFilterField.id, pendingIds),
      );
      return searchForMention(response.users, text);
    }

    // Every member is already known: match them, and the watchers, here, each
    // person once.
    final members = state.members;
    if (channel.memberCount == members.length) {
      final known = <String, User>{
        for (final user in state.watchers) user.id: user,
        for (final member in members) ?member.user?.id: ?member.user,
      };
      return searchForMention(known.values, text);
    }

    final byName = MemberFilter.autoComplete(MemberFilterField.name, text);
    final response = await channel.queryMembers(
      filter: text.isEmpty ? null : byName,
      pagination: PaginationParams(limit: limit + 1),
    );
    return response.members.map((it) => it.user).nonNulls;
  }
}
