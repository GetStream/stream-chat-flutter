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
}
