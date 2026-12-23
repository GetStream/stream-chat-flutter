import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../fakes.dart';

void main() {
  test('StreamChatClient reports a new message sharing a location as a LocationSharedEvent', () async {
    final client = _client();
    final shared = client.on<LocationSharedEvent>().first;
    final message = Message(
      id: 'message-id',
      sharedLocation: Location(latitude: 40.7128, longitude: -74.0060),
    );

    client.handleEvent(MessageNewEvent(cid: _cid, message: message, watcherCount: 1));

    expect((await shared).message, message);
  });
}

const _cid = 'messaging:general';

// A client with no user connected, applying the events handed to it.
StreamChatClient _client() {
  final client = StreamChatClient('test-api-key', defaultApi: FakeDefaultApi(), chatApi: FakeChatApi());
  addTearDown(client.dispose);
  return client;
}
