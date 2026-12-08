/// @docImport '../models/attachment.dart';
library;

import 'dart:convert';

import '../http/stream_http_client.dart';
import '../models/converters/v1_json_converters.dart';
import '../models/draft.dart';
import '../models/draft_message.dart';
import '../models/message.dart';
import '../models/message_mark.dart';
import '../models/reaction.dart';
import 'requests.dart';
import 'responses.dart';

/// Defines the api dedicated to messages operations
class MessageApi {
  /// Initialize a new message api
  MessageApi(this._client);

  final StreamHttpClient _client;

  /// Sends the [message] to the given [channelId] of given [channelType]
  Future<SendMessageResponse> sendMessage(
    String channelId,
    String channelType,
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    final response = await _client.post(
      '/channels/$channelType/$channelId/message',
      data: {
        'message': message,
        'skip_push': skipPush,
        'skip_enrich_url': skipEnrichUrl,
      },
    );
    return SendMessageResponse.fromJson(response.data);
  }

  /// Creates a draft for the given [channelId] of type [channelType].
  ///
  /// Returns a [CreateDraftResponse] containing the draft.
  Future<CreateDraftResponse> createDraft(
    String channelId,
    String channelType,
    DraftMessage message,
  ) async {
    final response = await _client.post(
      '/channels/$channelType/$channelId/draft',
      data: jsonEncode({'message': message}),
    );
    return CreateDraftResponse.fromJson(response.data);
  }

  /// Deletes the draft for the given [channelId] of type [channelType].
  ///
  /// Optionally, you can provide a [parentId] if the draft is in a thread.
  ///
  /// Returns an [EmptyResponse] on success.
  Future<EmptyResponse> deleteDraft(
    String channelId,
    String channelType, {
    String? parentId,
  }) async {
    final response = await _client.delete(
      '/channels/$channelType/$channelId/draft',
      queryParameters: {
        if (parentId != null) 'parent_id': parentId,
      },
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Retrieves a draft from the given [channelId] of type [channelType]
  ///
  /// Optionally, you can provide a [parentId] if the draft is in a thread.
  ///
  /// Returns a [GetDraftResponse] containing the draft message.
  Future<GetDraftResponse> getDraft(
    String channelId,
    String channelType, {
    String? parentId,
  }) async {
    final response = await _client.get(
      '/channels/$channelType/$channelId/draft',
      queryParameters: {
        if (parentId != null) 'parent_id': parentId,
      },
    );
    return GetDraftResponse.fromJson(response.data);
  }

  /// Retrieves a list of draft for the current user.
  ///
  /// Optionally, you can provide a [filter] to filter the drafts,
  /// a [sort] order to sort the drafts, and [pagination] parameters to paginate
  /// the results.
  ///
  /// Returns a [QueryDraftsResponse] containing the list of draft.
  Future<QueryDraftsResponse> queryDrafts({
    DraftFilter? filter,
    List<DraftSort>? sort,
    PaginationParams? pagination,
  }) async {
    final response = await _client.post(
      '/drafts/query',
      data: jsonEncode({
        if (filter != null) 'filter': filter,
        if (sort != null) 'sort': sort,
        if (pagination != null) ...pagination.toJson(),
      }),
    );
    return QueryDraftsResponse.fromJson(response.data);
  }

  /// Retrieves a list of messages by [messageIDs]
  /// from the given [channelId] of type [channelType]
  Future<GetMessagesByIdResponse> getMessagesById(
    String channelId,
    String channelType,
    List<String> messageIDs,
  ) async {
    final response = await _client.get(
      '/channels/$channelType/$channelId/messages',
      queryParameters: {'ids': messageIDs.join(',')},
    );
    return GetMessagesByIdResponse.fromJson(response.data);
  }

  /// Get a message by [messageId]
  Future<GetMessageResponse> getMessage(String messageId) async {
    final response = await _client.get(
      '/messages/$messageId',
    );
    return GetMessageResponse.fromJson(response.data);
  }

  /// Updates the given [message]
  Future<UpdateMessageResponse> updateMessage(
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    final response = await _client.post(
      '/messages/${message.id}',
      data: {
        'message': message,
        'skip_push': skipPush,
        'skip_enrich_url': skipEnrichUrl,
      },
    );
    return UpdateMessageResponse.fromJson(response.data);
  }

  /// Partially update the given [messageId]
  /// Use [set] to define values to be set
  /// Use [unset] to define values to be unset
  Future<UpdateMessageResponse> partialUpdateMessage(
    String messageId, {
    Map<String, Object?>? set,
    List<String>? unset,
    bool skipEnrichUrl = false,
  }) async {
    final response = await _client.put(
      '/messages/$messageId',
      data: {
        if (set != null) 'set': set,
        if (unset != null) 'unset': unset,
        'skip_enrich_url': skipEnrichUrl,
      },
    );
    return UpdateMessageResponse.fromJson(response.data);
  }

  /// Deletes the given [messageId]
  Future<EmptyResponse> deleteMessage(
    String messageId, {
    bool? hard,
    bool? deleteForMe,
  }) async {
    if (hard == true && deleteForMe == true) {
      throw ArgumentError(
        'Both hard and deleteForMe cannot be set at the same time.',
      );
    }

    final response = await _client.delete(
      '/messages/$messageId',
      queryParameters: {
        if (hard != null) 'hard': hard,
        if (deleteForMe != null) 'delete_for_me': deleteForMe,
      },
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Send action for a specific [messageId]
  /// of the given [channelId] of given [channelType]
  Future<SendActionResponse> sendAction(
    String channelId,
    String channelType,
    String messageId,
    Map<String, Object?> formData,
  ) async {
    final response = await _client.post(
      '/messages/$messageId/action',
      data: {
        'id': channelId,
        'type': channelType,
        'form_data': formData,
        'message_id': messageId,
      },
    );
    return SendActionResponse.fromJson(response.data);
  }

  /// Send a [reactionType] for this [messageId]
  /// Set [enforceUnique] to true to remove the existing user reaction
  Future<SendReactionResponse> sendReaction(
    String messageId,
    Reaction reaction, {
    bool skipPush = false,
    bool enforceUnique = false,
  }) async {
    final response = await _client.post(
      '/messages/$messageId/reaction',
      data: json.encode({
        'reaction': const ReactionV1JsonConverter().toJson(reaction),
        'skip_push': skipPush,
        'enforce_unique': enforceUnique,
      }),
    );
    return SendReactionResponse.fromJson(response.data);
  }

  /// Delete a [reactionType] from this [messageId]
  Future<EmptyResponse> deleteReaction(
    String messageId,
    String reactionType,
  ) async {
    final response = await _client.delete(
      '/messages/$messageId/reaction/$reactionType',
    );
    return EmptyResponse.fromJson(response.data);
  }

  /// Get all the reactions for a [messageId]
  Future<QueryReactionsResponse> getReactions(
    String messageId, {
    PaginationParams? pagination,
  }) async {
    final response = await _client.get(
      '/messages/$messageId/reactions',
      queryParameters: {
        if (pagination != null) ...pagination.toJson(),
      },
    );
    return QueryReactionsResponse.fromJson(response.data);
  }

  /// Queries reactions for a [messageId] with optional [filter], [sort],
  /// and [pagination].
  ///
  /// Unlike [getReactions], this method supports filtering by reaction type,
  /// user ID, or creation date, sorting, and cursor-based pagination.
  Future<QueryReactionsResponse> queryReactions(
    String messageId, {
    ReactionFilter? filter,
    List<ReactionSort>? sort,
    PaginationParams? pagination,
  }) async {
    final response = await _client.post(
      '/messages/$messageId/reactions',
      data: jsonEncode({
        if (filter != null) 'filter': filter.toJson(),
        if (sort != null) 'sort': sort.map((e) => e.toJson()).toList(),
        if (pagination != null) ...pagination.toJson(),
      }),
    );
    return QueryReactionsResponse.fromJson(response.data);
  }

  /// Marks the message [messageId] with [type].
  Future<SendMessageMarkResponse> sendMessageMark(
    String messageId,
    MessageMarkType type,
  ) async {
    final response = await _client.post(
      '/messages/$messageId/marks',
      data: jsonEncode({'type': type}),
    );
    return SendMessageMarkResponse.fromJson(response.data);
  }

  /// Returns the page of marks the [query] asks for.
  Future<QueryMessageMarksResponse> queryMessageMarks(
    MessageMarksQuery query,
  ) async {
    final response = await _client.post(
      '/messages/${query.messageId}/marks/query',
      data: jsonEncode(query),
    );
    return QueryMessageMarksResponse.fromJson(response.data);
  }

  /// Translates the [messageId] in provided [language]
  Future<TranslateMessageResponse> translateMessage(
    String messageId,
    String language,
  ) async {
    final response = await _client.post(
      '/messages/$messageId/translate',
      data: {'language': language},
    );
    return TranslateMessageResponse.fromJson(response.data);
  }

  /// Transcribes the voice recordings in the message with [messageId].
  ///
  /// {@template transcribeMessage}
  /// Completes before the transcripts are ready, which later arrive on each
  /// recording's [Attachment.voiceTranscript]. Recordings that already have a
  /// transcript, including a failed one, are skipped, and come back with it in
  /// [TranscribeMessageResponse.message].
  ///
  /// Throws if voice transcription is not enabled for the app, or if the
  /// message is not a regular message or reply with a voice recording.
  /// {@endtemplate}
  Future<TranscribeMessageResponse> transcribeMessage(String messageId) async {
    final response = await _client.post('/messages/$messageId/transcribe');
    return TranscribeMessageResponse.fromJson(response.data);
  }

  /// Lists all the message replies for the [parentId]
  Future<QueryRepliesResponse> getReplies(
    String parentId, {
    PaginationParams? options,
  }) async {
    final response = await _client.get(
      '/messages/$parentId/replies',
      queryParameters: {
        if (options != null) ...options.toJson(),
      },
    );
    return QueryRepliesResponse.fromJson(response.data);
  }
}
