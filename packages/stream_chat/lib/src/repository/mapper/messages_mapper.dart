import '../../../open_api/api.dart' as api;
import '../../core/models/message.dart';
import '../../core/models/message_mark.dart';
import '../../core/models/moderation.dart';
import '../../core/models/response/delete_message_response.dart';
import '../../core/models/response/get_many_messages_response.dart';
import '../../core/models/response/get_message_response.dart';
import '../../core/models/response/get_replies_response.dart';
import '../../core/models/response/search_messages_response.dart';
import '../../core/models/response/send_action_response.dart';
import '../../core/models/response/send_message_response.dart';
import '../../core/models/response/transcribe_message_response.dart';
import '../../core/models/response/translate_message_response.dart';
import '../../core/models/response/update_message_partial_response.dart';
import '../../core/models/response/update_message_response.dart';
import '../../core/models/search_message_result.dart';
import '../../core/models/translation_language.dart';
import '../../core/util/message_decoding.dart';
import '../../core/util/message_mentions.dart';
import 'attachments_mapper.dart';
import 'channels_mapper.dart';
import 'drafts_mapper.dart';
import 'locations_mapper.dart';
import 'marks_mapper.dart';
import 'polls_mapper.dart';
import 'reactions_mapper.dart';
import 'reminders_mapper.dart';
import 'user_groups_mapper.dart';
import 'users_mapper.dart';

/// Maps a generated [api.GetMessageResponse] to a [GetMessageResponse].
extension GetMessageResponseMapper on api.GetMessageResponse {
  /// Converts this response into a [GetMessageResponse].
  GetMessageResponse toModel() => GetMessageResponse(
    duration: duration,
    message: message.toModel(),
    channel: message.channel.toModel(),
  );
}

/// Maps a generated [api.GetManyMessagesResponse] to a
/// [GetManyMessagesResponse].
extension GetManyMessagesResponseMapper on api.GetManyMessagesResponse {
  /// Converts this response into a [GetManyMessagesResponse].
  GetManyMessagesResponse toModel() => GetManyMessagesResponse(
    duration: duration,
    messages: [for (final message in messages) message.toModel()],
  );
}

/// Maps a generated [api.GetRepliesResponse] to a [GetRepliesResponse].
extension GetRepliesResponseMapper on api.GetRepliesResponse {
  /// Converts this response into a [GetRepliesResponse].
  GetRepliesResponse toModel() => GetRepliesResponse(
    duration: duration,
    messages: [for (final message in messages) message.toModel()],
  );
}

/// Maps a generated [api.TranslateMessageResponse] to a
/// [TranslateMessageResponse].
extension TranslateMessageResponseMapper on api.TranslateMessageResponse {
  /// Converts this response into a [TranslateMessageResponse].
  TranslateMessageResponse toModel() => TranslateMessageResponse(
    duration: duration,
    message: message.toModel(),
  );
}

/// Maps a generated [api.MessageActionResponse] to a [SendActionResponse].
extension MessageActionResponseMapper on api.MessageActionResponse {
  /// Converts this response into a [SendActionResponse].
  SendActionResponse toModel() => SendActionResponse(
    duration: duration,
    message: message?.toModel(),
  );
}

/// Maps a generated [api.SendMessageResponse] to a [SendMessageResponse].
extension SendMessageResponseMapper on api.SendMessageResponse {
  /// Converts this response into a [SendMessageResponse].
  SendMessageResponse toModel() => SendMessageResponse(
    duration: duration,
    message: message.toModel(),
  );
}

/// Maps a generated [api.UpdateMessageResponse] to an [UpdateMessageResponse].
extension UpdateMessageResponseMapper on api.UpdateMessageResponse {
  /// Converts this response into an [UpdateMessageResponse].
  UpdateMessageResponse toModel() => UpdateMessageResponse(
    duration: duration,
    message: message.toModel(),
  );
}

/// Maps a generated [api.UpdateMessagePartialResponse] to an
/// [UpdateMessagePartialResponse].
extension UpdateMessagePartialResponseMapper on api.UpdateMessagePartialResponse {
  /// Converts this response into an [UpdateMessagePartialResponse].
  UpdateMessagePartialResponse toModel() => UpdateMessagePartialResponse(
    duration: duration,
    message: message?.toModel(),
  );
}

/// Maps a generated [api.DeleteMessageResponse] to a [DeleteMessageResponse].
extension DeleteMessageResponseMapper on api.DeleteMessageResponse {
  /// Converts this response into a [DeleteMessageResponse].
  DeleteMessageResponse toModel() => DeleteMessageResponse(
    duration: duration,
    message: message.toModel(),
  );
}

/// Maps a generated [api.SearchResponse] to a [SearchMessagesResponse].
extension SearchResponseMapper on api.SearchResponse {
  /// Converts this response into a [SearchMessagesResponse].
  ///
  /// A result without a message is left out.
  SearchMessagesResponse toModel() => SearchMessagesResponse(
    duration: duration,
    results: [
      for (final result in results)
        if (result.message case final message?)
          SearchMessageResult(message: message.toModel(), channel: message.channel?.toModel()),
    ],
    next: next,
    previous: previous,
  );
}

// TODO(openapi-migration): re-point these mappers in group 10.

/// Maps a generated [api.MessageResponse] to a [Message].
extension MessageResponseMapper on api.MessageResponse {
  /// Converts this response into a [Message].
  ///
  /// The message's type and state follow from whether and when it was deleted
  /// or updated. Without reaction groups, they are built from the reaction
  /// counts and scores.
  Message toModel() => Message(
    id: id,
    text: text,
    type: type,
    attachments: [for (final attachment in attachments) attachment.toModel()],
    mentionedChannel: mentionedChannel,
    mentionedGroupIds: mentionedGroupIds,
    mentionedGroups: mentionedGroups?.map((group) => group.toModel()).toList(),
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: [for (final user in mentionedUsers) user.toModel()],
    silent: silent,
    shadowed: shadowed,
    reactionGroups:
        reactionGroups?.map((type, group) => MapEntry(type, group.toModel())) ??
        reactionGroupsFromCounts(reactionCounts, reactionScores),
    latestReactions: [for (final reaction in latestReactions) reaction.toModel()],
    ownReactions: [for (final reaction in ownReactions) reaction.toModel()],
    markGroups: markGroups?.map((type, group) => MapEntry(MessageMarkType(type), group.toModel())),
    ownMarks: ownMarks?.map((mark) => mark.toModel()).toList(),
    parentId: parentId,
    quotedMessage: quotedMessage?.toModel(),
    quotedMessageId: quotedMessageId,
    replyCount: replyCount,
    threadParticipants: threadParticipants?.map((user) => user.toModel()).toList(),
    showInChannel: showInChannel,
    command: command,
    createdAt: createdAt,
    updatedAt: updatedAt,
    deletedAt: deletedAt,
    deletedForMe: deletedForMe,
    messageTextUpdatedAt: messageTextUpdatedAt,
    user: user.toModel(),
    pinned: pinned,
    pinnedAt: pinnedAt,
    pinExpires: pinExpires,
    pinnedBy: pinnedBy?.toModel(),
    poll: poll?.toModel(),
    pollId: pollId,
    custom: custom,
    i18n: i18n,
    restrictedVisibility: restrictedVisibility,
    moderation: moderation?.toModel(),
    draft: draft?.toModel(),
    reminder: reminder?.toModel(),
    channelRole: member?.channelRole,
    sharedLocation: sharedLocation?.toModel(),
    cid: cid,
    html: html,
    mml: mml,
    deletedReplyCount: deletedReplyCount,
  ).withDerivedState();
}

/// Maps a generated [api.MessageWithChannelResponse] to a [Message].
extension MessageWithChannelResponseMapper on api.MessageWithChannelResponse {
  /// Converts this message into a [Message], leaving out its channel.
  Message toModel() => _asMessageResponse().toModel();

  // Shares the mapping of [MessageResponseMapper], which this type cannot reach
  // because it does not extend [api.MessageResponse].
  api.MessageResponse _asMessageResponse() => api.MessageResponse(
    attachments: attachments,
    cid: cid,
    command: command,
    createdAt: createdAt,
    custom: custom,
    deletedAt: deletedAt,
    deletedForMe: deletedForMe,
    deletedReplyCount: deletedReplyCount,
    draft: draft,
    html: html,
    i18n: i18n,
    id: id,
    imageLabels: imageLabels,
    latestReactions: latestReactions,
    markGroups: markGroups,
    member: member,
    mentionedChannel: mentionedChannel,
    mentionedChannelMembers: mentionedChannelMembers,
    mentionedGroupIds: mentionedGroupIds,
    mentionedGroups: mentionedGroups,
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: mentionedUsers,
    messageTextUpdatedAt: messageTextUpdatedAt,
    mml: mml,
    moderation: moderation,
    ownMarks: ownMarks,
    ownReactions: ownReactions,
    parentId: parentId,
    pinExpires: pinExpires,
    pinned: pinned,
    pinnedAt: pinnedAt,
    pinnedBy: pinnedBy,
    poll: poll,
    pollId: pollId,
    quotedMessage: quotedMessage,
    quotedMessageId: quotedMessageId,
    reactionCounts: reactionCounts,
    reactionGroups: reactionGroups,
    reactionScores: reactionScores,
    reminder: reminder,
    replyCount: replyCount,
    restrictedVisibility: restrictedVisibility,
    shadowed: shadowed,
    sharedLocation: sharedLocation,
    showInChannel: showInChannel,
    silent: silent,
    text: text,
    threadParticipants: threadParticipants,
    type: type,
    updatedAt: updatedAt,
    user: user,
  );
}

/// Maps a generated [api.SearchResultMessage] to a [Message].
extension SearchResultMessageMapper on api.SearchResultMessage {
  /// Converts this search result into a [Message], leaving out its channel.
  Message toModel() => _asMessageResponse().toModel();

  // Shares the mapping of [MessageResponseMapper], which this type cannot reach
  // because it does not extend [api.MessageResponse].
  api.MessageResponse _asMessageResponse() => api.MessageResponse(
    attachments: attachments,
    cid: cid,
    command: command,
    createdAt: createdAt,
    custom: custom,
    deletedAt: deletedAt,
    deletedForMe: deletedForMe,
    deletedReplyCount: deletedReplyCount,
    draft: draft,
    html: html,
    i18n: i18n,
    id: id,
    imageLabels: imageLabels,
    latestReactions: latestReactions,
    markGroups: markGroups,
    member: member,
    mentionedChannel: mentionedChannel,
    mentionedChannelMembers: mentionedChannelMembers,
    mentionedGroupIds: mentionedGroupIds,
    mentionedGroups: mentionedGroups,
    mentionedHere: mentionedHere,
    mentionedRoles: mentionedRoles,
    mentionedUsers: mentionedUsers,
    messageTextUpdatedAt: messageTextUpdatedAt,
    mml: mml,
    moderation: moderation,
    ownMarks: ownMarks,
    ownReactions: ownReactions,
    parentId: parentId,
    pinExpires: pinExpires,
    pinned: pinned,
    pinnedAt: pinnedAt,
    pinnedBy: pinnedBy,
    poll: poll,
    pollId: pollId,
    quotedMessage: quotedMessage,
    quotedMessageId: quotedMessageId,
    reactionCounts: reactionCounts,
    reactionGroups: reactionGroups,
    reactionScores: reactionScores,
    reminder: reminder,
    replyCount: replyCount,
    restrictedVisibility: restrictedVisibility,
    shadowed: shadowed,
    sharedLocation: sharedLocation,
    showInChannel: showInChannel,
    silent: silent,
    text: text,
    threadParticipants: threadParticipants,
    type: type,
    updatedAt: updatedAt,
    user: user,
  );
}

/// Maps a [Message] to the generated [api.MessageRequest] that sends or updates
/// it.
extension MessageRequestMapper on Message {
  /// Converts this message into the request that sends or updates it.
  ///
  /// The mentions the text no longer contains are left out.
  ///
  /// A [command] is written into the text as `/command text`. A message without
  /// text sends `/command null`.
  ///
  /// Only a regular or system [type] is sent.
  api.MessageRequest toRequest() {
    final message = removeMentionsIfNotIncluded();

    return api.MessageRequest(
      id: message.id,
      text: switch (message.command) {
        final command? when command.isNotEmpty => '/$command ${message.text}',
        _ => message.text,
      },
      type: switch (MessageType.toJson(message.type)) {
        final type? => api.MessageRequestType(type),
        null => null,
      },
      attachments: [for (final attachment in message.attachments) attachment.toRequest()],
      mentionedChannel: message.mentionedChannel,
      mentionedGroupIds: message.mentionedGroupIds,
      mentionedHere: message.mentionedHere,
      mentionedRoles: message.mentionedRoles,
      mentionedUsers: [for (final user in message.mentionedUsers) user.id],
      parentId: message.parentId,
      quotedMessageId: message.quotedMessageId,
      showInChannel: message.showInChannel,
      silent: message.silent,
      pinned: message.pinned,
      pinExpires: message.pinExpires,
      pollId: message.pollId,
      restrictedVisibility: message.restrictedVisibility,
      sharedLocation: message.sharedLocation?.toRequest(),
      custom: message.custom,
    );
  }
}

/// Maps a [TranslationLanguage] to the generated
/// [api.TranslateMessageRequestLanguage].
extension TranslationLanguageRequestMapper on TranslationLanguage {
  /// Converts this language into an [api.TranslateMessageRequestLanguage].
  api.TranslateMessageRequestLanguage toRequest() => api.TranslateMessageRequestLanguage(this);
}

/// Maps a generated [api.ModerationV2Response] to a [Moderation].
extension ModerationV2ResponseMapper on api.ModerationV2Response {
  /// Converts this response into a [Moderation].
  Moderation toModel() => Moderation(
    action: ModerationAction.fromJson(action),
    originalText: originalText,
    textHarms: textHarms,
    imageHarms: imageHarms,
    blocklistMatched: blocklistMatched,
    semanticFilterMatched: semanticFilterMatched,
    platformCircumvented: platformCircumvented ?? false,
  );
}

/// Maps an [api.TranscribeMessageResponse] to a [TranscribeMessageResponse].
extension TranscribeMessageResponseMapper on api.TranscribeMessageResponse {
  /// Converts this response into a [TranscribeMessageResponse].
  TranscribeMessageResponse toModel() => TranscribeMessageResponse(
    duration: duration,
    message: message.toModel(),
  );
}
