import 'package:dio/dio.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/src/core/http/interceptor/additional_headers_interceptor.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart'
    show
        ApiErrorInterceptor,
        ApiKeyInterceptor,
        AuthInterceptor,
        ConnectionIdInterceptor,
        HeadersInterceptor,
        LoggingInterceptor,
        StreamLogHandler,
        StreamLogRecord;
import 'package:test/test.dart';

void main() {
  test('StreamChatClient requests the production API with 30-second timeouts by default', () {
    final client = _client();

    expect(client.httpClient.options.baseUrl, 'https://chat.stream-io-api.com');
    expect(client.httpClient.options.connectTimeout, kDefaultConnectTimeout);
    expect(client.httpClient.options.receiveTimeout, kDefaultReceiveTimeout);
    expect(kDefaultConnectTimeout, const Duration(seconds: 30));
    expect(kDefaultReceiveTimeout, const Duration(seconds: 30));
  });

  test('StreamChatClient requests the given base URL with the given timeouts', () {
    final client = _client(
      baseURL: 'https://example.test',
      connectTimeout: const Duration(seconds: 3),
      receiveTimeout: const Duration(seconds: 4),
    );

    expect(client.httpClient.options.baseUrl, 'https://example.test');
    expect(client.httpClient.options.connectTimeout, const Duration(seconds: 3));
    expect(client.httpClient.options.receiveTimeout, const Duration(seconds: 4));
  });

  // Order is behaviour, not style: `ApiErrorInterceptor` only maps what reaches
  // it, so anything that rejects ahead of it escapes as a raw `DioException`,
  // and anything logging ahead of it logs the transport error rather than the
  // mapped one.
  test('StreamChatClient installs its interceptors in the order the pipeline depends on', () {
    final client = _client();

    expect(
      client.httpClient.interceptors.map((it) => it.runtimeType),
      containsAllInOrder([
        ApiKeyInterceptor,
        AdditionalHeadersInterceptor,
        HeadersInterceptor,
        AuthInterceptor,
        ConnectionIdInterceptor,
        ApiErrorInterceptor,
        LoggingInterceptor,
      ]),
    );
  });

  test('StreamChatClient replaces its logging interceptor with the given interceptors', () {
    final interceptor = InterceptorsWrapper();
    final client = _client(chatApiInterceptors: [interceptor]);

    expect(client.httpClient.interceptors.whereType<LoggingInterceptor>(), isEmpty);
    expect(client.httpClient.interceptors.last, same(interceptor));
  });

  test('StreamChatClient logs its requests under the SCh:Http tag', () async {
    final records = <StreamLogRecord>[];
    addTearDown(StreamLogger.reset);
    final client = _client(
      logConfig: StreamLogConfig(priority: StreamLogPriority.verbose, handler: _CapturingHandler(records.add)),
    );

    // With no user connected the request is refused before it is sent, and
    // the refusal is logged too.
    await expectLater(client.httpClient.get<Object?>('/path'), throwsA(isA<DioException>()));

    expect(records.where((it) => it.tag == 'SCh:Http'), isNotEmpty);
  });

  test('StreamChatClient returns an error answer as a StreamApiException', () async {
    registerFallbackValue(RequestOptions());
    final adapter = _MockHttpClientAdapter();
    when(() => adapter.fetch(any(), any(), any())).thenAnswer(
      (_) async => ResponseBody.fromString(
        '{"code":17,"message":"not allowed","StatusCode":403,"duration":"0.01ms"}',
        403,
        headers: {
          Headers.contentTypeHeader: [Headers.jsonContentType],
        },
      ),
    );
    final client = _client(httpClientAdapter: adapter);
    await client.connectUser(User(id: 'test'), _token, connectWebSocket: false);

    final res = await client.stopWatchingChannel('general', 'messaging');

    expect(
      res.exceptionOrNull(),
      isA<StreamApiException>()
          .having((it) => it.statusCode, 'statusCode', 403)
          .having((it) => it.code, 'code', StreamErrorCode.notAllowed),
    );
  });

  test('StreamChatClient sends its requests through the given HttpClientAdapter', () {
    final adapter = _MockHttpClientAdapter();
    final client = _client(httpClientAdapter: adapter);

    expect(client.httpClient.httpClientAdapter, same(adapter));
  });
}

// A token for `test`, unpadded so it parses as a compact JWT.
const _token = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJ1c2VyX2lkIjoidGVzdCJ9.devtoken';

StreamChatClient _client({
  StreamLogConfig logConfig = const StreamLogConfig(),
  String? baseURL,
  Duration connectTimeout = kDefaultConnectTimeout,
  Duration receiveTimeout = kDefaultReceiveTimeout,
  Iterable<Interceptor>? chatApiInterceptors,
  HttpClientAdapter? httpClientAdapter,
}) {
  final client = StreamChatClient(
    'test-api-key',
    logConfig: logConfig,
    baseURL: baseURL,
    connectTimeout: connectTimeout,
    receiveTimeout: receiveTimeout,
    chatApiInterceptors: chatApiInterceptors,
    httpClientAdapter: httpClientAdapter,
  );
  addTearDown(client.dispose);
  return client;
}

class _CapturingHandler extends StreamLogHandler {
  const _CapturingHandler(this._onRecord);

  final void Function(StreamLogRecord) _onRecord;

  @override
  void handle(StreamLogRecord record) => _onRecord(record);
}

class _MockHttpClientAdapter extends Mock implements HttpClientAdapter {}
