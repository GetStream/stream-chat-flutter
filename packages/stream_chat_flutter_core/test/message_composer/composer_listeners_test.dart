// ignore_for_file: cascade_invocations

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('typing notifies the listeners of the value on every keystroke', () {
    final composer = _composer(FakeChannel(), text: 'h');
    final notifications = _countNotifications(composer);

    composer.textEditingController.text = 'he';
    composer.textEditingController.text = 'hel';

    expect(notifications(), 2);
  });

  test('typing updates the value text', () {
    final composer = _composer(FakeChannel());

    composer.textEditingController.text = 'hello';

    expect(composer.value.text, 'hello');
  });

  test('setting the value updates the text field', () {
    final composer = _composer(FakeChannel());

    composer.value = const MessageComposerValue(text: 'from value');

    expect(composer.textEditingController.text, 'from value');
  });

  test('a listener of the value sees the text field and canSend already in step', () {
    final composer = _composer(FakeChannel());
    String? fieldText;
    bool? canSend;
    composer.addListener(() {
      fieldText = composer.textEditingController.text;
      canSend = composer.canSend;
    });

    composer.value = composer.value.copyWith(text: 'hi');

    expect(fieldText, 'hi');
    expect(canSend, isTrue);
  });

  test('content does not notify while typing', () {
    final composer = _composer(FakeChannel());
    var notified = 0;
    composer.content.addListener(() => notified += 1);

    composer.textEditingController.text = 'h';
    composer.textEditingController.text = 'hi';

    expect(notified, 0);
  });

  test('content notifies when something other than the text changes', () async {
    final composer = _composer(FakeChannel(), text: 'hi');
    var notified = 0;
    composer.content.addListener(() => notified += 1);

    await composer.addAttachments([Attachment(type: AttachmentType.image)]);
    composer.quote(sentMessage());

    expect(notified, 2);
  });

  test('content holds the current value, text included', () async {
    final composer = _composer(FakeChannel(), text: 'hi');
    composer.content.addListener(() {});

    await composer.addAttachments([Attachment(type: AttachmentType.image)]);
    composer.textEditingController.text = 'hi there';

    expect(composer.content.value.attachments, hasLength(1));
    expect(composer.content.value.text, 'hi there');
  });

  test('setting the value notifies the listeners once', () {
    final composer = _composer(FakeChannel());
    final notifications = _countNotifications(composer);

    composer.value = const MessageComposerValue(text: 'from value');

    expect(notifications(), 1);
  });

  test('moving the cursor does not notify the listeners', () {
    final composer = _composer(FakeChannel(), text: 'hello');
    final notifications = _countNotifications(composer);

    composer.textEditingController.selection = const TextSelection.collapsed(offset: 1);

    expect(notifications(), 0);
  });

  test('a selected part does not notify while typing', () {
    final composer = _composer(FakeChannel(), text: 'h');
    final attachments = composer.select((value) => value.attachments);
    final notifications = _countNotifications(attachments);

    composer.textEditingController.text = 'he';
    composer.textEditingController.text = 'hel';

    expect(notifications(), 0);
  });

  test('a selected part notifies when it changes', () async {
    final composer = _composer(FakeChannel());
    final attachments = composer.select((value) => value.attachments);
    final notifications = _countNotifications(attachments);

    await composer.addAttachments([Attachment(type: AttachmentType.file)]);

    expect(notifications(), 1);
  });

  test('a selected part holds the selected value', () async {
    final composer = _composer(FakeChannel());
    final attachments = composer.select((value) => value.attachments);
    _countNotifications(attachments);

    await composer.addAttachments([Attachment(type: AttachmentType.file, title: 'report')]);

    expect(attachments.value.single.title, 'report');
  });

  test('a selected part stops following the composer once it has no listeners', () {
    final composer = _composer(FakeChannel());
    var selections = 0;
    final attachments = composer.select((value) {
      selections += 1;
      return value.attachments;
    });
    void listener() {}
    attachments
      ..addListener(listener)
      ..removeListener(listener);
    final before = selections;

    composer.textEditingController.text = 'h';

    expect(selections, before);
  });

  test('a selected part is compared with equals, and its value stays current', () {
    final composer = _composer(FakeChannel(), text: 'hi');
    final text = composer.select(
      (value) => value.text,
      equals: (previous, next) => previous.length == next.length,
    );
    final notifications = _countNotifications(text);

    composer.textEditingController.text = 'ho';

    expect(notifications(), 0);
    expect(text.value, 'ho');

    composer.textEditingController.text = 'hey';

    expect(notifications(), 1);
  });

  test('typing does not notify the listeners of the capabilities', () {
    final composer = _composer(FakeChannel());
    final notifications = _countNotifications(composer.capabilities);

    composer.textEditingController.text = 'h';
    composer.textEditingController.text = 'he';
    composer.textEditingController.text = 'hel';

    expect(notifications(), 0);
  });

  test('channel events do not notify the listeners of the value', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, text: 'h');
    final notifications = _countNotifications(composer);

    channel.emit(Event(type: EventType.memberUpdated));
    await pumpEventQueue();

    expect(notifications(), 0);
  });
}

int Function() _countNotifications(Listenable listenable) {
  var count = 0;
  listenable.addListener(() => count += 1);
  return () => count;
}

StreamMessageComposerController _composer(FakeChannel channel, {String text = ''}) {
  final composer = StreamMessageComposerController(
    channel: channel,
    value: MessageComposerValue(text: text),
  );
  addTearDown(composer.dispose);
  return composer;
}
