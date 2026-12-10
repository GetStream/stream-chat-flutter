/// @docImport '../models/attachment.dart';
library;

import 'dart:convert';

import '../http/stream_http_client.dart';
import '../models/message.dart';
import '../models/message_mark.dart';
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
