import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('PollOption compares its custom data for equality', () {
    const option = PollOption(id: 'pizza', text: 'Pizza', custom: {'color': 'red'});

    expect(option, isNot(option.copyWith(custom: const {'color': 'green'})));
  });

  test('PollOption.copyWith clears an id passed as null', () {
    const option = PollOption(id: 'pizza', text: 'Pizza');

    expect(option.copyWith(id: null).id, isNull);
  });

  test('PollOption.copyWith clears the translations passed as null', () {
    const option = PollOption(id: 'pizza', text: 'Pizza', textI18n: {'it': 'Pizza'});

    expect(option.copyWith(textI18n: null).textI18n, isNull);
  });
}
