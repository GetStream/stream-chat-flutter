// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'link_preview_helpers.dart';

void main() {
  test('sendMessage sends the link preview with the message', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.message.attachments.single.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('sendMessage of a message with a preview asks the server not to add another', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('sendMessage of a message whose link has no preview yet lets the server add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isFalse);
    });
  });

  test('a removed link sends no preview and lets the server add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.textEditingController.text = 'see';
      composer.sendMessage();
      async.flushMicrotasks();

      final sent = channel.sent.single;
      expect(sent.message.attachments, isEmpty);
      expect(sent.skipEnrichUrl, isFalse);
    });
  });

  test("a command's message sends no preview", () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel)..setCommand(Command(name: 'giphy', set: CommandSet.fun));
      composer.textEditingController.text = 'cats youtube.com';
      async.elapse(pastDebounce);

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.message.attachments.where((it) => it.ogScrapeUrl != null), isEmpty);
    });
  });

  test('setLinkPreview shows the preview given', () {
    final composer = linkPreviewComposer(FakeChannel());
    composer.textEditingController.text = 'see https://getstream.io';

    composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));

    expect(composer.value.linkPreview?.title, 'Mine');
  });

  test('setLinkPreview shows no preview once the message has as many attachments as allowed', () async {
    const config = StreamMessageComposerConfig(
      attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1),
    );
    final composer = linkPreviewComposer(FakeChannel(), config: config);
    composer.textEditingController.text = 'see https://getstream.io';
    await composer.addAttachments([Attachment(type: AttachmentType.image)]);

    composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));

    expect(composer.value.linkPreview, isNull);
  });

  test('setLinkPreview returns false once the message has as many attachments as allowed', () async {
    const config = StreamMessageComposerConfig(
      attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1),
    );
    final composer = linkPreviewComposer(FakeChannel(), config: config);
    composer.textEditingController.text = 'see https://getstream.io';
    await composer.addAttachments([Attachment(type: AttachmentType.image)]);

    final shown = composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));

    expect(shown, isFalse);
  });

  test('setLinkPreview returns true while the message has room for it', () {
    final composer = linkPreviewComposer(FakeChannel());
    composer.textEditingController.text = 'see https://getstream.io';

    final shown = composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));

    expect(shown, isTrue);
  });

  test('setLinkPreview is not replaced by a fetch once typing settles', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = previewOf('Stream');
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';

      composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.title, 'Mine');
    });
  });

  test('setLinkPreview sends the preview set with the message', () async {
    final channel = FakeChannel();
    final composer = linkPreviewComposer(channel);
    composer.textEditingController.text = 'see https://getstream.io';
    composer.setLinkPreview(Attachment.fromOGAttachment(previewOf('Mine')));

    await composer.sendMessage();

    expect(channel.sent.single.message.attachments.single.title, 'Mine');
  });
}
