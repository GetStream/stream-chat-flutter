import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/open_api/api.dart' as api;
import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../mocks.dart';
import 'message_fixtures.dart';

void main() {
  test('StreamChatClient.transcribeMessage sends the message id and returns the response', () async {
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.transcribeMessage(id: 'message-id'),
    ).thenAnswer(
      (_) async => Result.success(
        api.TranscribeMessageResponse(
          duration: '0.01ms',
          message: generatedLeafMessage('message-id'),
        ),
      ),
    );
    final client = _client(defaultApi);

    final res = await client.transcribeMessage('message-id');

    expect(
      res.getOrNull(),
      TranscribeMessageResponse(
        duration: '0.01ms',
        message: expectedLeafMessage('message-id'),
      ),
    );
    verify(() => defaultApi.transcribeMessage(id: 'message-id')).called(1);
    verifyNoMoreInteractions(defaultApi);
  });

  test('StreamChatClient.transcribeMessage returns the failure without throwing', () async {
    const error = StreamClientException(message: 'boom');
    final defaultApi = MockDefaultApi();
    when(
      () => defaultApi.transcribeMessage(id: any(named: 'id')),
    ).thenAnswer((_) async => const Result.failure(error));
    final client = _client(defaultApi);

    final res = await client.transcribeMessage('message-id');

    expect(res.exceptionOrNull(), error);
  });

  test('StreamChatClient.transcribeMessage reads a transcript with no status as final', () async {
    final defaultApi = MockDefaultApi();
    when(() => defaultApi.transcribeMessage(id: 'message-id')).thenAnswer(
      (_) async => Result.success(
        api.TranscribeMessageResponse(
          duration: '0.01ms',
          message: generatedLeafMessage(
            'message-id',
            attachments: const [
              api.Attachment(
                custom: {},
                voiceTranscript: api.AttachmentTranscriptResponse(
                  text: 'Hello',
                ),
              ),
              api.Attachment(
                custom: {},
                voiceTranscript: api.AttachmentTranscriptResponse(
                  error: 'boom',
                ),
              ),
            ],
          ),
        ),
      ),
    );
    final client = _client(defaultApi);

    final res = await client.transcribeMessage('message-id');

    final attachments = res.getOrThrow().message.attachments;
    expect(
      attachments.map((it) => it.voiceTranscript?.status),
      [TranscriptStatus.completed, TranscriptStatus.failed],
    );
  });
}

StreamChatClient _client(api.DefaultApi defaultApi) {
  final client = StreamChatClient('test-api-key', defaultApi: defaultApi);
  addTearDown(client.dispose);
  return client;
}
