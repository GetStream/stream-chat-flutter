import 'dart:async';

import 'package:mocktail/mocktail.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show runSafely;
import 'package:test/test.dart';

import '../../fakes.dart';
import '../../mocks.dart';
import '../../utils.dart';

void main() {
  setUpAll(() {
    registerFallbackValue(FakeAttachmentFile());
    registerFallbackValue(FakeMessage());
  });

  test('canceling an attachment upload sends the message without the attachment', () async {
    final channel = _channel(imageUpload: _uploadUntilCanceled);
    final sending = channel.sendMessage(_withImage());
    await pumpEventQueue();

    channel.cancelAttachmentUpload('image');
    await sending;

    final sent =
        verify(
              () => channel.client.sendMessage(
                captureAny(),
                any(),
                any(),
                skipPush: any(named: 'skipPush'),
                skipEnrichUrl: any(named: 'skipEnrichUrl'),
              ),
            ).captured.single
            as Message;
    expect(sent.attachments, isEmpty);
  });

  test('retrying a failed attachment upload marks the attachment as uploaded', () async {
    var attempt = 0;
    final channel = _channel(
      imageUpload: (_) async {
        attempt += 1;
        if (attempt == 1) throw apiException(code: StreamErrorCode.internalError, statusCode: 500);
        return const UploadedFile(fileUrl: 'https://example.com/image.png');
      },
    );
    await _ignoringFailure(channel.sendMessage(_withImage()));

    await channel.retryAttachmentUpload('message', 'image');

    final attachment = channel.state!.messages.single.attachments.single;
    expect(attachment.uploadState, const UploadState.success());
    expect(attachment.imageUrl, 'https://example.com/image.png');
  });

  test('sending a message whose attachment has no file returns a failure', () async {
    final channel = _channel(imageUpload: (_) async => const UploadedFile());
    final message = Message(
      id: 'message',
      text: 'Hello',
      attachments: [Attachment(id: 'custom', type: 'custom')],
    );

    final result = await channel.sendMessage(message);

    expect(result, isA<Failure>());
  });

  test('retryAttachmentUpload does not send the message while its other attachments upload', () async {
    final channel = _channel(
      imageUpload: (invocation) {
        final file = invocation.positionalArguments.first as AttachmentFile;
        if (file.path == 'first.png') return Future.value(const UploadedFile(fileUrl: 'https://example.com/1.png'));
        return Completer<UploadedFile>().future;
      },
    );
    channel.sendMessage(_withImages(['first', 'second'])).ignore();
    await pumpEventQueue();

    await channel.retryAttachmentUpload('message', 'first');
    await pumpEventQueue();

    verifyNever(
      () => channel.client.sendMessage(
        any(),
        any(),
        any(),
        skipPush: any(named: 'skipPush'),
        skipEnrichUrl: any(named: 'skipEnrichUrl'),
      ),
    );
  });

  test('deleting a message cancels the upload of its attachment', () async {
    final cancelTokens = <CancelToken>[];
    final channel = _channel(
      imageUpload: (invocation) {
        cancelTokens.add(invocation.namedArguments[#cancelToken] as CancelToken);
        return _uploadUntilCanceled(invocation);
      },
    );
    final sending = _ignoringFailure(channel.sendMessage(_withImage()));
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single);
    await sending;

    expect(cancelTokens.single.isCancelled, isTrue);
  });

  test('deleting a message while its attachment uploads makes its sending return a failure', () async {
    final channel = _channel(imageUpload: _uploadUntilCanceled);
    final sending = expectLater(
      channel.sendMessage(_withImage()),
      completion(
        isA<Failure>().having(
          (it) => it.error,
          'error',
          isA<StreamChatException>().having((it) => it.message, 'message', 'Message deleted'),
        ),
      ),
    );
    await pumpEventQueue();

    await channel.deleteMessage(channel.state!.messages.single);

    await sending;
  });

  test('sending a message again while its attachment uploads makes the first sending return a failure', () async {
    final channel = _channel(imageUpload: _uploadUntilCanceled);
    final first = expectLater(
      channel.sendMessage(_withImage()),
      completion(
        isA<Failure>().having(
          (it) => it.error,
          'error',
          isA<StreamChatException>().having((it) => it.message, 'message', 'Message cancelled'),
        ),
      ),
    );
    await pumpEventQueue();

    channel.sendMessage(_withImage()).ignore();

    await first;
  });

  test('sending a message again while its attachment uploads cancels the first upload', () async {
    final cancelTokens = <CancelToken>[];
    final channel = _channel(
      imageUpload: (invocation) {
        cancelTokens.add(invocation.namedArguments[#cancelToken] as CancelToken);
        return _uploadUntilCanceled(invocation);
      },
    );
    final first = _ignoringFailure(channel.sendMessage(_withImage()));
    await pumpEventQueue();

    channel.sendMessage(_withImage()).ignore();
    await first;

    expect(cancelTokens.first.isCancelled, isTrue);
  });

  test('deleting a message whose attachment finished uploading does not send it', () async {
    final upload = Completer<UploadedFile>();
    final channel = _channel(imageUpload: (_) => upload.future);
    final sending = _ignoringFailure(channel.sendMessage(_withImage()));
    await pumpEventQueue();
    final message = channel.state!.messages.single;

    upload.complete(const UploadedFile(fileUrl: 'https://example.com/image.png'));
    channel.deleteMessage(message).ignore();
    await sending;

    verifyNever(
      () => channel.client.sendMessage(
        any(),
        any(),
        any(),
        skipPush: any(named: 'skipPush'),
        skipEnrichUrl: any(named: 'skipEnrichUrl'),
      ),
    );
  });

  test('sending a message uploads at most three of its attachments at a time', () async {
    var uploads = 0;
    final channel = _channel(
      imageUpload: (_) {
        uploads += 1;
        return Completer<UploadedFile>().future;
      },
    );

    channel.sendMessage(_withImages(['1', '2', '3', '4', '5'])).ignore();
    await pumpEventQueue();

    expect(uploads, 3);
  });

  test('sending a message uploads its next attachment once one finishes', () async {
    final uploaded = <String?>[];
    final first = Completer<UploadedFile>();
    final channel = _channel(
      imageUpload: (invocation) {
        final file = invocation.positionalArguments.first as AttachmentFile;
        uploaded.add(file.path);
        if (file.path == '1.png') return first.future;
        return Completer<UploadedFile>().future;
      },
    );
    channel.sendMessage(_withImages(['1', '2', '3', '4'])).ignore();
    await pumpEventQueue();

    first.complete(const UploadedFile(fileUrl: 'https://example.com/1.png'));
    await pumpEventQueue();

    expect(uploaded.last, '4.png');
  });

  test('canceling an attachment waiting for its turn sends the message without it', () async {
    final channel = _channel(
      imageUpload: (invocation) async {
        final file = invocation.positionalArguments.first as AttachmentFile;
        return UploadedFile(fileUrl: 'https://example.com/${file.path}');
      },
    );
    final sending = channel.sendMessage(_withImages(['1', '2', '3', '4']));

    channel.cancelAttachmentUpload('4');
    await sending;

    final sent =
        verify(
              () => channel.client.sendMessage(
                captureAny(),
                any(),
                any(),
                skipPush: any(named: 'skipPush'),
                skipEnrichUrl: any(named: 'skipEnrichUrl'),
              ),
            ).captured.single
            as Message;
    expect(sent.attachments.map((it) => it.id), ['1', '2', '3']);
  });

  test('deleting a message whose attachment finished uploading makes its sending return a failure', () async {
    final upload = Completer<UploadedFile>();
    final channel = _channel(imageUpload: (_) => upload.future);
    final sending = expectLater(
      channel.sendMessage(_withImage()),
      completion(
        isA<Failure>().having(
          (it) => it.error,
          'error',
          isA<StreamChatException>().having((it) => it.message, 'message', 'Message deleted'),
        ),
      ),
    );
    await pumpEventQueue();
    final message = channel.state!.messages.single;

    upload.complete(const UploadedFile(fileUrl: 'https://example.com/image.png'));
    channel.deleteMessage(message).ignore();

    await sending;
  });

  test('retrying an attachment while the message uploads does not upload it again', () async {
    var uploads = 0;
    final channel = _channel(
      imageUpload: (_) {
        uploads += 1;
        return Completer<UploadedFile>().future;
      },
    );
    channel.sendMessage(_withImage()).ignore();
    await pumpEventQueue();

    await channel.retryAttachmentUpload('message', 'image');

    expect(uploads, 1);
  });
}

// A message with an image still to be uploaded.
Message _withImage() {
  return Message(
    id: 'message',
    text: 'Hello',
    attachments: [
      Attachment(
        id: 'image',
        type: AttachmentType.image,
        file: AttachmentFile(size: 1, path: 'image.png'),
      ),
    ],
  );
}

// A message with an image still to be uploaded for each of [ids], each at
// `<id>.png`.
Message _withImages(List<String> ids) {
  return Message(
    id: 'message',
    text: 'Hello',
    attachments: [
      for (final id in ids)
        Attachment(
          id: id,
          type: AttachmentType.image,
          file: AttachmentFile(size: 1, path: '$id.png'),
        ),
    ],
  );
}

// An upload that answers only once it is canceled, the way a canceled
// request does.
Future<UploadedFile> _uploadUntilCanceled(Invocation invocation) async {
  final cancelToken = invocation.namedArguments[#cancelToken] as CancelToken;
  await cancelToken.whenCancel;
  throw const StreamNetworkException(message: 'Request canceled', isCancelled: true);
}

// Waits for [future], which fails in the setup of a test.
Future<void> _ignoringFailure(Future<Object?> future) {
  return future.then<void>((_) {}, onError: (_) {});
}

// An image upload on [client], with any arguments.
Future<Result<UploadedFile>> _sendImage(StreamChatClient client) {
  return client.sendImage(
    any(),
    any(),
    any(),
    onSendProgress: any(named: 'onSendProgress'),
    cancelToken: any(named: 'cancelToken'),
    extraData: any(named: 'extraData'),
  );
}

// A channel created from a state, whose image uploads are answered by
// [imageUpload] and whose messages are sent as they are.
Channel _channel({required Future<UploadedFile> Function(Invocation) imageUpload}) {
  final client = MockStreamChatClient();
  when(() => _sendImage(client)).thenAnswer((invocation) => runSafely(() => imageUpload(invocation)));
  when(
    () => client.sendMessage(
      any(),
      any(),
      any(),
      skipPush: any(named: 'skipPush'),
      skipEnrichUrl: any(named: 'skipEnrichUrl'),
    ),
  ).thenAnswer(
    (invocation) async => Result.success(
      SendMessageResponse(duration: '0ms', message: invocation.positionalArguments.first as Message),
    ),
  );
  when(() => client.state).thenReturn(FakeClientState());
  when(() => client.channelDeliveryReporter.submitForDelivery(any())).thenAnswer((_) async {});
  when(() => client.retryPolicy).thenReturn(
    RetryPolicy(shouldRetry: (_, __, ___) => false, delayFactor: Duration.zero),
  );
  final channel = Channel.fromState(
    client,
    ChannelState(
      channel: ChannelModel(type: 'messaging', id: 'attachment-upload'),
    ),
  );
  addTearDown(channel.dispose);
  return channel;
}
