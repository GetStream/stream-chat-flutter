// ignore_for_file: cascade_invocations

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../../fake_chat.dart';
import '../autocomplete_helpers.dart';

void main() {
  test('StreamMentionTrigger matches members by the start of a word of their name', () async {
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

  test('StreamMentionTrigger ignores accents', () async {
    final zoe = User(id: 'zoe', name: 'Zoë');
    final composer = composerWith(
      FakeChannel(members: [Member(user: zoe)]),
      text: '@zoe',
    );

    final users = await _suggestedUsers(composer);

    expect(users, [zoe]);
  });

  test('StreamMentionTrigger includes watchers', () async {
    final channel = FakeChannel(
      members: [Member(user: _jane)],
      watchers: [_john],
    );
    final composer = composerWith(channel, text: '@jo');

    final users = await _suggestedUsers(composer);

    expect(users, [_john]);
  });

  test('StreamMentionTrigger leaves out the current user', () async {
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

  test('StreamMentionTrigger searches members on the server when not all are known', () async {
    final channel = FakeChannel(members: [Member(user: _jane)], memberCount: 500);
    final composer = composerWith(channel, text: '@ja');

    await _options(composer);

    expect(channel.memberSearches, ['ja']);
  });

  test('StreamMentionTrigger searches members on the server when their count is unknown', () async {
    final channel = FakeChannel(members: [Member(user: _jane)])..memberCount = null;
    final composer = composerWith(channel, text: '@ja');

    await _options(composer);

    expect(channel.memberSearches, ['ja']);
  });

  test('StreamMentionTrigger searches no members on the server when every member is known', () async {
    final channel = FakeChannel(members: [Member(user: _jane)]);
    final composer = composerWith(channel, text: '@ja');

    await _options(composer);

    expect(channel.memberSearches, isEmpty);
  });

  test('StreamMentionTrigger keeps the order of the members found on the server', () async {
    final channel = FakeChannel(
      members: [
        Member(user: _john),
        Member(user: _jane),
      ],
      memberCount: 500,
    );
    final composer = composerWith(channel, text: '@');

    final users = await _suggestedUsers(composer);

    expect(users, [_john, _jane]);
  });

  test('StreamMentionTrigger matches every user of the app when includeAllAppUsers is set', () async {
    final channel = FakeChannel(client: FakeClient(users: [_john]));
    final composer = composerWith(channel, text: '@jo');

    final users = await _suggestedUsers(
      composer,
      trigger: const StreamMentionTrigger(includeAllAppUsers: true),
    );

    expect(users, [_john]);
  });

  test('StreamMentionTrigger matches the members a channel not created yet will be created with', () async {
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

  test('StreamMentionTrigger queries the members of a channel not created yet once', () async {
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

  test('StreamMentionTrigger lists a member who is also watching once', () async {
    final channel = FakeChannel(
      members: [Member(userId: 'jane', user: _jane)],
      watchers: [_jane.copyWith(online: true)],
    );
    final composer = composerWith(channel, text: '@ja');

    final users = await _suggestedUsers(composer);

    expect(users.map((it) => it.id), ['jane']);
  });

  test('StreamMentionTrigger offers @here and @channel when the user may notify everyone', () async {
    final composer = composerWith(FakeChannel(), text: '@');

    final options = await _options(composer);

    expect(
      options,
      containsAll(const [StreamHereMention(), StreamChannelMention()]),
    );
  });

  test('StreamMentionTrigger leaves out @here and @channel without the right to notify everyone', () async {
    final composer = composerWith(FakeChannel(capabilities: const [ChannelCapability.sendMessage]), text: '@');

    final options = await _options(composer);

    expect(options, isNot(contains(const StreamHereMention())));
  });

  test('StreamMentionTrigger offers @channel alone when the user may notify only the channel', () async {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage, ChannelCapability.notifyChannel]);
    final composer = composerWith(channel, text: '@');

    final options = await _options(composer);

    expect(options, contains(const StreamChannelMention()));
    expect(options, isNot(contains(const StreamHereMention())));
  });

  test('StreamMentionTrigger offers @here alone when the user may notify only who is here', () async {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage, ChannelCapability.notifyHere]);
    final composer = composerWith(channel, text: '@');

    final options = await _options(composer);

    expect(options, contains(const StreamHereMention()));
    expect(options, isNot(contains(const StreamChannelMention())));
  });

  test('StreamMentionTrigger offers roles when the user may notify them', () async {
    final role = _role('admins');
    final composer = composerWith(
      FakeChannel(client: FakeClient(roles: [role])),
      text: '@ad',
    );

    final options = await _options(composer);

    expect(options, contains(StreamRoleMention(role: role.name)));
  });

  test('StreamMentionTrigger leaves out roles without the right to notify them', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('admins')]),
      capabilities: const [ChannelCapability.sendMessage],
    );
    final composer = composerWith(channel, text: '@ad');

    final options = await _options(composer);

    expect(options, isNot(contains(isA<StreamRoleMention>())));
  });

  test('StreamMentionTrigger searches no groups without the right to notify them', () async {
    final channel = FakeChannel(
      client: FakeClient(groups: [_group('team')]),
      capabilities: const [ChannelCapability.sendMessage],
    );
    final composer = composerWith(channel, text: '@te');

    final options = await _options(composer);

    expect(channel.client.groupSearchTeams, isEmpty);
    expect(options, isNot(contains(isA<StreamGroupMention>())));
  });

  test('StreamMentionTrigger searches the groups of the channel team', () async {
    final channel = FakeChannel(
      client: FakeClient(groups: [_group('team')]),
      team: 'blue',
    );
    final composer = composerWith(channel, text: '@te');

    await _options(composer);

    expect(channel.client.groupSearchTeams, ['blue']);
  });

  for (final (typed, offered) in const [
    ('@HE', [StreamHereMention()]),
    ('@chan', [StreamChannelMention()]),
    ('@channels', <StreamMention>[]),
  ]) {
    test(
      'StreamMentionTrigger offers $offered for $typed, as @here and @channel need what is typed to start them',
      () async {
        final options = await _options(composerWith(FakeChannel(), text: typed));

        final broadcasts = [
          for (final mention in options)
            if (mention is StreamHereMention || mention is StreamChannelMention) mention,
        ];
        expect(broadcasts, offered);
      },
    );
  }

  test('StreamMentionTrigger searches no roles or groups before anything is typed', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('admins')], groups: [_group('team')]),
    );
    final composer = composerWith(channel, text: '@');

    await _options(composer);

    expect(channel.client.roleSearches, isEmpty);
    expect(channel.client.groupSearchTeams, isEmpty);
  });

  test('StreamMentionTrigger still offers people when the role and group searches fail', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('janitors')], failsSearches: true),
      members: [Member(user: _jane)],
    );
    final composer = composerWith(channel, text: '@ja');

    final users = await _suggestedUsers(composer);

    expect(users, [_jane]);
  });

  test('StreamMentionTrigger offers @here first, then roles, groups and people', () async {
    final hank = User(id: 'hank', name: 'Hank');
    final role = _role('hosts');
    final group = _group('helpers');
    final channel = FakeChannel(
      client: FakeClient(roles: [role], groups: [group]),
      members: [Member(user: hank)],
    );
    final composer = composerWith(channel, text: '@h');

    final options = await _options(composer);

    expect(options, [
      const StreamHereMention(),
      StreamRoleMention(role: role.name),
      StreamGroupMention(userGroup: group),
      StreamUserMention(user: hank),
    ]);
  });

  group('when every member is known', () {
    test('offers every member, sorted by name, for an empty query', () async {
      final charlie = User(id: '3', name: 'Charlie');
      final alice = User(id: '1', name: 'Alice');
      final bob = User(id: '2', name: 'Bob');

      final users = await _membersMatching([charlie, alice, bob], '');

      expect(users, [alice, bob, charlie]);
    });

    final tommaso = User(id: 'tommaso', name: 'Tommaso');
    final thierry = User(id: 'thierry', name: 'Thierry');
    for (final (query, matched) in [('toM', tommaso), ('THIER', thierry)]) {
      test('matches the start of a word, ignoring case, for $query', () async {
        expect(await _membersMatching([tommaso, thierry], query), [matched]);
      });
    }

    final johnDoe = User(id: '1', name: 'John Doe');
    final johnDonovan = User(id: '2', name: 'John Donovan');
    final johnSmith = User(id: '3', name: 'John Smith');
    for (final (query, matched) in [
      ('john do', [johnDoe, johnDonovan]),
      ('john doe', [johnDoe]),
    ]) {
      test('needs every word of the query but the last to match in full, for $query', () async {
        expect(await _membersMatching([johnDoe, johnDonovan, johnSmith], query), matched);
      });
    }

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

    test('lists members without a name last', () async {
      final alice = User(id: '1', name: 'Alice');
      final bob = User(id: 'bob');
      final charlie = User(id: '3', name: 'Charlie');

      final users = await _membersMatching([bob, charlie, alice], '');

      expect(users, [alice, charlie, bob]);
    });

    test('offers no one when no name matches', () async {
      final tommaso = User(id: 'tommaso', name: 'Tommaso');

      expect(await _membersMatching([tommaso], 'xyz'), isEmpty);
    });

    final petyo = User(id: '42', name: 'Петьо');
    final dmitriy = User(id: '99', name: 'Дмитрий');

    test('matches Cyrillic names', () async {
      expect(await _membersMatching([petyo, dmitriy], 'Пе'), [petyo]);
    });

    test('does not transliterate Cyrillic names', () async {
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

const _mentions = StreamMentionTrigger();

// The options [trigger] offers for what was typed after the last `@`.
Future<List<StreamMention>> _options(
  StreamMessageComposerController composer, {
  StreamMentionTrigger trigger = _mentions,
}) {
  return searchAfter(composer, trigger);
}

// The people [trigger] offers for what was typed after the last `@`.
Future<List<User>> _suggestedUsers(
  StreamMessageComposerController composer, {
  StreamMentionTrigger trigger = _mentions,
}) async {
  final options = await _options(composer, trigger: trigger);
  return [
    for (final mention in options)
      if (mention case StreamUserMention(:final user)) user,
  ];
}

// The people offered for [query] in a channel whose only members are [users].
Future<List<User>> _membersMatching(List<User> users, String query) {
  final channel = FakeChannel(members: [for (final user in users) Member(user: user)]);
  return _suggestedUsers(composerWith(channel, text: '@$query'));
}
