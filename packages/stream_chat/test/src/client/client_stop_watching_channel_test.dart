import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../mocks.dart';

void main() {
  test('StreamChatClient.stopWatchingChannel stops watching the channel and succeeds', () async {
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.stopWatchingChannel(type: 'messaging', id: 'general'),
    ).thenAnswer((_) async => const Result.success(api.DurationResponse(duration: '0.01ms')));
    final client = _client(defaultApi);

    final res = await client.stopWatchingChannel('general', 'messaging');

    expect(res.isSuccess, isTrue);
    verify(() => defaultApi.stopWatchingChannel(type: 'messaging', id: 'general')).called(1);
    verifyNoMoreInteractions(defaultApi);
  });

  test('StreamChatClient.stopWatchingChannel returns the failure without throwing', () async {
    const error = StreamClientException(message: 'boom');
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.stopWatchingChannel(
        type: any(named: 'type'),
        id: any(named: 'id'),
      ),
    ).thenAnswer((_) async => const Result.failure(error));
    final client = _client(defaultApi);

    final res = await client.stopWatchingChannel('general', 'messaging');

    expect(res.exceptionOrNull(), error);
  });

  test('StreamChatClient.stopWatchingChannel sends an empty JSON object as the body', () async {
    registerFallbackValue(RequestOptions());
    final adapter = _MockHttpClientAdapter();
    when(() => adapter.fetch(any(), any(), any())).thenAnswer(
      (_) async => ResponseBody.fromString(
        '{"duration":"0.01ms"}',
        201,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      ),
    );
    final client = _client(api.DefaultApi(Dio()..httpClientAdapter = adapter));

    final res = await client.stopWatchingChannel('general', 'messaging');

    expect(res.isSuccess, isTrue);
    final request = verify(() => adapter.fetch(captureAny(), any(), any())).captured.single as RequestOptions;
    expect(request.method, 'POST');
    expect(request.path, '/api/v2/chat/channels/messaging/general/stop-watching');
    expect(request.data, const <String, Object?>{});
  });
}

StreamChatClient _client(api.DefaultApi defaultApi) {
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi);
  addTearDown(client.dispose);
  return client;
}

class _MockHttpClientAdapter extends Mock implements HttpClientAdapter {}
