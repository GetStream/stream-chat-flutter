// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../message_composer/fake_chat.dart';
import 'autocomplete_helpers.dart';

void main() {
  test('StreamMentionAutocompleteSource matches members by the start of a word of their name', () async {
    final channel = FakeChannel(
      members: [
        Member(user: _jane),
        Member(user: _john),
        Member(user: _benjo),
      ],
    );
    final composer = composerWith(channel, text: '@jo');

    final users = await _suggestedUsers(composer);

    expect(users, [_john]);
  });

  test('StreamMentionAutocompleteSource ignores accents', () async {
    final zoe = User(id: 'zoe', name: 'Zoë');
    final composer = composerWith(
      FakeChannel(members: [Member(user: zoe)]),
      text: '@zoe',
    );

    final users = await _suggestedUsers(composer);

    expect(users, [zoe]);
  });

  test('StreamMentionAutocompleteSource includes watchers', () async {
    final channel = FakeChannel(
      members: [Member(user: _jane)],
      watchers: [_john],
    );
    final composer = composerWith(channel, text: '@jo');

    final users = await _suggestedUsers(composer);

    expect(users, [_john]);
  });

  test('StreamMentionAutocompleteSource leaves out the current user', () async {
    final channel = FakeChannel(
      members: [
        Member(user: signedInUser),
        Member(user: _jane),
      ],
    );
    final composer = composerWith(channel, text: '@');

    final users = await _suggestedUsers(composer);

    expect(users, [_jane]);
  });

  test('StreamMentionAutocompleteSource searches members on the server when not all are known', () async {
    final channel = FakeChannel(members: [Member(user: _jane)], memberCount: 500);
    final composer = composerWith(channel, text: '@ja');

    await _options(composer);

    expect(channel.memberSearches, ['ja']);
  });

  test('StreamMentionAutocompleteSource matches every user of the app when includesAllAppUsers is set', () async {
    final channel = FakeChannel(client: FakeClient(users: [_john]));
    final composer = composerWith(channel, text: '@jo');

    final users = await _suggestedUsers(
      composer,
      source: const StreamMentionAutocompleteSource(includesAllAppUsers: true),
    );

    expect(users, [_john]);
  });

  test('StreamMentionAutocompleteSource matches the members a channel not created yet will be created with', () async {
    final channel = FakeChannel(
      created: false,
      client: FakeClient(users: [_jane, _john]),
      custom: const {
        'members': ['jane', 'me'],
      },
    );
    final composer = composerWith(channel, text: '@ja');

    final users = await _suggestedUsers(composer);

    expect(users, [_jane]);
  });

  test('StreamMentionAutocompleteSource queries the members of a channel not created yet once', () async {
    final client = FakeClient(users: [_jane, _john]);
    final channel = FakeChannel(
      created: false,
      client: client,
      custom: const {
        'members': ['jane', 'john'],
      },
    );
    await _suggestedUsers(composerWith(channel, text: '@j'));

    await _suggestedUsers(composerWith(channel, text: '@ja'));

    expect(client.userQueries, 1);
  });

  test('StreamMentionAutocompleteSource lists a member who is also watching once', () async {
    final channel = FakeChannel(
      members: [Member(userId: 'jane', user: _jane)],
      watchers: [_jane.copyWith(online: true)],
    );
    final composer = composerWith(channel, text: '@ja');

    final users = await _suggestedUsers(composer);

    expect(users.map((it) => it.id), ['jane']);
  });

  test('StreamMentionAutocompleteSource offers @here and @channel when the user may notify everyone', () async {
    final composer = composerWith(FakeChannel(), text: '@');

    final options = await _options(composer);

    expect(
      options,
      containsAll(const [MentionOption(StreamHereMention()), MentionOption(StreamChannelMention())]),
    );
  });

  test('StreamMentionAutocompleteSource leaves out @here and @channel without the right to notify everyone', () async {
    final composer = composerWith(FakeChannel(capabilities: const [ChannelCapability.sendMessage]), text: '@');

    final options = await _options(composer);

    expect(options.whereType<MentionOption>().map((it) => it.mention), isNot(contains(const StreamHereMention())));
  });

  test('StreamMentionAutocompleteSource offers roles when the user may notify them', () async {
    final role = _role('admins');
    final composer = composerWith(
      FakeChannel(client: FakeClient(roles: [role])),
      text: '@ad',
    );

    final options = await _options(composer);

    expect(options, contains(MentionOption(StreamRoleMention(role: role.name))));
  });

  test('StreamMentionAutocompleteSource leaves out roles without the right to notify them', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('admins')]),
      capabilities: const [ChannelCapability.sendMessage],
    );
    final composer = composerWith(channel, text: '@ad');

    final options = await _options(composer);

    expect(options.whereType<MentionOption>().map((it) => it.mention), isNot(contains(isA<StreamRoleMention>())));
  });

  test('StreamMentionAutocompleteSource searches the groups of the channel team', () async {
    final channel = FakeChannel(
      client: FakeClient(groups: [_group('team')]),
      team: 'blue',
    );
    final composer = composerWith(channel, text: '@te');

    await _options(composer);

    expect(channel.client.groupSearchTeams, ['blue']);
  });

  test(
    'StreamMentionAutocompleteSource offers @here and @channel only when what is typed starts them, in any case',
    () async {
      Future<List<StreamMention>> broadcasts(String text) async {
        final options = await _options(composerWith(FakeChannel(), text: text));
        return [
          for (final MentionOption(:mention) in options.whereType<MentionOption>())
            if (mention is StreamHereMention || mention is StreamChannelMention) mention,
        ];
      }

      expect(await broadcasts('@HE'), const [StreamHereMention()]);
      expect(await broadcasts('@chan'), const [StreamChannelMention()]);
      expect(await broadcasts('@channels'), isEmpty);
    },
  );

  test('StreamMentionAutocompleteSource searches no roles or groups before anything is typed', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('admins')], groups: [_group('team')]),
    );
    final composer = composerWith(channel, text: '@');

    await _options(composer);

    expect(channel.client.roleSearches, isEmpty);
    expect(channel.client.groupSearchTeams, isEmpty);
  });

  test('StreamMentionAutocompleteSource still offers people when the role and group searches fail', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('janitors')], failsSearches: true),
      members: [Member(user: _jane)],
    );
    final composer = composerWith(channel, text: '@ja');

    final users = await _suggestedUsers(composer);

    expect(users, [_jane]);
  });

  test('StreamMentionAutocompleteSource offers @here first, then roles, groups and people', () async {
    final hank = User(id: 'hank', name: 'Hank');
    final role = _role('hosts');
    final group = _group('helpers');
    final channel = FakeChannel(
      client: FakeClient(roles: [role], groups: [group]),
      members: [Member(user: hank)],
    );
    final composer = composerWith(channel, text: '@h');

    final options = await _options(composer);

    expect(options.whereType<MentionOption>().map((it) => it.mention).toList(), [
      const StreamHereMention(),
      StreamRoleMention(role: role.name),
      StreamGroupMention(userGroup: group),
      StreamUserMention(user: hank),
    ]);
  });

  group('StreamMentionAutocompleteSource matching known members', () {
    test('offers every member, sorted by name, for an empty query', () async {
      final charlie = User(id: '3', name: 'Charlie');
      final alice = User(id: '1', name: 'Alice');
      final bob = User(id: '2', name: 'Bob');

      final users = await _membersMatching([charlie, alice, bob], '');

      expect(users, [alice, bob, charlie]);
    });

    test('matches the start of a word, ignoring case', () async {
      final tommaso = User(id: 'tommaso', name: 'Tommaso');
      final thierry = User(id: 'thierry', name: 'Thierry');

      expect(await _membersMatching([tommaso, thierry], 'toM'), [tommaso]);
      expect(await _membersMatching([tommaso, thierry], 'THIER'), [thierry]);
    });

    test('needs every word of the query but the last to match in full', () async {
      final johnDoe = User(id: '1', name: 'John Doe');
      final johnDonovan = User(id: '2', name: 'John Donovan');
      final johnSmith = User(id: '3', name: 'John Smith');
      final members = [johnDoe, johnDonovan, johnSmith];

      expect(await _membersMatching(members, 'john do'), [johnDoe, johnDonovan]);
      expect(await _membersMatching(members, 'john doe'), [johnDoe]);
    });

    test('matches a member without a name by id', () async {
      final alice = User(id: 'alice');

      expect(await _membersMatching([alice], 'al'), [alice]);
    });

    test('ignores accents in the query', () async {
      final francois = User(id: 'fra', name: 'françois');

      expect(await _membersMatching([francois], 'franc'), [francois]);
    });

    test('sorts the matches by name', () async {
      final teamAlice = User(id: 't1', name: 'team alice');
      final teamBob = User(id: 't2', name: 'team bob');
      final teamCharlie = User(id: 't3', name: 'team charlie');

      final users = await _membersMatching([teamCharlie, teamAlice, teamBob], 'team');

      expect(users, [teamAlice, teamBob, teamCharlie]);
    });

    test('offers no one when no name matches', () async {
      final tommaso = User(id: 'tommaso', name: 'Tommaso');

      expect(await _membersMatching([tommaso], 'xyz'), isEmpty);
    });

    test('matches Cyrillic names, without transliterating', () async {
      final petyo = User(id: '42', name: 'Петьо');
      final dmitriy = User(id: '99', name: 'Дмитрий');

      expect(await _membersMatching([petyo, dmitriy], 'Пе'), [petyo]);
      expect(await _membersMatching([petyo, dmitriy], 'petyo'), isEmpty);
    });
  });
}

final _jane = User(id: 'jane', name: 'Jane');
final _john = User(id: 'john', name: 'John');
final _benjo = User(id: 'benjo', name: 'Benjo');

Role _role(String name) {
  return Role(name: name, custom: false, scopes: const [], createdAt: DateTime(2026), updatedAt: DateTime(2026));
}

UserGroup _group(String name) => UserGroup(id: name, name: name, createdAt: DateTime(2026), updatedAt: DateTime(2026));

const _mentions = StreamMentionAutocompleteSource();

// The options [source] offers for what was typed after the last `@`.
Future<List<StreamMessageComposerAutocompleteOption>> _options(
  StreamMessageComposerController composer, {
  StreamMentionAutocompleteSource source = _mentions,
}) {
  return searchAfter(composer, source, '@');
}

// The people [source] offers for what was typed after the last `@`.
Future<List<User>> _suggestedUsers(
  StreamMessageComposerController composer, {
  StreamMentionAutocompleteSource source = _mentions,
}) async {
  final options = await _options(composer, source: source);
  return [
    for (final MentionOption(:mention) in options.whereType<MentionOption>())
      if (mention case StreamUserMention(:final user)) user,
  ];
}

// The people offered for [query] in a channel whose only members are [users].
Future<List<User>> _membersMatching(List<User> users, String query) {
  final channel = FakeChannel(members: [for (final user in users) Member(user: user)]);
  return _suggestedUsers(composerWith(channel, text: '@$query'));
}
