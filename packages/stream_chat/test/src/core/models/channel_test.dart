// ignore_for_file: avoid_redundant_argument_values

import 'package:stream_chat/src/core/models/channel_model.dart';
import 'package:test/test.dart';

import '../../utils.dart';

void main() {
  group('src/models/channel', () {
    test('should parse json correctly', () {
      final channel = ChannelModel.fromJson(jsonFixture('channel.json'));
      expect(channel.id, equals('test'));
      expect(channel.type, equals('livestream'));
      expect(channel.cid, equals('livestream:test'));
      expect(channel.extraData['cats'], equals(true));
      expect(channel.extraData['fruit'], equals(['bananas', 'apples']));
      expect(channel.cooldown, equals(0));
      expect(channel.activeMemberCount, 3);
      expect(channel.extraData, isNot(contains('active_member_count')));
    });

    test('should serialize to json correctly', () {
      final channel = ChannelModel(
        type: 'type',
        id: 'id',
        cid: 'a:a',
        extraData: {'name': 'cool'},
      );

      expect(
        channel.toJson(),
        {
          'id': 'id',
          'type': 'type',
          'frozen': false,
          'cooldown': 0,
          'name': 'cool',
        },
      );
    });

    test('should serialize to json correctly when frozen is provided', () {
      final channel = ChannelModel(
        type: 'type',
        id: 'id',
        cid: 'a:a',
        extraData: {'name': 'cool'},
      );

      expect(
        channel.toJson(),
        {
          'id': 'id',
          'type': 'type',
          'frozen': false,
          'cooldown': 0,
          'name': 'cool',
        },
      );
    });
  });

  test('hidden property and extraData manipulation', () {
    final channel = ChannelModel(cid: 'test:cid', hidden: false);

    expect(channel.hidden, false);
    expect(channel.extraData['hidden'], false);
    expect(channel.toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'hidden': false,
    });
    expect(ChannelModel.fromJson(channel.toJson()).toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'hidden': false,
    });

    var newChannel = channel.copyWith(
      extraData: {'hidden': true},
    );

    expect(newChannel.extraData['hidden'], true);
    expect(newChannel.hidden, true);

    newChannel = channel.copyWith(
      hidden: false,
    );

    expect(newChannel.extraData['hidden'], false);
    expect(newChannel.hidden, false);

    newChannel = channel.copyWith(
      hidden: true,
      extraData: {'hidden': true},
    );

    expect(newChannel.extraData['hidden'], true);
    expect(newChannel.hidden, true);
  });

  test('disabled property and extraData manipulation', () {
    final channel = ChannelModel(cid: 'test:cid', disabled: false);

    expect(channel.disabled, false);
    expect(channel.extraData['disabled'], false);
    expect(channel.toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'disabled': false,
    });
    expect(ChannelModel.fromJson(channel.toJson()).toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'disabled': false,
    });

    var newChannel = channel.copyWith(
      extraData: {'disabled': true},
    );

    expect(newChannel.extraData['disabled'], true);
    expect(newChannel.disabled, true);

    newChannel = channel.copyWith(
      hidden: false,
    );

    expect(newChannel.extraData['disabled'], false);
    expect(newChannel.disabled, false);

    newChannel = channel.copyWith(
      hidden: true,
      extraData: {'disabled': true},
    );

    expect(newChannel.extraData['disabled'], true);
    expect(newChannel.disabled, true);
  });

  test('truncatedAt property and extraData manipulation', () {
    final currentDate = DateTime.now();
    final channel = ChannelModel(cid: 'test:cid', truncatedAt: currentDate);

    expect(channel.truncatedAt, currentDate);
    expect(channel.extraData['truncated_at'], currentDate.toIso8601String());
    expect(channel.toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'truncated_at': currentDate.toIso8601String(),
    });
    expect(ChannelModel.fromJson(channel.toJson()).toJson(), {
      'id': 'cid',
      'type': 'test',
      'frozen': false,
      'cooldown': 0,
      'truncated_at': currentDate.toIso8601String(),
    });

    final dateOne = DateTime.now();
    var newChannel = channel.copyWith(
      extraData: {'truncated_at': dateOne.toIso8601String()},
    );

    expect(newChannel.extraData['truncated_at'], dateOne.toIso8601String());
    expect(newChannel.truncatedAt, dateOne);

    final dateTwo = DateTime.now();
    newChannel = channel.copyWith(
      truncatedAt: dateTwo,
    );

    expect(newChannel.extraData['truncated_at'], dateTwo.toIso8601String());
    expect(newChannel.truncatedAt, dateTwo);

    final dateThree = DateTime.now();
    newChannel = channel.copyWith(
      truncatedAt: dateThree,
      extraData: {'truncated_at': dateThree.toIso8601String()},
    );

    expect(newChannel.extraData['truncated_at'], dateThree.toIso8601String());
    expect(newChannel.truncatedAt, dateThree);
  });

  test('.name should fetch from extraData if available', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'name': 'Test Channel'},
    );

    expect(channel.name, 'Test Channel');
  });

  test('.name should return null if not available in extraData', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {},
    );

    expect(channel.name, isNull);
  });

  test('.name should return null if extraData value is not String', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'name': true},
    );

    expect(channel.name, isNull);
  });

  test('.name should return null if extraData value is empty', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'name': ''},
    );

    expect(channel.name, isNull);
  });

  test('.image should fetch from extraData if available', () {
    final channel = ChannelModel(cid: 'test:cid', extraData: const {'image': 'https://example.com/image.png'});

    expect(channel.image, 'https://example.com/image.png');
  });

  test('.image should be empty if extraData value is empty', () {
    final channel = ChannelModel(cid: 'test:cid', extraData: const {'image': ''});

    expect(channel.image, isEmpty);
  });

  test('.image should return null if extraData value is not String', () {
    final channel = ChannelModel(cid: 'test:cid', extraData: const {'image': true});

    expect(channel.image, isNull);
  });

  test('a channel created from two members is a 1-to-1 conversation', () {
    final channel = ChannelModel(type: 'messaging', id: '!members-1', memberCount: 2);

    expect(channel.isDistinct, isTrue);
    expect(channel.isOneToOne, isTrue);
    expect(channel.isGroup, isFalse);
  });

  test('a channel created from three members is a group', () {
    final channel = ChannelModel(type: 'messaging', id: '!members-1', memberCount: 3);

    expect(channel.isDistinct, isTrue);
    expect(channel.isOneToOne, isFalse);
    expect(channel.isGroup, isTrue);
  });

  test('a distinct channel with one member is neither a group nor a 1-to-1 conversation', () {
    final channel = ChannelModel(type: 'messaging', id: '!members-1', memberCount: 1);

    expect(channel.isGroup, isFalse);
    expect(channel.isOneToOne, isFalse);
  });

  test('a channel created with an ID is a group even with two members', () {
    final channel = ChannelModel(type: 'messaging', id: 'general', memberCount: 2);

    expect(channel.isDistinct, isFalse);
    expect(channel.isOneToOne, isFalse);
    expect(channel.isGroup, isTrue);
  });

  test('.disabled should fetch from extraData if available', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'disabled': true},
    );

    expect(channel.disabled, true);
  });

  test('.disabled should return null if not available in extraData', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {},
    );

    expect(channel.disabled, isNull);
  });

  test('.disabled should return null if extraData value is not bool', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'disabled': 'true'},
    );

    expect(channel.disabled, isNull);
  });

  test('.hidden should fetch from extraData if available', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'hidden': true},
    );

    expect(channel.hidden, true);
  });

  test('.hidden should return null if not available in extraData', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {},
    );

    expect(channel.hidden, isNull);
  });

  test('.hidden should return null if extraData value is not bool', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'hidden': 'false'},
    );

    expect(channel.hidden, isNull);
  });

  test('.truncatedAt should fetch from extraData if available', () {
    final testDate = DateTime.now();
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: {'truncated_at': testDate.toIso8601String()},
    );

    expect(channel.truncatedAt, testDate);
  });

  test('.truncatedAt should return null if not available in extraData', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {},
    );

    expect(channel.truncatedAt, isNull);
  });

  test('.truncatedAt should return null if extraData value is not String', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'truncated_at': true},
    );

    expect(channel.truncatedAt, isNull);
  });

  test('.truncatedAt should return null if extraData value is empty', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      extraData: const {'truncated_at': ''},
    );

    expect(channel.truncatedAt, isNull);
  });

  test('should parse filterTags from json correctly', () {
    final channel = ChannelModel.fromJson({
      'id': 'test',
      'type': 'livestream',
      'filter_tags': ['tag1', 'tag2', 'tag3'],
    });

    expect(channel.filterTags, equals(['tag1', 'tag2', 'tag3']));
  });

  test('.lastUpdatedAt should return lastMessageAt if newer than createdAt', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      createdAt: DateTime(2023, 6, 10),
      lastMessageAt: DateTime(2023, 6, 15),
    );

    expect(channel.lastUpdatedAt, DateTime(2023, 6, 15));
  });

  test('.lastUpdatedAt should return createdAt if lastMessageAt is null', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      createdAt: DateTime(2023, 6, 10),
    );

    expect(channel.lastUpdatedAt, DateTime(2023, 6, 10));
  });

  test('.lastUpdatedAt should return createdAt if lastMessageAt is older', () {
    final channel = ChannelModel(
      cid: 'test:channel',
      createdAt: DateTime(2023, 6, 10),
      // Truncating a channel moves lastMessageAt back instead of clearing it.
      lastMessageAt: DateTime(1970),
    );

    expect(channel.lastUpdatedAt, DateTime(2023, 6, 10));
  });

  test('ChannelModel.copyWith replaces the active member count it is given', () {
    final channel = ChannelModel(cid: 'test:cid', activeMemberCount: 3);

    final newChannel = channel.copyWith(activeMemberCount: 4);

    expect(newChannel.activeMemberCount, 4);
  });

  test('ChannelModel.copyWith keeps the active member count it is not given', () {
    final channel = ChannelModel(cid: 'test:cid', activeMemberCount: 3);

    final newChannel = channel.copyWith(team: 'blue');

    expect(newChannel.activeMemberCount, 3);
  });

  test('ChannelModel.merge keeps the active member count the other channel leaves out', () {
    final channel = ChannelModel(cid: 'test:cid', activeMemberCount: 3);

    final merged = channel.merge(ChannelModel(cid: 'test:cid'));

    expect(merged.activeMemberCount, 3);
  });

  test('ChannelModel.merge takes the active member count from the other channel', () {
    final channel = ChannelModel(cid: 'test:cid', activeMemberCount: 3);

    final merged = channel.merge(ChannelModel(cid: 'test:cid', activeMemberCount: 2));

    expect(merged.activeMemberCount, 2);
  });
}
