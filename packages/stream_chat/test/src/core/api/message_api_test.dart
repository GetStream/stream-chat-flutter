import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/src/core/api/message_api.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../mocks.dart';

void main() {
  Response successResponse(String path, {Object? data}) => Response(
    data: data,
    requestOptions: RequestOptions(path: path),
    statusCode: 200,
  );

  late final client = MockHttpClient();
  late MessageApi messageApi;

  setUp(() {
    messageApi = MessageApi(client);
  });

  test('sendMessage', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final message = Message(id: 'test-message-id', text: 'test-message-text');

    const path = '/channels/$channelType/$channelId/message';

    when(
      () => client.post(
        path,
        data: {
          'message': message,
          'skip_push': false,
          'skip_enrich_url': false,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'message': message.toJson(),
        },
      ),
    );

    final res = await messageApi.sendMessage(channelId, channelType, message);

    expect(res, isNotNull);
    expect(res.message.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendMessage with skipPush: true', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final message = Message(id: 'test-message-id', text: 'test-message-text');

    const path = '/channels/$channelType/$channelId/message';

    when(
      () => client.post(
        path,
        data: {
          'message': message,
          'skip_push': true,
          'skip_enrich_url': false,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'message': message.toJson(),
        },
      ),
    );

    final res = await messageApi.sendMessage(
      channelId,
      channelType,
      message,
      skipPush: true,
    );

    expect(res, isNotNull);
    expect(res.message.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('getMessagesById', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const messageIds = ['test-message-id-1', 'test-message-id-2'];

    const path = '/channels/$channelType/$channelId/messages';

    final messages = List.generate(
      3,
      (index) => Message(id: 'test-message-id-$index'),
    );

    when(
      () => client.get(
        path,
        queryParameters: {'ids': messageIds.join(',')},
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'messages': [...messages.map((it) => it.toJson())],
        },
      ),
    );

    final res = await messageApi.getMessagesById(
      channelId,
      channelType,
      messageIds,
    );

    expect(res, isNotNull);
    expect(res.messages.length, messages.length);

    verify(
      () => client.get(path, queryParameters: any(named: 'queryParameters')),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('getMessage', () async {
    const messageId = 'test-message-id';

    const path = '/messages/$messageId';

    final message = Message(id: messageId);

    when(() => client.get(path)).thenAnswer((_) async => successResponse(path, data: {'message': message.toJson()}));

    final res = await messageApi.getMessage(messageId);

    expect(res, isNotNull);
    expect(res.message.id, messageId);

    verify(() => client.get(path)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('updateMessage', () async {
    final message = Message(id: 'test-message-id');

    final path = '/messages/${message.id}';

    when(
      () => client.post(
        path,
        data: {
          'message': message,
          'skip_push': false,
          'skip_enrich_url': false,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(path, data: {'message': message.toJson()}),
    );

    final res = await messageApi.updateMessage(message);

    expect(res, isNotNull);
    expect(res.message.id, message.id);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('partialUpdateMessage', () async {
    const messageId = 'test-message-id';

    const set = {'text': 'Update Message text'};
    const unset = ['pinExpires'];

    const path = '/messages/$messageId';
    final message = Message(id: 'test-message-id', text: set['text']);

    when(
      () => client.put(
        path,
        data: {
          'set': set,
          'unset': unset,
          'skip_enrich_url': false,
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(path, data: {'message': message.toJson()}),
    );

    final res = await messageApi.partialUpdateMessage(
      messageId,
      set: set,
      unset: unset,
    );

    expect(res, isNotNull);
    expect(res.message.id, message.id);
    expect(res.message.text, set['text']);
    expect(res.message.pinExpires, isNull);

    verify(
      () => client.put(
        path,
        data: {
          'set': set,
          'unset': unset,
          'skip_enrich_url': false,
        },
      ),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('deleteMessage', () async {
    const messageId = 'test-message-id';

    const path = '/messages/$messageId';
    const params = {'delete_for_me': true};

    when(() => client.delete(path, queryParameters: params)).thenAnswer(
      (_) async => successResponse(path, data: <String, dynamic>{}),
    );

    final res = await messageApi.deleteMessage(messageId, deleteForMe: true);

    expect(res, isNotNull);

    verify(() => client.delete(path, queryParameters: params)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendAction', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const messageId = 'test-message-id';
    const formData = {'test-key': 'test-data'};

    const path = '/messages/$messageId/action';

    when(
      () => client.post(
        path,
        data: {
          'id': channelId,
          'type': channelType,
          'form_data': formData,
          'message_id': messageId,
        },
      ),
    ).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await messageApi.sendAction(
      channelId,
      channelType,
      messageId,
      formData,
    );

    expect(res, isNotNull);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendReaction', () async {
    const messageId = 'test-message-id';
    const reactionType = 'test-reaction-type';

    const path = '/messages/$messageId/reaction';

    final message = Message(id: messageId);
    final reaction = Reaction(type: reactionType, messageId: messageId);

    when(
      () => client.post(
        path,
        data: jsonEncode({
          'reaction': {'type': reactionType, 'score': 1},
          'skip_push': false,
          'enforce_unique': false,
        }),
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'message': message.toJson(),
          'reaction': {'type': reactionType, 'score': 1, 'message_id': messageId},
        },
      ),
    );

    final res = await messageApi.sendReaction(messageId, reaction);

    expect(res, isNotNull);
    expect(res.message.id, messageId);
    expect(res.reaction.messageId, messageId);
    expect(res.reaction.type, reactionType);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendMessageMark posts the mark type and returns the mark', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/marks';
    final mark = MessageMark(
      type: MessageMarkType.played,
      messageId: messageId,
      userId: 'listener',
      createdAt: DateTime.utc(2026, 11, 20, 10),
    );

    final requestBody = jsonEncode({'type': 'played'});

    when(() => client.post(path, data: requestBody)).thenAnswer(
      (_) async => successResponse(
        path,
        data: {'mark': mark.toJson(), 'created': true},
      ),
    );

    final res = await messageApi.sendMessageMark(
      messageId,
      MessageMarkType.played,
    );

    expect(res.mark, mark);
    expect(res.created, isTrue);

    verify(() => client.post(path, data: requestBody)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryMessageMarks posts the type filter, limit and cursor', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/marks/query';
    final requestBody = jsonEncode({
      'filter': {'type': 'played'},
      'limit': 50,
      'next': 'page-2',
    });
    final mark = MessageMark(
      type: MessageMarkType.played,
      messageId: messageId,
      userId: 'listener',
      user: User(id: 'listener'),
      createdAt: DateTime.utc(2026, 11, 20, 10),
    );

    when(() => client.post(path, data: requestBody)).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'marks': [mark.toJson()],
          'next': 'page-3',
        },
      ),
    );

    const query = MessageMarksQuery(
      messageId: messageId,
      type: MessageMarkType.played,
      limit: 50,
      next: 'page-2',
    );
    final res = await messageApi.queryMessageMarks(query);

    expect(res.marks.single.userId, 'listener');
    expect(res.marks.single.user?.id, 'listener');
    expect(res.next, 'page-3');

    verify(() => client.post(path, data: requestBody)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryMessageMarks for only a message posts an empty body', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/marks/query';

    when(() => client.post(path, data: jsonEncode({}))).thenAnswer(
      (_) async => successResponse(path, data: {'marks': <Object?>[]}),
    );

    const query = MessageMarksQuery(messageId: messageId);
    final res = await messageApi.queryMessageMarks(query);

    expect(res.marks, isEmpty);
    expect(res.next, isNull);

    verify(() => client.post(path, data: jsonEncode({}))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('sendReaction with enforceUnique: true', () async {
    const messageId = 'test-message-id';
    const reactionType = 'test-reaction-type';

    const path = '/messages/$messageId/reaction';

    final message = Message(id: messageId);
    final reaction = Reaction(type: reactionType, messageId: messageId);

    when(
      () => client.post(
        path,
        data: jsonEncode({
          'reaction': {'type': reactionType, 'score': 1},
          'skip_push': false,
          'enforce_unique': true,
        }),
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'message': message.toJson(),
          'reaction': {'type': reactionType, 'score': 1, 'message_id': messageId},
        },
      ),
    );

    final res = await messageApi.sendReaction(
      messageId,
      reaction,
      enforceUnique: true,
    );

    expect(res, isNotNull);
    expect(res.message.id, messageId);
    expect(res.reaction.messageId, messageId);
    expect(res.reaction.type, reactionType);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('deleteReaction', () async {
    const messageId = 'test-message-id';
    const reactionType = 'test-reaction-type';

    const path = '/messages/$messageId/reaction/$reactionType';

    when(() => client.delete(path)).thenAnswer((_) async => successResponse(path, data: <String, dynamic>{}));

    final res = await messageApi.deleteReaction(messageId, reactionType);

    expect(res, isNotNull);

    verify(() => client.delete(path)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('getReactions', () async {
    const messageId = 'test-message-id';
    const options = PaginationParams();

    const path = '/messages/$messageId/reactions';

    final reactions = List.generate(
      3,
      (index) => Reaction(
        type: 'test-reaction-type-$index',
        messageId: messageId,
      ),
    );

    when(
      () => client.get(
        path,
        queryParameters: {
          ...const PaginationParams().toJson(),
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'reactions': [
            ...reactions.map(
              (it) => {'type': it.type, 'score': it.score, 'message_id': messageId},
            ),
          ],
        },
      ),
    );

    final res = await messageApi.getReactions(messageId, pagination: options);

    expect(res, isNotNull);
    expect(res.reactions.length, reactions.length);
    expect(res.reactions.every((it) => it.messageId == messageId), isTrue);

    verify(
      () => client.get(path, queryParameters: any(named: 'queryParameters')),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('translateMessage', () async {
    const messageId = 'test-message-id';
    const messageText = 'hello';
    const language = 'hi'; // Hindi
    final message = Message(id: messageId, text: messageText);

    final path = '/messages/${message.id}/translate';

    const translatedMessageText = 'नमस्ते';
    final translatedMessage = Message(
      i18n: const {
        language: translatedMessageText,
      },
    );

    when(
      () => client.post(
        path,
        data: {'language': language},
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'message': {
            ...translatedMessage.toJson(),
            'i18n': {
              language: translatedMessageText,
            },
          },
        },
      ),
    );

    final res = await messageApi.translateMessage(messageId, language);

    expect(res, isNotNull);
    expect(res.message.i18n?.containsKey(language), isTrue);
    expect(res.message.i18n?[language], translatedMessageText);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('getReplies', () async {
    const parentId = 'test-parent-id';
    const options = PaginationParams();

    const path = '/messages/$parentId/replies';

    final messages = List.generate(
      3,
      (index) => Message(
        id: 'test-message-id-$index',
        parentId: parentId,
      ),
    );

    when(
      () => client.get(
        path,
        queryParameters: {
          ...options.toJson(),
        },
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'messages': [...messages.map((it) => it.toJson())],
        },
      ),
    );

    final res = await messageApi.getReplies(parentId, options: options);

    expect(res, isNotNull);
    expect(res.messages.length, messages.length);
    expect(res.messages.every((it) => it.parentId == parentId), isTrue);

    verify(
      () => client.get(path, queryParameters: any(named: 'queryParameters')),
    ).called(1);
    verifyNoMoreInteractions(client);
  });

  test('createDraft', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final draftMessage = DraftMessage(
      id: 'test-draft-id',
      text: 'draft message text',
    );

    const path = '/channels/$channelType/$channelId/draft';

    final draft = Draft(
      channelCid: '$channelType:$channelId',
      createdAt: DateTime.now(),
      message: draftMessage,
    );

    when(
      () => client.post(
        path,
        data: jsonEncode({'message': draftMessage}),
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {'draft': draft.toJson()},
      ),
    );

    final res = await messageApi.createDraft(
      channelId,
      channelType,
      draftMessage,
    );

    expect(res, isNotNull);
    expect(res.draft.channelCid, draft.channelCid);
    expect(res.draft.message.id, draftMessage.id);
    expect(res.draft.message.text, draftMessage.text);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('transcribeMessage asks for the message to be transcribed', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/transcribe';

    when(() => client.post(path)).thenAnswer(
      (_) async => successResponse(path, data: <String, dynamic>{}),
    );

    final res = await messageApi.transcribeMessage(messageId);

    expect(res.message, isNull);

    verify(() => client.post(path)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('transcribeMessage returns the message the response carries', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/transcribe';

    when(() => client.post(path)).thenAnswer(
      (_) async => successResponse(
        path,
        data: <String, dynamic>{
          'message': {
            'id': messageId,
            'attachments': [
              {
                'type': 'voiceRecording',
                'voice_transcript': {'status': 'completed', 'text': 'Hi'},
              },
            ],
          },
        },
      ),
    );

    final res = await messageApi.transcribeMessage(messageId);

    expect(res.message?.attachments.single.voiceTranscript?.text, 'Hi');

    verify(() => client.post(path)).called(1);
    verifyNoMoreInteractions(client);
  });

  test('deleteDraft', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';

    const path = '/channels/$channelType/$channelId/draft';

    when(() => client.delete(path, queryParameters: <String, dynamic>{})).thenAnswer(
      (_) async => successResponse(
        path,
        data: <String, dynamic>{},
      ),
    );

    final res = await messageApi.deleteDraft(
      channelId,
      channelType,
    );

    expect(res, isNotNull);

    verify(() => client.delete(path, queryParameters: <String, dynamic>{}));
    verifyNoMoreInteractions(client);
  });

  test('deleteDraft with parentId', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const parentId = 'test-parent-id';

    const path = '/channels/$channelType/$channelId/draft';

    when(() => client.delete(path, queryParameters: {'parent_id': parentId})).thenAnswer(
      (_) async => successResponse(
        path,
        data: <String, dynamic>{},
      ),
    );

    final res = await messageApi.deleteDraft(
      channelId,
      channelType,
      parentId: parentId,
    );

    expect(res, isNotNull);

    verify(() => client.delete(path, queryParameters: {'parent_id': parentId}));
    verifyNoMoreInteractions(client);
  });

  test('getDraft', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    final draftMessage = DraftMessage(
      id: 'test-draft-id',
      text: 'draft message text',
    );

    const path = '/channels/$channelType/$channelId/draft';

    final draft = Draft(
      channelCid: '$channelType:$channelId',
      createdAt: DateTime.now(),
      message: draftMessage,
    );

    when(() => client.get(path, queryParameters: <String, dynamic>{})).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'draft': draft.toJson(),
        },
      ),
    );

    final res = await messageApi.getDraft(
      channelId,
      channelType,
    );

    expect(res, isNotNull);
    expect(res.draft.channelCid, draft.channelCid);
    expect(res.draft.message.id, draftMessage.id);
    expect(res.draft.message.text, draftMessage.text);

    verify(() => client.get(path, queryParameters: <String, dynamic>{}));
    verifyNoMoreInteractions(client);
  });

  test('getDraft with parentId', () async {
    const channelId = 'test-channel-id';
    const channelType = 'test-channel-type';
    const parentId = 'test-parent-id';
    final draftMessage = DraftMessage(
      id: 'test-draft-id',
      text: 'draft message text',
      parentId: parentId,
    );

    const path = '/channels/$channelType/$channelId/draft';

    final draft = Draft(
      channelCid: '$channelType:$channelId',
      createdAt: DateTime.now(),
      message: draftMessage,
      parentId: parentId,
    );

    when(
      () => client.get(
        path,
        queryParameters: {'parent_id': parentId},
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'draft': draft.toJson(),
        },
      ),
    );

    final res = await messageApi.getDraft(
      channelId,
      channelType,
      parentId: parentId,
    );

    expect(res, isNotNull);
    expect(res.draft.channelCid, draft.channelCid);
    expect(res.draft.message.id, draftMessage.id);
    expect(res.draft.message.text, draftMessage.text);
    expect(res.draft.parentId, parentId);

    verify(() => client.get(path, queryParameters: {'parent_id': parentId}));
    verifyNoMoreInteractions(client);
  });

  test('queryReactions', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/reactions';

    final reactions = List.generate(
      3,
      (index) => Reaction(
        type: 'test-reaction-type-$index',
        messageId: messageId,
      ),
    );

    when(
      () => client.post(path, data: any(named: 'data')),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'reactions': [
            ...reactions.map(
              (it) => {'type': it.type, 'score': it.score, 'message_id': messageId},
            ),
          ],
          'next': null,
        },
      ),
    );

    final res = await messageApi.queryReactions(messageId);

    expect(res, isNotNull);
    expect(res.reactions.length, reactions.length);
    expect(res.reactions.every((it) => it.messageId == messageId), isTrue);
    expect(res.next, isNull);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryReactions with next cursor', () async {
    const messageId = 'test-message-id';
    const path = '/messages/$messageId/reactions';
    const nextCursor = 'next_page_cursor';

    final reactions = List.generate(
      3,
      (index) => Reaction(
        type: 'test-reaction-type-$index',
        messageId: messageId,
      ),
    );

    when(
      () => client.post(path, data: any(named: 'data')),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'reactions': [
            ...reactions.map(
              (it) => {'type': it.type, 'score': it.score, 'message_id': messageId},
            ),
          ],
          'next': nextCursor,
        },
      ),
    );

    final res = await messageApi.queryReactions(messageId);

    expect(res, isNotNull);
    expect(res.reactions.length, reactions.length);
    expect(res.next, nextCursor);

    verify(() => client.post(path, data: any(named: 'data'))).called(1);
    verifyNoMoreInteractions(client);
  });

  test('queryDrafts', () async {
    const path = '/drafts/query';

    final draftMessages = List.generate(
      3,
      (index) => Draft(
        channelCid: 'messaging:channel-$index',
        createdAt: DateTime.now(),
        message: DraftMessage(id: 'draft-$index', text: 'Draft message $index'),
      ),
    );

    when(
      () => client.post(
        path,
        data: any(named: 'data'),
      ),
    ).thenAnswer(
      (_) async => successResponse(
        path,
        data: {
          'drafts': [...draftMessages.map((it) => it.toJson())],
        },
      ),
    );

    final res = await messageApi.queryDrafts();

    expect(res, isNotNull);
    expect(res.drafts.length, draftMessages.length);

    verify(
      () => client.post(
        path,
        data: any(named: 'data'),
      ),
    ).called(1);

    verifyNoMoreInteractions(client);
  });
}
