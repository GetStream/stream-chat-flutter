import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

void main() {
  group('Mention hierarchy', () {
    test('StreamUserMention exposes user payload, display from user.name', () {
      final user = User(id: 'alice-id', name: 'Alice');
      final mention = StreamUserMention(user: user);

      expect(mention.user, same(user));
      expect(mention.display, 'Alice');
    });

    test('StreamUserMention.display falls back to user.id when name is unset', () {
      final user = User(id: 'alice-id');
      final mention = StreamUserMention(user: user);

      expect(mention.display, 'alice-id');
    });

    test('StreamChannelMention has a fixed display', () {
      const mention = StreamChannelMention();

      expect(mention.display, 'channel');
    });

    test('StreamHereMention has a fixed display', () {
      const mention = StreamHereMention();

      expect(mention.display, 'here');
    });

    test('StreamRoleMention carries role name as display', () {
      const mention = StreamRoleMention(role: 'admin');

      expect(mention.role, 'admin');
      expect(mention.display, 'admin');
    });

    test('StreamGroupMention exposes userGroup payload, display from name', () {
      final group = UserGroup(
        id: 'grp-1',
        name: 'Dream Team',
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      );
      final mention = StreamGroupMention(userGroup: group);

      expect(mention.userGroup, same(group));
      expect(mention.display, 'Dream Team');
    });
  });
}
