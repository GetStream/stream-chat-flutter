// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../../fake_chat.dart';
import '../autocomplete_helpers.dart';

void main() {
  final sam = User(id: 'sam', name: 'Sam');
  final sara = User(id: 'sara', name: 'Sara');
  final saul = User(id: 'saul', name: 'Saul');

  test('search finds the roles, then the people, matching the query', () async {
    final channel = FakeChannel(
      client: FakeClient(roles: [_role('sales')]),
      members: [
        Member(user: sam),
        Member(user: sara),
      ],
    );

    final mentions = await _search(const StreamMentionTrigger(), channel, 'sa');

    expect(mentions, [
      const StreamRoleMention(role: 'sales'),
      StreamUserMention(user: sam),
      StreamUserMention(user: sara),
    ]);
  });

  for (final allUsers in [false, true]) {
    test('search finds at most limit people on the server (all users: $allUsers)', () async {
      final channel = FakeChannel(
        client: FakeClient(users: [sam, sara, saul]),
        members: [
          Member(user: sam),
          Member(user: sara),
          Member(user: saul),
        ],
        memberCount: 500,
      );
      final trigger = StreamMentionTrigger(includeAllAppUsers: allUsers, limit: 2);

      final mentions = await _search(trigger, channel, 'sa');

      expect(mentions.whereType<StreamUserMention>(), hasLength(2));
    });
  }

  test('search finds every matching member when all are loaded', () async {
    final channel = FakeChannel(
      members: [
        Member(user: sam),
        Member(user: sara),
        Member(user: saul),
      ],
    );

    final mentions = await _search(const StreamMentionTrigger(limit: 2), channel, 'sa');

    expect(mentions.whereType<StreamUserMention>(), hasLength(3));
  });

  for (final allUsers in [false, true]) {
    test('search finds nobody when people cannot be looked up (all users: $allUsers)', () async {
      final error = StateError('offline');
      final channel = FakeChannel(
        client: FakeClient(users: [sam])..userQueryError = error,
        members: [Member(user: sam)],
        memberCount: 500,
      )..memberQueryError = error;

      final mentions = await _search(StreamMentionTrigger(includeAllAppUsers: allUsers), channel, 'sa');

      expect(mentions, isEmpty);
    });
  }

  group('when people cannot be looked up', () {
    final error = StateError('offline');
    final sales = _role('sales');
    final salesTeam = UserGroup(
      id: 'sales-team',
      name: 'sales team',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

    // A channel whose members are looked up on the server, which fails.
    FakeChannel offlineChannel({FakeClient? client}) {
      return FakeChannel(
        client: client,
        members: [Member(user: sam)],
        memberCount: 500,
      )..memberQueryError = error;
    }

    for (final (matched, query, client, mention) in [
      ('@channel', 'ch', FakeClient(), const StreamChannelMention()),
      ('a role', 'sa', FakeClient(roles: [sales]), StreamRoleMention(role: sales.name)),
      ('a group', 'sa', FakeClient(groups: [salesTeam]), StreamGroupMention(userGroup: salesTeam)),
    ]) {
      test('still offers $matched that matches', () {
        fakeAsync((async) {
          final composer = _composer(offlineChannel(client: client));
          _type(composer, '@$query');
          async.elapse(pastDebounce);

          final suggestions = composer.suggestions.value!;
          expect(suggestions.options, [mention]);
          expect(suggestions.error, isNull);
        });
      });
    }
  });

  test('select writes the name after the @', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(members: [Member(user: sam)]));
      _type(composer, 'hi @sa');
      async.flushMicrotasks();

      composer.selectSuggestion(StreamUserMention(user: sam));

      expect(composer.text, 'hi @Sam ');
    });
  });

  group('match, by default', () {
    const mention = StreamMentionTrigger();

    test('opens at the start of the text', () {
      expect(mention.match(_atEnd('@jo'))?.text, 'jo');
    });

    test('opens after a space', () {
      expect(mention.match(_atEnd('hi @jo'))?.text, 'jo');
    });

    test('opens at the start of a new line', () {
      expect(mention.match(_atEnd('hi\n@jo'))?.text, 'jo');
    });

    test("doesn't open mid-word", () {
      expect(mention.match(_atEnd('hi@jo')), isNull);
    });

    test("doesn't open inside an email address", () {
      expect(mention.match(_atEnd('jane@example.com')), isNull);
    });

    test("doesn't open inside a link", () {
      expect(mention.match(_atEnd('https://x.com/@stream')), isNull);
    });

    test("doesn't open after punctuation", () {
      expect(mention.match(_atEnd('(@john')), isNull);
    });

    test('closes once a space is typed after the query', () {
      expect(mention.match(_atEnd('@john doe')), isNull);
    });
  });

  group('match, without onlyAfterSpace', () {
    const mention = StreamMentionTrigger(onlyAfterSpace: false);

    test('opens mid-word', () {
      expect(mention.match(_atEnd('hi@jo'))?.text, 'jo');
    });

    test('opens inside an email address', () {
      expect(mention.match(_atEnd('jane@example.com'))?.text, 'example.com');
    });
  });

  test('select records the mention', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(members: [Member(user: sam)]));
      _type(composer, 'hi @sa');
      async.flushMicrotasks();

      composer.selectSuggestion(StreamUserMention(user: sam));

      expect(composer.value.mentions, [StreamUserMention(user: sam)]);
    });
  });

  test('select closes the suggestions', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel(members: [Member(user: sam)]));
      _type(composer, 'hi @sa');
      async.flushMicrotasks();

      composer.selectSuggestion(StreamUserMention(user: sam));

      expect(composer.suggestions.value, isNull);
    });
  });
}

Role _role(String name) {
  return Role(name: name, custom: false, scopes: const [], createdAt: DateTime(2026), updatedAt: DateTime(2026));
}

// What [trigger] finds for [text] typed after `@` in a composer on [channel].
Future<List<StreamMention>> _search(StreamMentionTrigger trigger, FakeChannel channel, String text) {
  return searchAfter(composerWith(channel, text: '@$text'), trigger);
}

StreamMessageComposerController _composer(FakeChannel channel) {
  final composer = StreamMessageComposerController(
    channel: channel,
    config: const StreamMessageComposerConfig(draftsEnabled: false),
  );
  addTearDown(composer.dispose);
  return composer;
}

void _type(StreamMessageComposerController composer, String text) {
  composer.textEditingValue = TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}

// [text] with the cursor at its end.
TextEditingValue _atEnd(String text) {
  return TextEditingValue(
    text: text,
    selection: TextSelection.collapsed(offset: text.length),
  );
}
