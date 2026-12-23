import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_chat_persistence/src/codec/poll_option_codec.dart';

import 'stored_format.dart';

void main() {
  const option = PollOption(id: 'pizza', text: 'Pizza', textI18n: {'it': 'Pizza'}, custom: {'color': 'red'});

  test(
    'PollOptionData.toData writes the id, the text, its translations and the custom data under their stored keys',
    () {
      expectStored(option.toData(), {
        'id': 'pizza',
        'text': 'Pizza',
        'text_i18n': {'it': 'Pizza'},
        'custom': {'color': 'red'},
      });
    },
  );

  test('PollOptionData.toData leaves out an id and translations that are null', () {
    expect(const PollOption(text: 'Pizza').toData().keys, unorderedEquals(['text', 'custom']));
  });

  test('pollOptionFromData reads back the option written by toData', () {
    expect(pollOptionFromData(option.toData()), option);
  });

  test('pollOptionFromData reads back an option without an id or translations', () {
    const option = PollOption(text: 'Pizza');

    expect(pollOptionFromData(option.toData()), option);
  });
}
