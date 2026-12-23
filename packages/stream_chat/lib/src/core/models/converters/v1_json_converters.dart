import 'package:json_annotation/json_annotation.dart';
import 'package:meta/meta.dart';
import 'package:stream_core/stream_core.dart' show StreamDateTimeConverter;

import '../../util/serializer.dart';
import '../../util/transcript_decoding.dart';
import '../action.dart';
import '../attachment_transcript.dart';
import '../channel_model.dart';
import '../device.dart';
import '../draft.dart';
import '../location.dart';
import '../message.dart';
import '../message_reminder.dart';
import '../moderation.dart';
import '../poll.dart';
import '../poll_option.dart';
import '../poll_vote.dart';
import '../push_provider.dart';
import '../reaction.dart';
import '../reaction_group.dart';
import '../read.dart';
import '../thread.dart';
import '../thread_participant.dart';
import '../user.dart';
import '../user_group.dart';
import '../user_group_member.dart';
import '../voting_visibility.dart';

// Converters for plain models embedded in json_serializable models that still decode v1 JSON. Each one is deleted
// by the migration group that turns its parent into a plain model.

/// Converts an [Action] to and from its v1 keys.
// TODO(openapi-migration): remove in group 10
@internal
class ActionV1JsonConverter implements JsonConverter<Action, Map<String, dynamic>> {
  /// Creates a new [ActionV1JsonConverter].
  const ActionV1JsonConverter();

  @override
  Action fromJson(Map<String, dynamic> json) => Action(
    name: json['name'] as String,
    style: json['style'] as String? ?? 'default',
    text: json['text'] as String,
    type: json['type'] as String,
    value: json['value'] as String?,
  );

  // Writes `value` even when it is null, so sent and stored attachments always
  // carry the key.
  @override
  Map<String, dynamic> toJson(Action action) => {
    'name': action.name,
    'style': action.style,
    'text': action.text,
    'type': action.type,
    'value': action.value,
  };
}

/// Converts an [AttachmentTranscript] to and from its v1 keys.
///
/// [fromJson] reads a transcript with no status as failed when it carries an
/// error, and completed otherwise. [toJson] always writes `languages`, and
/// leaves out a null `text` or `error`.
// TODO(openapi-migration): remove in group 10
@internal
class AttachmentTranscriptV1JsonConverter implements JsonConverter<AttachmentTranscript, Map<String, dynamic>> {
  /// Creates a new [AttachmentTranscriptV1JsonConverter].
  const AttachmentTranscriptV1JsonConverter();

  @override
  AttachmentTranscript fromJson(Map<String, dynamic> json) {
    final status = json['status'] as String?;
    final error = json['error'] as String?;
    final languages = json['languages'] as List<dynamic>? ?? const [];

    return AttachmentTranscript(
      status: decodeTranscriptStatus(status, error),
      text: json['text'] as String?,
      languages: [
        for (final language in languages.cast<Map<String, dynamic>>())
          TranscriptLanguage(code: language['code'] as String),
      ],
      error: error == null ? null : TranscriptError(error),
    );
  }

  @override
  Map<String, dynamic> toJson(AttachmentTranscript transcript) => {
    'status': transcript.status,
    'text': ?transcript.text,
    'languages': [
      for (final language in transcript.languages) {'code': language.code},
    ],
    'error': ?transcript.error,
  };
}

/// Converts a [Location] to and from its v1 keys.
///
/// [toJson] writes the request shape: the coordinates, the device and the end
/// date, without the channel, message, user or the other dates.
// TODO(openapi-migration): remove in group 10
@internal
class LocationV1JsonConverter implements JsonConverter<Location, Map<String, dynamic>> {
  /// Creates a new [LocationV1JsonConverter].
  const LocationV1JsonConverter();

  @override
  Location fromJson(Map<String, dynamic> json) => Location(
    channelCid: json['channel_cid'] as String?,
    channel: switch (json['channel']) {
      final Map<String, dynamic> channel => ChannelModel.fromJson(channel),
      _ => null,
    },
    messageId: json['message_id'] as String?,
    message: switch (json['message']) {
      final Map<String, dynamic> message => Message.fromJson(message),
      _ => null,
    },
    userId: json['user_id'] as String?,
    latitude: (json['latitude'] as num).toDouble(),
    longitude: (json['longitude'] as num).toDouble(),
    createdByDeviceId: json['created_by_device_id'] as String?,
    endAt: _optionalDateTime(json['end_at']),
    createdAt: _optionalDateTime(json['created_at']),
    updatedAt: _optionalDateTime(json['updated_at']),
  );

  @override
  Map<String, dynamic> toJson(Location location) => {
    'latitude': location.latitude,
    'longitude': location.longitude,
    'created_by_device_id': ?location.createdByDeviceId,
    'end_at': ?location.endAt?.toIso8601String(),
  };
}

/// Reads a [Reaction] from its v1 keys.
///
/// Custom data sits at the root of the v1 map, beside the known keys.
// TODO(openapi-migration): remove when WebSocket payloads decode as v2
@internal
Reaction? reactionFromV1Json(Map<String, dynamic>? json) => json == null ? null : _reactionFromV1Json(json);

/// Reads a list of [Reaction]s from their v1 keys, as [reactionFromV1Json]
/// reads each one.
// TODO(openapi-migration): remove when WebSocket payloads decode as v2
@internal
List<Reaction>? reactionsFromV1Json(List<dynamic>? json) =>
    json?.map((reaction) => _reactionFromV1Json(reaction as Map<String, dynamic>)).toList();

Reaction _reactionFromV1Json(Map<String, dynamic> json) {
  final data = Serializer.moveToExtraDataFromRoot(json, _reactionV1Keys);
  return Reaction(
    messageId: data['message_id'] as String?,
    type: data['type'] as String,
    user: switch (data['user']) {
      final Map<String, dynamic> user => User.fromJson(user),
      _ => null,
    },
    userId: data['user_id'] as String?,
    score: (data['score'] as num?)?.toInt() ?? 1,
    emojiCode: data['emoji_code'] as String?,
    createdAt: switch (data['created_at']) {
      final Object it => _dateTime.fromJson(it),
      null => null,
    },
    updatedAt: switch (data['updated_at']) {
      final Object it => _dateTime.fromJson(it),
      null => null,
    },
    custom: data['extra_data'] as Map<String, dynamic>,
  );
}

// The v1 keys a reaction reads into its fields; every other key is custom data.
const _reactionV1Keys = [
  'message_id',
  'type',
  'user',
  'user_id',
  'score',
  'emoji_code',
  'created_at',
  'updated_at',
];

/// Reads a [MessageReminder] from its v1 keys.
// TODO(openapi-migration): remove when WebSocket payloads decode as v2
@internal
MessageReminder? messageReminderFromV1Json(Map<String, dynamic>? json) {
  if (json == null) return null;
  return MessageReminder(
    channelCid: json['channel_cid'] as String,
    channel: switch (json['channel']) {
      final Map<String, dynamic> channel => ChannelModel.fromJson(channel),
      _ => null,
    },
    messageId: json['message_id'] as String,
    message: switch (json['message']) {
      final Map<String, dynamic> message => Message.fromJson(message),
      _ => null,
    },
    userId: json['user_id'] as String,
    user: switch (json['user']) {
      final Map<String, dynamic> user => User.fromJson(user),
      _ => null,
    },
    remindAt: _optionalDateTime(json['remind_at']),
    createdAt: _optionalDateTime(json['created_at']),
    updatedAt: _optionalDateTime(json['updated_at']),
  );
}

/// Reads a [Thread] from its v1 keys, with its custom data at the root.
// TODO(openapi-migration): remove once WebSocket events decode v2 payloads
@internal
Thread? threadFromV1Json(Map<String, dynamic>? json) {
  if (json == null) return null;
  return Thread(
    activeParticipantCount: (json['active_participant_count'] as num?)?.toInt(),
    channel: switch (json['channel']) {
      final Map<String, dynamic> channel => ChannelModel.fromJson(channel),
      _ => null,
    },
    channelCid: json['channel_cid'] as String,
    parentMessageId: json['parent_message_id'] as String,
    parentMessage: switch (json['parent_message']) {
      final Map<String, dynamic> message => Message.fromJson(message),
      _ => null,
    },
    createdByUserId: json['created_by_user_id'] as String,
    createdBy: switch (json['created_by']) {
      final Map<String, dynamic> user => User.fromJson(user),
      _ => null,
    },
    replyCount: (json['reply_count'] as num).toInt(),
    participantCount: (json['participant_count'] as num).toInt(),
    threadParticipants: [
      for (final participant in json['thread_participants'] as List<dynamic>? ?? const [])
        _threadParticipantFromV1Json(participant as Map<String, dynamic>),
    ],
    lastMessageAt: _optionalDateTime(json['last_message_at']),
    createdAt: _optionalDateTime(json['created_at']),
    updatedAt: _optionalDateTime(json['updated_at']),
    deletedAt: _optionalDateTime(json['deleted_at']),
    title: json['title'] as String?,
    latestReplies: [
      for (final reply in json['latest_replies'] as List<dynamic>? ?? const [])
        Message.fromJson(reply as Map<String, dynamic>),
    ],
    read: [
      for (final read in json['read'] as List<dynamic>? ?? const []) Read.fromJson(read as Map<String, dynamic>),
    ],
    draft: switch (json['draft']) {
      final Map<String, dynamic> draft => Draft.fromJson(draft),
      _ => null,
    },
    custom: _customData(json, _threadV1Keys),
  );
}

// The keys a v1 thread carries besides its custom data.
const _threadV1Keys = [
  'active_participant_count',
  'channel_cid',
  'channel',
  'created_at',
  'updated_at',
  'deleted_at',
  'created_by_user_id',
  'created_by',
  'title',
  'parent_message_id',
  'parent_message',
  'reply_count',
  'participant_count',
  'thread_participants',
  'last_message_at',
  'latest_replies',
  'read',
  'draft',
];

ThreadParticipant _threadParticipantFromV1Json(Map<String, dynamic> json) => ThreadParticipant(
  channelCid: json['channel_cid'] as String,
  createdAt: _dateTime.fromJson(json['created_at'] as Object),
  lastReadAt: _dateTime.fromJson(json['last_read_at'] as Object),
  lastThreadMessageAt: _optionalDateTime(json['last_thread_message_at']),
  leftThreadAt: _optionalDateTime(json['left_thread_at']),
  threadId: json['thread_id'] as String?,
  userId: json['user_id'] as String?,
  user: switch (json['user']) {
    final Map<String, dynamic> user => User.fromJson(user),
    _ => null,
  },
);

/// Converts a [Device] to and from its v1 `id` and `push_provider` keys.
// TODO(openapi-migration): remove in group 09
@internal
class DeviceV1JsonConverter implements JsonConverter<Device, Map<String, dynamic>> {
  /// Creates a new [DeviceV1JsonConverter].
  const DeviceV1JsonConverter();

  // Reads the keys directly rather than through the generated device type: that type requires `user_id` and
  // `created_at`, which a device written by [toJson] does not carry.
  @override
  Device fromJson(Map<String, dynamic> json) => Device(
    id: json['id'] as String,
    pushProvider: PushProvider(json['push_provider'] as String),
  );

  @override
  Map<String, dynamic> toJson(Device device) => {
    'id': device.id,
    'push_provider': device.pushProvider,
  };
}

/// Reads the user groups a message mentions from their v1 keys.
///
/// Decode-only: [Message.mentionedGroups] is never written back to JSON.
// TODO(openapi-migration): remove in group 10
@internal
List<UserGroup>? userGroupsFromV1Json(List<dynamic>? json) {
  return json?.map((group) => _userGroupFromV1Json(group as Map<String, dynamic>)).toList();
}

/// Reads the moderation outcome of a message from its v1 keys.
///
/// Decode-only: [Message.moderation] is never written back to JSON.
// TODO(openapi-migration): remove in group 10
@internal
Moderation? moderationFromV1Json(Map<String, dynamic>? json) {
  if (json == null) return null;
  return Moderation(
    action: ModerationAction.fromJson(json['action'] as String),
    originalText: json['original_text'] as String,
    textHarms: (json['text_harms'] as List<dynamic>?)?.map((e) => e as String).toList(),
    imageHarms: (json['image_harms'] as List<dynamic>?)?.map((e) => e as String).toList(),
    blocklistMatched: json['blocklist_matched'] as String?,
    semanticFilterMatched: json['semantic_filter_matched'] as String?,
    platformCircumvented: json['platform_circumvented'] as bool? ?? false,
  );
}

/// Reads the reaction groups of a message from their v1 keys.
///
/// Decode-only: [Message.reactionGroups] is never written back to JSON.
// TODO(openapi-migration): remove in group 10
@internal
Map<String, ReactionGroup>? reactionGroupsFromV1Json(Map<String, dynamic>? json) {
  return json?.map((type, group) => MapEntry(type, _reactionGroupFromV1Json(group as Map<String, dynamic>)));
}

ReactionGroup _reactionGroupFromV1Json(Map<String, dynamic> json) => ReactionGroup(
  count: (json['count'] as num?)?.toInt() ?? 0,
  sumScores: (json['sum_scores'] as num?)?.toInt() ?? 0,
  firstReactionAt: _optionalDateTime(json['first_reaction_at']),
  lastReactionAt: _optionalDateTime(json['last_reaction_at']),
);

// Dates arrive as ISO-8601 strings on v1 and as epoch nanoseconds on v2; the converter reads both.
const _dateTime = StreamDateTimeConverter();

// Reads the keys directly rather than through the generated group type, whose members require `app_pk`: a payload
// without it should not fail the whole message.
UserGroup _userGroupFromV1Json(Map<String, dynamic> json) => UserGroup(
  createdAt: _dateTime.fromJson(json['created_at'] as Object),
  createdBy: json['created_by'] as String?,
  description: json['description'] as String?,
  id: json['id'] as String,
  members: (json['members'] as List<dynamic>?)
      ?.map((member) => _userGroupMemberFromV1Json(member as Map<String, dynamic>))
      .toList(),
  name: json['name'] as String,
  teamId: json['team_id'] as String?,
  updatedAt: _dateTime.fromJson(json['updated_at'] as Object),
);

UserGroupMember _userGroupMemberFromV1Json(Map<String, dynamic> json) => UserGroupMember(
  createdAt: _dateTime.fromJson(json['created_at'] as Object),
  groupId: json['group_id'] as String,
  isAdmin: json['is_admin'] as bool,
  userId: json['user_id'] as String,
);

/// Reads a [Poll] from its v1 keys.
///
/// Custom data sits at the root of the v1 map, beside the known keys.
// TODO(openapi-migration): remove once events and messages decode v2 payloads
@internal
Poll? pollFromV1Json(Map<String, dynamic>? json) {
  if (json == null) return null;
  return Poll(
    id: json['id'] as String?,
    name: json['name'] as String,
    nameI18n: _translations(json['name_i18n']),
    description: json['description'] as String?,
    descriptionI18n: _translations(json['description_i18n']),
    options: (json['options'] as List<dynamic>)
        .map((option) => _pollOptionFromV1Json(option as Map<String, dynamic>))
        .toList(),
    votingVisibility: switch (json['voting_visibility']) {
      final String value => VotingVisibility(value),
      _ => VotingVisibility.public,
    },
    enforceUniqueVote: json['enforce_unique_vote'] as bool? ?? true,
    maxVotesAllowed: (json['max_votes_allowed'] as num?)?.toInt(),
    allowAnswers: json['allow_answers'] as bool? ?? false,
    latestAnswers: _pollVotesFromV1Json(json['latest_answers']) ?? const [],
    answersCount: (json['answers_count'] as num?)?.toInt() ?? 0,
    allowUserSuggestedOptions: json['allow_user_suggested_options'] as bool? ?? false,
    isClosed: json['is_closed'] as bool? ?? false,
    createdAt: _optionalDateTime(json['created_at']),
    updatedAt: _optionalDateTime(json['updated_at']),
    voteCountsByOption:
        (json['vote_counts_by_option'] as Map<String, dynamic>?)?.map(
          (optionId, count) => MapEntry(optionId, (count as num).toInt()),
        ) ??
        const {},
    voteCount: (json['vote_count'] as num?)?.toInt() ?? 0,
    latestVotesByOption:
        (json['latest_votes_by_option'] as Map<String, dynamic>?)?.map(
          (optionId, votes) => MapEntry(optionId, _pollVotesFromV1Json(votes)!),
        ) ??
        const {},
    createdById: json['created_by_id'] as String?,
    createdBy: switch (json['created_by']) {
      final Map<String, dynamic> user => User.fromJson(user),
      _ => null,
    },
    ownVotesAndAnswers: _pollVotesFromV1Json(json['own_votes']) ?? const [],
    custom: _customData(json, _pollV1Keys),
  );
}

/// Reads a [PollVote] from its v1 keys.
// TODO(openapi-migration): remove once WebSocket events decode v2 payloads
@internal
PollVote? pollVoteFromV1Json(Map<String, dynamic>? json) => json == null ? null : _pollVoteFromV1Json(json);

PollOption _pollOptionFromV1Json(Map<String, dynamic> json) => PollOption(
  id: json['id'] as String?,
  text: json['text'] as String,
  textI18n: _translations(json['text_i18n']),
  custom: _customData(json, _pollOptionV1Keys),
);

List<PollVote>? _pollVotesFromV1Json(Object? json) =>
    (json as List<dynamic>?)?.map((vote) => _pollVoteFromV1Json(vote as Map<String, dynamic>)).toList();

PollVote _pollVoteFromV1Json(Map<String, dynamic> json) => PollVote(
  id: json['id'] as String?,
  pollId: json['poll_id'] as String?,
  optionId: json['option_id'] as String?,
  answerText: json['answer_text'] as String?,
  answerTextI18n: _translations(json['answer_text_i18n']),
  createdAt: _optionalDateTime(json['created_at']),
  updatedAt: _optionalDateTime(json['updated_at']),
  userId: json['user_id'] as String?,
  user: switch (json['user']) {
    final Map<String, dynamic> user => User.fromJson(user),
    _ => null,
  },
);

Map<String, String>? _translations(Object? json) => switch (json) {
  final Map<String, dynamic> translations => Map<String, String>.from(translations),
  _ => null,
};

DateTime? _optionalDateTime(Object? json) => json == null ? null : _dateTime.fromJson(json);

// The keys a v1 poll carries besides its custom data.
const _pollV1Keys = [
  'id',
  'name',
  'name_i18n',
  'description',
  'description_i18n',
  'options',
  'voting_visibility',
  'enforce_unique_vote',
  'max_votes_allowed',
  'allow_user_suggested_options',
  'allow_answers',
  'is_closed',
  'created_at',
  'updated_at',
  'vote_counts_by_option',
  'votes',
  'own_votes',
  'vote_count',
  'answers_count',
  'latest_votes_by_option',
  'latest_answers',
  'created_by_id',
  'created_by',
];

// The keys a v1 poll option carries besides its custom data.
const _pollOptionV1Keys = [
  'id',
  'text',
  'text_i18n',
];

Map<String, Object?> _customData(Map<String, dynamic> json, List<String> knownKeys) =>
    Serializer.moveToExtraDataFromRoot(json, knownKeys)['extra_data'] as Map<String, Object?>;
