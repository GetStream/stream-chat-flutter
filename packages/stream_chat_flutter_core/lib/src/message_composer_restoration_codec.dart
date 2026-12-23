import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';

/// Writes the message a composer holds to the map its restoration data keeps,
/// and reads it back.
///
/// The map keeps what the user was composing: the text, the attachments, the
/// mentions, the quoted message and poll by id, the flags, the shared
/// location's coordinates, the markup and the custom data. A command is
/// written into the text, as `/<command> <text>`, and comes back there. An
/// attachment comes back with a new id, uploaded and without its local file.
/// What a message only gets once it is sent, such as its author, its dates
/// or its reactions, is left out.
@internal
abstract final class MessageComposerRestorationCodec {
  /// Serializes [message] to the map [decode] reads back.
  ///
  /// The channel, here, role and group mentions the text no longer contains
  /// are left out; the mentioned users are kept in full.
  static Map<String, Object?> encode(Message message) => _encode(message, _MentionsInText(message.text));

  static Map<String, Object?> _encode(Message message, _MentionsInText mentions) => {
    'id': message.id,
    'text': switch (message.command) {
      final command? when command.isNotEmpty => [
        '/$command',
        ?message.text,
      ].join(' '),
      _ => message.text,
    },
    'type': message.type,
    'attachments': [...message.attachments.map(_encodeAttachment)],
    'mentioned_channel': mentions.keepFlag('channel', flag: message.mentionedChannel),
    'mentioned_group_ids': switch (message.mentionedGroups) {
      final groups? when message.text != null => [
        ...groups.where((it) => mentions.contains(it.name)).map((it) => it.id),
      ],
      _ => message.mentionedGroupIds,
    },
    'mentioned_here': mentions.keepFlag('here', flag: message.mentionedHere),
    'mentioned_roles': message.mentionedRoles?.where(mentions.contains).toList(),
    'mentioned_users': [...message.mentionedUsers.map((it) => it.toJson())],
    'parent_id': message.parentId,
    'quoted_message_id': message.quotedMessageId,
    'show_in_channel': message.showInChannel,
    'silent': message.silent,
    'pinned': message.pinned,
    'pin_expires': message.pinExpires?.toIso8601String(),
    'poll_id': message.pollId,
    'restricted_visibility': message.restrictedVisibility,
    'shared_location': switch (message.sharedLocation) {
      final location? => {
        'latitude': location.latitude,
        'longitude': location.longitude,
        'created_by_device_id': location.createdByDeviceId,
        'end_at': location.endAt?.toIso8601String(),
      },
      _ => null,
    },
    'mml': message.mml,
    'custom': message.custom,
  };

  /// Reads a message written by [encode].
  ///
  /// The message comes back sent; the composer resets its state.
  static Message decode(Map<String, Object?> data) => Message(
    id: data['id'] as String?,
    text: data['text'] as String?,
    type: switch (data['type']) {
      final String type when type == MessageType.system => type,
      _ => MessageType.regular,
    },
    attachments: [
      ...?(data['attachments'] as List<Object?>?)?.map((it) => _decodeAttachment(it! as Map<String, Object?>)),
    ],
    mentionedChannel: data['mentioned_channel'] as bool?,
    mentionedGroupIds: (data['mentioned_group_ids'] as List<Object?>?)?.cast<String>().toList(),
    mentionedHere: data['mentioned_here'] as bool?,
    mentionedRoles: (data['mentioned_roles'] as List<Object?>?)?.cast<String>().toList(),
    mentionedUsers: [
      ...?(data['mentioned_users'] as List<Object?>?)?.map((it) => User.fromJson(it! as Map<String, dynamic>)),
    ],
    parentId: data['parent_id'] as String?,
    quotedMessageId: data['quoted_message_id'] as String?,
    showInChannel: data['show_in_channel'] as bool?,
    silent: data['silent'] as bool? ?? false,
    pinned: data['pinned'] as bool? ?? false,
    pinExpires: _date(data['pin_expires']),
    pollId: data['poll_id'] as String?,
    restrictedVisibility: (data['restricted_visibility'] as List<Object?>?)?.cast<String>().toList(),
    sharedLocation: switch (data['shared_location']) {
      final Map<String, Object?> location => Location(
        latitude: (location['latitude']! as num).toDouble(),
        longitude: (location['longitude']! as num).toDouble(),
        createdByDeviceId: location['created_by_device_id'] as String?,
        endAt: _date(location['end_at']),
      ),
      _ => null,
    },
    mml: data['mml'] as String?,
    custom: (data['custom'] as Map<String, Object?>?) ?? const {},
    state: MessageState.sent,
  );

  static Map<String, Object?> _encodeAttachment(Attachment attachment) => {
    'type': attachment.rawType,
    'title_link': attachment.titleLink,
    'title': attachment.title,
    'thumb_url': attachment.thumbUrl,
    'text': attachment.text,
    'pretext': attachment.pretext,
    'og_scrape_url': attachment.ogScrapeUrl,
    'image_url': attachment.imageUrl,
    'footer_icon': attachment.footerIcon,
    'footer': attachment.footer,
    'fields': attachment.fields,
    'fallback': attachment.fallback,
    'color': attachment.color,
    'author_name': attachment.authorName,
    'author_link': attachment.authorLink,
    'author_icon': attachment.authorIcon,
    'asset_url': attachment.assetUrl,
    'actions': [
      ...?attachment.actions?.map(
        (it) => {'name': it.name, 'style': it.style, 'text': it.text, 'type': it.type, 'value': it.value},
      ),
    ],
    'original_width': attachment.originalWidth,
    'original_height': attachment.originalHeight,
    'voice_transcript': switch (attachment.voiceTranscript) {
      final transcript? => _encodeTranscript(transcript),
      _ => null,
    },
    'giphy': switch (attachment.giphy) {
      final giphy? => _encodeGiphy(giphy),
      _ => null,
    },
    'custom': attachment.custom,
  };

  static Attachment _decodeAttachment(Map<String, Object?> data) => Attachment(
    type: data['type'] as String?,
    titleLink: data['title_link'] as String?,
    title: data['title'] as String?,
    thumbUrl: data['thumb_url'] as String?,
    text: data['text'] as String?,
    pretext: data['pretext'] as String?,
    ogScrapeUrl: data['og_scrape_url'] as String?,
    imageUrl: data['image_url'] as String?,
    footerIcon: data['footer_icon'] as String?,
    footer: data['footer'] as String?,
    fields: data['fields'],
    fallback: data['fallback'] as String?,
    color: data['color'] as String?,
    authorName: data['author_name'] as String?,
    authorLink: data['author_link'] as String?,
    authorIcon: data['author_icon'] as String?,
    assetUrl: data['asset_url'] as String?,
    actions: [
      ...?(data['actions'] as List<Object?>?)?.map((it) {
        final action = it! as Map<String, Object?>;
        return Action(
          name: action['name']! as String,
          style: action['style'] as String? ?? 'default',
          text: action['text']! as String,
          type: action['type']! as String,
          value: action['value'] as String?,
        );
      }),
    ],
    originalWidth: (data['original_width'] as num?)?.toInt(),
    originalHeight: (data['original_height'] as num?)?.toInt(),
    voiceTranscript: switch (data['voice_transcript']) {
      final Map<String, Object?> transcript => _decodeTranscript(transcript),
      _ => null,
    },
    giphy: switch (data['giphy']) {
      final Map<String, Object?> giphy => _decodeGiphy(giphy),
      _ => null,
    },
    custom: (data['custom'] as Map<String, Object?>?) ?? const {},
    uploadState: const UploadState.success(),
  );

  static Map<String, Object?> _encodeTranscript(AttachmentTranscript transcript) => {
    'status': transcript.status,
    'text': transcript.text,
    'languages': [
      for (final language in transcript.languages) {'code': language.code},
    ],
    'error': transcript.error,
  };

  static AttachmentTranscript _decodeTranscript(Map<String, Object?> data) => AttachmentTranscript(
    status: data['status']! as TranscriptStatus,
    text: data['text'] as String?,
    languages: [
      for (final language in data['languages']! as List<Object?>)
        TranscriptLanguage(code: (language! as Map<String, Object?>)['code']! as String),
    ],
    error: data['error'] as TranscriptError?,
  );

  static Map<String, Object?> _encodeGiphy(GiphyImages giphy) => {
    for (final (name, rendition) in [
      ('original', giphy.original),
      ('fixed_height', giphy.fixedHeight),
      ('fixed_height_still', giphy.fixedHeightStill),
      ('fixed_height_downsampled', giphy.fixedHeightDownsampled),
      ('fixed_width', giphy.fixedWidth),
      ('fixed_width_still', giphy.fixedWidthStill),
      ('fixed_width_downsampled', giphy.fixedWidthDownsampled),
    ])
      name: {
        'url': rendition.url,
        'width': rendition.width,
        'height': rendition.height,
        'size': rendition.size,
        'frames': rendition.frames,
      },
  };

  static GiphyImages _decodeGiphy(Map<String, Object?> data) {
    GiphyImageData rendition(String name) {
      final rendition = switch (data[name]) {
        final Map<String, Object?> rendition => rendition,
        _ => const <String, Object?>{},
      };
      String value(String key) => switch (rendition[key]) {
        final String value => value,
        _ => '',
      };
      return GiphyImageData(
        url: value('url'),
        width: value('width'),
        height: value('height'),
        size: value('size'),
        frames: value('frames'),
      );
    }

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

  static DateTime? _date(Object? data) => switch (data) {
    final String date => DateTime.parse(date),
    _ => null,
  };
}

// The `@` words a message's text contains. Without text, every mention stays.
class _MentionsInText {
  const _MentionsInText(this._text);

  final String? _text;

  bool contains(String token) => switch (_text) {
    final text? => RegExp('(?<![A-Za-z0-9_])@${RegExp.escape(token)}(?![A-Za-z0-9_])').hasMatch(text),
    null => true,
  };

  // A flag that is set stays set only while the text still contains it.
  bool? keepFlag(String token, {required bool? flag}) => flag == true ? contains(token) : flag;
}
