// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';

import '../fake_chat.dart';
import 'link_preview_helpers.dart';

void main() {
  test('a dismissed preview does not come back for the same link', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.dismissLinkPreview();
      composer.textEditingController.text = 'see https://getstream.io again';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a dismissed preview does not come back when another link is added after it', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.dismissLinkPreview();
      composer.textEditingController.text = 'see https://getstream.io and https://flutter.dev';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a dismissed preview comes back when its link is removed and written again', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.dismissLinkPreview();
      composer.textEditingController.text = 'see ';
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a preview that arrives after it was dismissed is not shown', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichGate = Completer<void>();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.dismissLinkPreview();
      channel.client.enrichGate!.complete();
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a link that replaces a dismissed one is previewed', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.dismissLinkPreview();

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://flutter.dev');
    });
  });

  test('clearing the text after a dismissal lets another link be previewed', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.dismissLinkPreview();

      composer.textEditingController.text = '';
      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://flutter.dev');
    });
  });

  test('a link dismissed in a sent message is previewed again in the next one', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.dismissLinkPreview();
      composer.sendMessage();
      async.elapse(pastDebounce);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview, isNotNull);
    });
  });

  test('sendMessage of a message whose preview was dismissed asks the server not to add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.dismissLinkPreview();

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('sendMessage right after a dismissed link is replaced lets the server add a preview', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.dismissLinkPreview();

      composer.textEditingController.text = 'see https://flutter.dev';
      composer.sendMessage().ignore();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isFalse);
    });
  });
}
