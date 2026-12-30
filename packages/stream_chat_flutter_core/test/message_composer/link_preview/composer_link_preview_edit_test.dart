// ignore_for_file: cascade_invocations

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'link_preview_helpers.dart';

void main() {
  Message withPreview(String text, String link) {
    return sentMessage(text: text).copyWith(
      attachments: [Attachment(ogScrapeUrl: link, title: link)],
    );
  }

  test('an edit previews the link it changes to', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel)
        ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(pastDebounce);
      composer.updateMessage();
      async.flushMicrotasks();

      final previews = channel.updated.single.message.attachments.map((it) => it.ogScrapeUrl);
      expect(previews, ['https://flutter.dev']);
    });
  });

  test('an edit that removes the link removes the preview, and lets the server add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel)
        ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

      composer.textEditingController.text = 'see you';
      composer.updateMessage();
      async.flushMicrotasks();

      final updated = channel.updated.single;
      expect(updated.message.attachments, isEmpty);
      expect(updated.skipEnrichUrl, isFalse);
    });
  });

  test('an edit in a channel that does not enrich links keeps its preview, and sends it', () {
    fakeAsync((async) {
      final channel = FakeChannel(urlEnrichment: false);
      final composer = linkPreviewComposer(channel)
        ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

      composer.textEditingController.text = 'see https://getstream.io again';
      async.elapse(pastDebounce);
      composer.updateMessage();
      async.flushMicrotasks();

      final updated = channel.updated.single;
      expect(updated.message.attachments.single.ogScrapeUrl, 'https://getstream.io');
      expect(updated.skipEnrichUrl, isTrue);
    });
  });

  test('an edit keeps its preview when the filter refuses its link', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
      );
      final composer = linkPreviewComposer(channel, config: config)
        ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

      composer.textEditingController.text = 'see https://getstream.io again';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('an edit with previews turned off removes the preview when its link is deleted', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      const config = StreamMessageComposerConfig(linkPreviews: LinkPreviewConfig(enabled: false));
      final composer = linkPreviewComposer(channel, config: config)
        ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

      composer.textEditingController.text = 'see you';
      composer.updateMessage();
      async.flushMicrotasks();

      final updated = channel.updated.single;
      expect(updated.message.attachments, isEmpty);
      expect(updated.skipEnrichUrl, isFalse);
    });
  });

  test('an edit previews a link added to a message that had none', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel())..edit(sentMessage(text: 'hello'));

      composer.textEditingController.text = 'hello https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });
}
