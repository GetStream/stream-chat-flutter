import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_flutter_core/src/message_composer_restoration_codec.dart';

// Encodes through JSON text, as the restoration data is kept.
Message _roundTrip(Message message) => MessageComposerRestorationCodec.decode(
  jsonDecode(jsonEncode(MessageComposerRestorationCodec.encode(message))) as Map<String, Object?>,
);

void main() {
  test('MessageComposerRestorationCodec reads back what the user was composing', () {
    final message = Message(
      id: 'm1',
      text: 'Hi @bob, @here and @admin',
      mentionedChannel: false,
      mentionedGroupIds: const ['g1'],
      mentionedHere: true,
      mentionedRoles: const ['admin'],
      mentionedUsers: [User(id: 'bob', name: 'Bob')],
      parentId: 'parent',
      quotedMessageId: 'quoted',
      showInChannel: true,
      silent: true,
      pinned: true,
      pinExpires: DateTime.utc(2026, 12, 31),
      pollId: 'poll',
      restrictedVisibility: const ['bob'],
      sharedLocation: Location(latitude: 1.5, longitude: 2.5, createdByDeviceId: 'phone', endAt: DateTime.utc(2027)),
      mml: '<mml></mml>',
      custom: const {'mood': 'happy'},
    );

    final restored = _roundTrip(message);

    expect(restored.id, 'm1');
    expect(restored.text, 'Hi @bob, @here and @admin');
    expect(restored.mentionedChannel, isFalse);
    expect(restored.mentionedGroupIds, ['g1']);
    expect(restored.mentionedHere, isTrue);
    expect(restored.mentionedRoles, ['admin']);
    expect(restored.mentionedUsers.single.name, 'Bob');
    expect(restored.parentId, 'parent');
    expect(restored.quotedMessageId, 'quoted');
    expect(restored.showInChannel, isTrue);
    expect(restored.silent, isTrue);
    expect(restored.pinned, isTrue);
    expect(restored.pinExpires, DateTime.utc(2026, 12, 31));
    expect(restored.pollId, 'poll');
    expect(restored.restrictedVisibility, ['bob']);
    expect(restored.sharedLocation?.latitude, 1.5);
    expect(restored.sharedLocation?.longitude, 2.5);
    expect(restored.sharedLocation?.createdByDeviceId, 'phone');
    expect(restored.sharedLocation?.endAt, DateTime.utc(2027));
    expect(restored.mml, '<mml></mml>');
    expect(restored.custom, {'mood': 'happy'});
  });

  test('MessageComposerRestorationCodec leaves out the channel, here and role mentions the text has lost', () {
    final restored = _roundTrip(
      Message(text: 'Hi @admin', mentionedChannel: true, mentionedHere: true, mentionedRoles: const ['admin', 'owner']),
    );

    expect(restored.mentionedChannel, isFalse);
    expect(restored.mentionedHere, isFalse);
    expect(restored.mentionedRoles, ['admin']);
  });

  test('MessageComposerRestorationCodec leaves out the group mentions the text has lost', () {
    UserGroup group(String id, String name) =>
        UserGroup(id: id, name: name, createdAt: DateTime.utc(2026), updatedAt: DateTime.utc(2026));

    final restored = _roundTrip(
      Message(
        text: 'Ping @eng',
        mentionedGroupIds: const ['g1', 'g2'],
        mentionedGroups: [group('g1', 'eng'), group('g2', 'design')],
      ),
    );

    expect(restored.mentionedGroupIds, ['g1']);
  });

  test('MessageComposerRestorationCodec keeps every mentioned user, whatever the text holds', () {
    final restored = _roundTrip(
      Message(
        text: 'Hi',
        mentionedUsers: [User(id: 'bob')],
      ),
    );

    expect(restored.mentionedUsers.single.id, 'bob');
  });

  test('MessageComposerRestorationCodec writes a command into the text', () {
    final restored = _roundTrip(Message(text: 'cats', command: 'giphy'));

    expect(restored.text, '/giphy cats');
    expect(restored.command, isNull);
  });

  test('MessageComposerRestorationCodec writes a command without text as the command alone', () {
    expect(_roundTrip(Message(command: 'giphy')).text, '/giphy');
  });

  test('MessageComposerRestorationCodec reads a type other than system back as regular', () {
    expect(_roundTrip(Message(type: MessageType.system)).type, MessageType.system);
    expect(_roundTrip(Message(type: MessageType.ephemeral)).type, MessageType.regular);
  });

  test('MessageComposerRestorationCodec keeps custom data named like a field', () {
    expect(_roundTrip(Message(text: 'Hi', custom: const {'text': 'custom'})).custom, {'text': 'custom'});
  });

  test('MessageComposerRestorationCodec reads an attachment back with its fields and custom data', () {
    final attachment = Attachment(
      type: 'giphy',
      title: 'cat',
      thumbUrl: 'https://example.com/thumb.gif',
      actions: const [Action(name: 'image_action', text: 'Send', type: 'button', value: 'send')],
      giphy: _giphy(),
      custom: const {'caption': 'A cat'},
    );

    final restored = _roundTrip(Message(attachments: [attachment])).attachments.single;

    expect(restored.rawType, 'giphy');
    expect(restored.title, 'cat');
    expect(restored.thumbUrl, 'https://example.com/thumb.gif');
    expect(restored.actions, attachment.actions);
    expect(restored.giphy, attachment.giphy);
    expect(restored.custom, {'caption': 'A cat'});
  });

  test('MessageComposerRestorationCodec keeps the transcript of a voice recording', () {
    const transcripts = [
      AttachmentTranscript(status: .pending),
      AttachmentTranscript(
        status: .completed,
        text: 'Hi',
        languages: [TranscriptLanguage(code: 'en')],
      ),
      AttachmentTranscript(status: .failed, error: .tooLarge),
    ];
    final message = Message(
      attachments: [
        for (final transcript in transcripts)
          Attachment(type: AttachmentType.voiceRecording, voiceTranscript: transcript),
      ],
    );

    expect(_roundTrip(message).attachments.map((it) => it.voiceTranscript), transcripts);
  });

  test('MessageComposerRestorationCodec reads an attachment back uploaded, with a new id and no local file', () {
    final attachment = Attachment(
      type: 'file',
      file: AttachmentFile(size: 42, path: '/tmp/report.pdf', name: 'report.pdf'),
      uploadState: const UploadState.inProgress(uploaded: 1, total: 42),
    );

    final restored = _roundTrip(Message(attachments: [attachment])).attachments.single;

    expect(restored.id, isNot(attachment.id));
    expect(restored.file, isNull);
    expect(restored.uploadState, const UploadState.success());
  });

  test('MessageComposerRestorationCodec leaves out what a message gets once sent', () {
    final restored = _roundTrip(
      Message(
        user: User(id: 'me'),
        createdAt: DateTime.utc(2020),
        latestReactions: [Reaction(type: 'like')],
      ),
    );

    expect(restored.user, isNull);
    expect(restored.remoteCreatedAt, isNull);
    expect(restored.latestReactions, isNull);
  });

  test('MessageComposerRestorationCodec keeps the quoted message by its id only', () {
    final restored = _roundTrip(Message(quotedMessage: Message(id: 'quoted')));

    expect(restored.quotedMessage, isNull);
    expect(restored.quotedMessageId, 'quoted');
  });
}

GiphyImages _giphy() {
  GiphyImageData rendition(String name) =>
      GiphyImageData(url: 'https://example.com/$name.gif', width: '300', height: '200', size: '1024', frames: '12');

  return GiphyImages(
    original: rendition('original'),
    fixedHeight: rendition('fixed_height'),
    fixedHeightStill: rendition('fixed_height_still'),
    fixedHeightDownsampled: rendition('fixed_height_downsampled'),
    fixedWidth: rendition('fixed_width'),
    fixedWidthStill: rendition('fixed_width_still'),
    fixedWidthDownsampled: rendition('fixed_width_downsampled'),
  );
}
