/// @docImport 'stream_command_trigger.dart';
library;

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show normalizeStringForSort, runSafely;

import '../../stream_mention.dart';
import '../../stream_message_composer_controller.dart';
import '../stream_autocomplete_query.dart';
import '../stream_autocomplete_trigger.dart';

/// Suggests who or what to mention after `@`.
///
/// By default, `@` opens suggestions only at the start of the text or after
/// whitespace, so an email address doesn't open them.
///
/// The people suggested are the channel's members and watchers, every user
/// of the app when [includeAllAppUsers] is true, or, before the channel
/// exists, the members it will be created with. Roles, groups, `@here` and
/// `@channel` are offered when the current user is allowed to notify them.
///
/// A failed lookup only leaves its options out.
///
/// See also:
///
///  * [StreamCommandTrigger], which suggests commands after `/`.
base class StreamMentionTrigger extends StreamAutocompleteTrigger<StreamMention> {
  /// Creates the mention trigger.
  const StreamMentionTrigger({
    this.includeAllAppUsers = false,
    this.limit = 10,
    super.onlyAtStart,
    super.onlyAfterSpace = true,
    super.minQueryLength,
    super.debounce,
  }) : super(character: '@');

  /// Whether every user of the app can be mentioned, not only members.
  final bool includeAllAppUsers;

  /// The maximum number of people a search returns.
  final int limit;

  @override
  Future<List<StreamMention>> search(
    StreamAutocompleteQuery query,
    StreamMessageComposerController controller,
  ) async {
    final channel = controller.channel;
    final text = query.text;
    final rolesFuture = _searchRoles(channel, text);
    final groupsFuture = _searchGroups(channel, text);
    final users = await _searchUsers(channel, text);
    final (roles, groups) = await (rolesFuture, groupsFuture).wait;
    final normalized = text.toLowerCase();
    bool matches(String word) => word.startsWith(normalized);
    final exists = channel.state != null;
    final offersChannel = exists && channel.canNotifyChannel && matches('channel');
    final offersHere = exists && channel.canNotifyHere && matches('here');

    return [
      if (offersChannel) const StreamChannelMention(),
      if (offersHere) const StreamHereMention(),
      ...roles.map((it) => StreamRoleMention(role: it.name)),
      ...groups.map((it) => StreamGroupMention(userGroup: it)),
      ...users.map((it) => StreamUserMention(user: it)),
    ];
  }

  /// Adds [option] as a mention, and writes its name after the `@`.
  @override
  void select(
    StreamMention option,
    StreamMessageComposerController controller,
  ) {
    controller.addMention(option);
    controller.acceptSuggestion(option.display);
  }

  Future<List<Role>> _searchRoles(Channel channel, String text) async {
    if (text.isEmpty || channel.state == null || !channel.canNotifyRole) {
      return const [];
    }
    final result = await channel.client.searchRoles(text);
    return result.map((it) => it.roles).getOrDefault(const []);
  }

  Future<List<UserGroup>> _searchGroups(Channel channel, String text) async {
    if (text.isEmpty || channel.state == null || !channel.canNotifyGroup) {
      return const [];
    }
    final result = await channel.client.searchUserGroups(
      text,
      teamId: channel.team,
    );
    return result.map((it) => it.userGroups).getOrDefault(const []);
  }

  Future<List<User>> _searchUsers(Channel channel, String text) async {
    final currentUserId = channel.client.state.currentUser?.id;
    final result = await runSafely(() => _findCandidates(channel, text));
    final users = result.getOrDefault(const []);
    return users.where((it) => it.id != currentUserId).take(limit).toList();
  }

  Future<Iterable<User>> _findCandidates(Channel channel, String text) async {
    final client = channel.client;
    if (includeAllAppUsers) {
      final byIdOrName = UserFilter.or([
        UserFilter.autoComplete(UserFilterField.id, text),
        UserFilter.autoComplete(UserFilterField.name, text),
      ]);
      final response = await client.queryUsers(
        filter: text.isEmpty ? null : byIdOrName,
        sort: [UserSort.asc(UserSortField.id)],
        pagination: PaginationParams(limit: limit + 1),
      );
      return response.users;
    }

    final state = channel.state;
    if (state == null) {
      final members = channel.custom['members'].safeCast<List<Object?>>();
      final pendingIds = [...?members?.whereType<String>()];
      if (pendingIds.isEmpty) return const [];
      final known = [for (final id in pendingIds) ?client.state.users[id]];
      if (known.length == pendingIds.length) {
        return _matchUsers(known, text);
      }
      final response = await client.queryUsers(
        filter: UserFilter.in_(UserFilterField.id, pendingIds),
      );
      return _matchUsers(response.users, text);
    }

    final members = state.members;
    final allMembersLoaded = channel.memberCount == members.length;
    if (allMembersLoaded) {
      final known = <String, User>{
        for (final user in state.watchers) user.id: user,
        for (final member in members) ?member.user?.id: ?member.user,
      };
      return _matchUsers(known.values, text);
    }

    final byName = MemberFilter.autoComplete(MemberFilterField.name, text);
    final response = await channel.queryMembers(
      filter: text.isEmpty ? null : byName,
      pagination: PaginationParams(limit: limit + 1),
    );
    return response.members.map((it) => it.user).nonNulls;
  }

  // Matches words of a name (or id), ignoring accents and case, and sorts by
  // name. Every query word but the last must match a whole word; the last may
  // be a prefix.
  static List<User> _matchUsers(Iterable<User> users, String query) {
    final queryTokens = _tokenize(normalizeStringForSort(query));
    return users
        .map((user) => (user: user, name: normalizeStringForSort(user.nameOrId)))
        .where((it) => _matchesName(queryTokens, it.name))
        .sortedBy((it) => it.name)
        .map((it) => it.user)
        .toList();
  }

  static bool _matchesName(List<String> queryTokens, String name) {
    if (queryTokens.isEmpty) return true;
    final nameTokens = _tokenize(name);
    final words = queryTokens.take(queryTokens.length - 1);
    if (!words.every(nameTokens.contains)) return false;
    return nameTokens.any((it) => it.startsWith(queryTokens.last));
  }

  static final _whitespacePattern = RegExp(r'\s+');

  static List<String> _tokenize(String value) {
    return value.split(_whitespacePattern).where((it) => it.isNotEmpty).toList();
  }
}
