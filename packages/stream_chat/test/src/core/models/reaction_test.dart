import 'package:stream_chat/src/core/models/reaction.dart';
import 'package:stream_chat/src/core/models/user.dart';
import 'package:test/test.dart';

import '../../utils.dart';

Reaction _fixtureReaction() => Reaction(
  messageId: '76cd8c82-b557-4e48-9d12-87995d3a0e04',
  type: 'wow',
  user: User(
    id: '2de0297c-f3f2-489d-b930-ef77342edccf',
    role: 'user',
    name: 'Daisy Morgan',
    image: 'https://randomuser.me/api/portraits/women/45.jpg',
    createdAt: DateTime.parse('2020-01-28T22:17:30.810011Z'),
    updatedAt: DateTime.parse('2020-01-28T22:17:31.077195Z'),
  ),
  userId: '2de0297c-f3f2-489d-b930-ef77342edccf',
  emojiCode: '😮',
  createdAt: DateTime.parse('2020-01-28T22:17:31.108742Z'),
  updatedAt: DateTime.parse('2020-01-28T22:17:31.108742Z'),
);

void main() {
  group('src/models/reaction', () {
    test('copyWith', () {
      final reaction = _fixtureReaction();
      var newReaction = reaction.copyWith();
      expect(newReaction.messageId, '76cd8c82-b557-4e48-9d12-87995d3a0e04');
      expect(newReaction.createdAt, DateTime.parse('2020-01-28T22:17:31.108742Z'));
      expect(newReaction.updatedAt, DateTime.parse('2020-01-28T22:17:31.108742Z'));
      expect(newReaction.type, 'wow');
      expect(
        newReaction.user?.toJson(),
        {
          'id': '2de0297c-f3f2-489d-b930-ef77342edccf',
          'role': 'user',
          'teams': [],
          'created_at': '2020-01-28T22:17:30.810011Z',
          'updated_at': '2020-01-28T22:17:31.077195Z',
          'online': false,
          'banned': false,
          'image': 'https://randomuser.me/api/portraits/women/45.jpg',
          'name': 'Daisy Morgan',
          'blocked_user_ids': [],
        },
      );
      expect(newReaction.score, 1);
      expect(newReaction.userId, '2de0297c-f3f2-489d-b930-ef77342edccf');
      expect(newReaction.emojiCode, '😮');

      final newUserCreateTime = DateTime.now();

      newReaction = reaction.copyWith(
        type: 'lol',
        emojiCode: '😂',
        createdAt: DateTime.parse('2021-01-28T22:17:31.108742Z'),
        updatedAt: DateTime.parse('2021-01-28T22:17:31.108742Z'),
        custom: {},
        messageId: 'test',
        score: 2,
        user: User(
          id: 'test',
          createdAt: newUserCreateTime,
          updatedAt: newUserCreateTime,
        ),
        userId: 'test',
      );

      expect(newReaction.type, 'lol');
      expect(newReaction.emojiCode, '😂');
      expect(
        newReaction.createdAt,
        DateTime.parse('2021-01-28T22:17:31.108742Z'),
      );
      expect(
        newReaction.updatedAt,
        DateTime.parse('2021-01-28T22:17:31.108742Z'),
      );
      expect(newReaction.custom, {});
      expect(newReaction.messageId, 'test');
      expect(newReaction.score, 2);
      expect(
        newReaction.user,
        User(
          id: 'test',
          createdAt: newUserCreateTime,
          updatedAt: newUserCreateTime,
        ),
      );
      expect(newReaction.userId, 'test');
    });

    group('ReactionSortField', () {
      test('createdAt orders older reactions first', () {
        expectOrders(
          ReactionSortField.createdAt,
          Reaction(type: 'like', createdAt: DateTime(2020, 6, 10)),
          Reaction(type: 'like', createdAt: DateTime(2020, 6, 15)),
        );
      });
    });

    test('Reaction.merge keeps the message id, user and emoji code the other reaction lacks', () {
      final reaction = _fixtureReaction();

      final merged = reaction.merge(Reaction(type: 'lol'));

      expect(
        (merged.messageId, merged.user, merged.userId, merged.emojiCode),
        (reaction.messageId, reaction.user, reaction.userId, reaction.emojiCode),
      );
    });

    test('merge', () {
      final reaction = _fixtureReaction();
      final newUserCreateTime = DateTime.now();

      final newReaction = reaction.merge(
        Reaction(
          type: 'lol',
          emojiCode: '😂',
          createdAt: DateTime.parse('2021-01-28T22:17:31.108742Z'),
          updatedAt: DateTime.parse('2021-01-28T22:17:31.108742Z'),
          messageId: 'test',
          score: 2,
          user: User(
            id: 'test',
            createdAt: newUserCreateTime,
            updatedAt: newUserCreateTime,
          ),
          userId: 'test',
        ),
      );

      expect(newReaction.type, 'lol');
      expect(newReaction.emojiCode, '😂');
      expect(
        newReaction.createdAt,
        DateTime.parse('2021-01-28T22:17:31.108742Z'),
      );
      expect(
        newReaction.updatedAt,
        DateTime.parse('2021-01-28T22:17:31.108742Z'),
      );
      expect(newReaction.custom, {});
      expect(newReaction.messageId, 'test');
      expect(newReaction.score, 2);
      expect(
        newReaction.user,
        User(
          id: 'test',
          createdAt: newUserCreateTime,
          updatedAt: newUserCreateTime,
        ),
      );
      expect(newReaction.userId, 'test');
    });
  });
}
