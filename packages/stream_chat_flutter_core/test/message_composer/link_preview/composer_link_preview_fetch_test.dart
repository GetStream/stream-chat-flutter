// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import '../fake_chat.dart';
import 'link_preview_helpers.dart';

void main() {
  test('a link in the text shows its preview once typing settles', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = previewOf('Stream');
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.title, 'Stream');
    });
  });

  test('a domain written without a scheme is fetched and previewed as written', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'Some link: youtube.com';
      async.elapse(pastDebounce);
      composer.textEditingController.text = 'Some link: youtube.com!';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, ['youtube.com']);
      expect(composer.value.linkPreview?.ogScrapeUrl, 'youtube.com');
    });
  });

  test('a filter checks a domain written without a scheme by its host', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'youtube.com'),
      );
      final composer = linkPreviewComposer(channel, config: config);

      composer.textEditingController.text = 'see youtube.com and flutter.dev';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, ['flutter.dev']);
    });
  });

  test('a link with an uppercase scheme is fetched with a lowercase one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'look at HTTPS://getstream.io now';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, ['https://getstream.io']);
    });
  });

  test('a link in a value that is set shows its preview after the debounce', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());

      composer.value = const MessageComposerValue(text: 'see https://getstream.io');
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a link in the value the composer starts with shows its preview after the debounce', () {
    fakeAsync((async) {
      final composer = StreamMessageComposerController(
        channel: FakeChannel(),
        value: const MessageComposerValue(text: 'see https://getstream.io'),
      );
      addTearDown(composer.dispose);

      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('removing the link removes the preview', () {
    fakeAsync((async) {
      final composer = linkPreviewComposer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      composer.textEditingController.text = 'see';
      async.flushMicrotasks();

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a link is not previewed when the channel does not allow links', () {
    fakeAsync((async) {
      final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('a link is not previewed in a channel that does not enrich links', () {
    fakeAsync((async) {
      final channel = FakeChannel(urlEnrichment: false);
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('a link is not previewed with previews turned off', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      const config = StreamMessageComposerConfig(linkPreviews: LinkPreviewConfig(enabled: false));
      final composer = linkPreviewComposer(channel, config: config);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('a link the filter refuses is not previewed', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
      );
      final composer = linkPreviewComposer(channel, config: config);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('the first link the filter accepts is previewed', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
      );
      final composer = linkPreviewComposer(channel, config: config);

      composer.textEditingController.text = 'see https://getstream.io and https://flutter.dev';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, ['https://flutter.dev']);
    });
  });

  test('only the link left once typing settles for the debounce is looked up', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      const config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(debounce: Duration(seconds: 2)),
      );
      final composer = linkPreviewComposer(channel, config: config);
      composer.textEditingController.text = 'see https://getstream.io';
      async.flushMicrotasks();

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 2));

      expect(channel.client.enrichedUrls, ['https://flutter.dev']);
    });
  });

  test('a link is not looked up before typing settles for the debounce', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      const config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(debounce: Duration(seconds: 2)),
      );
      final composer = linkPreviewComposer(channel, config: config);

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('a link typed again while its preview loads is fetched once', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichGate = Completer<void>();
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.textEditingController.text = 'see https://getstream.io now';
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, hasLength(1));
    });
  });

  test('a value set with the preview of its link is not fetched again', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      final preview = Attachment(ogScrapeUrl: 'https://getstream.io', title: 'Mine');

      composer.value = MessageComposerValue(text: 'see https://getstream.io', linkPreview: preview);
      async.elapse(pastDebounce);

      expect(channel.client.enrichedUrls, isEmpty);
    });
  });

  test('a link written again shows its preview without fetching it again', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(pastDebounce);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
      expect(channel.client.enrichedUrls, ['https://getstream.io', 'https://flutter.dev']);
    });
  });

  test('a preview that arrives after the text moved to another shown link is dropped', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client
        ..enrichGate = Completer<void>()
        ..enrichGateUrl = 'https://flutter.dev';
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(pastDebounce);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      channel.client.enrichGate!.complete();
      async.flushMicrotasks();

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a preview keeps the link as written when the server answers with another', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = const OGAttachmentResponse(
        duration: '1ms',
        ogScrapeUrl: 'https://getstream.io/',
        title: 'Stream',
      );
      final composer = linkPreviewComposer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a preview kept under the link as written is not shown again', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = const OGAttachmentResponse(
        duration: '1ms',
        ogScrapeUrl: 'https://getstream.io/',
        title: 'Stream',
      );
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);
      var notified = 0;
      composer.addListener(() => notified += 1);

      async.elapse(const Duration(seconds: 3));

      expect(notified, 0);
    });
  });

  test('a link is previewed once the channel allows links again', () {
    fakeAsync((async) {
      final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
      final composer = linkPreviewComposer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(pastDebounce);

      channel.capabilities = allCapabilities;
      async.elapse(pastDebounce);

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  group('a failed fetch', () {
    test('of a link the server has no preview for is not tried again while typing goes on', () {
      fakeAsync((async) {
        final channel = FakeChannel()..client.enrichError = previewError;
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer.textEditingController.text = 'see https://getstream.io now';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(1));
      });
    });

    test('shows no preview', () {
      fakeAsync((async) {
        final channel = FakeChannel()..client.enrichError = previewError;
        final composer = linkPreviewComposer(channel);

        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, ['https://getstream.io']);
        expect(composer.value.linkPreview, isNull);
      });
    });

    test('of another link keeps the preview shown', () {
      fakeAsync((async) {
        final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
        final composer = linkPreviewComposer(channel);
        final shown = Attachment(ogScrapeUrl: 'https://flutter.dev', title: 'Flutter');

        composer.value = MessageComposerValue(
          text: 'see https://getstream.io and https://flutter.dev',
          linkPreview: shown,
        );
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, ['https://getstream.io']);
        expect(composer.value.linkPreview, shown);
      });
    });

    test('on the network is tried again', () {
      fakeAsync((async) {
        final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer.textEditingController.text = 'see https://getstream.io now';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(2));
      });
    });

    test('that was rate-limited is tried again', () {
      fakeAsync((async) {
        final channel = FakeChannel()
          ..client.enrichError = const StreamApiException(statusCode: 429, message: 'too many requests');
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer.textEditingController.text = 'see https://getstream.io now';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(2));
      });
    });

    test('that timed out is tried again', () {
      fakeAsync((async) {
        final channel = FakeChannel()
          ..client.enrichError = const StreamApiException(statusCode: 408, message: 'request timeout');
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer.textEditingController.text = 'see https://getstream.io now';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(2));
      });
    });

    test('answered with 404 is not tried again', () {
      fakeAsync((async) {
        final channel = FakeChannel()
          ..client.enrichError = const StreamApiException(statusCode: 404, message: 'not found');
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer.textEditingController.text = 'see https://getstream.io now';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(1));
      });
    });

    test('is not reported as an error', () {
      final records = <StreamLogRecord>[];
      StreamLogger.handler = StreamLogHandler.from(records.add);
      StreamLogger.priority = StreamLogPriority.verbose;
      addTearDown(StreamLogger.reset);

      fakeAsync((async) {
        final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
        final composer = linkPreviewComposer(channel);

        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, hasLength(1));
        expect(records.where((it) => it.priority == StreamLogPriority.error), isEmpty);
      });
    });
  });

  group('a command', () {
    final giphy = Command(name: 'giphy', set: CommandSet.fun);

    test('previews no link', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = linkPreviewComposer(channel)..setCommand(giphy);

        composer.textEditingController.text = 'cats youtube.com';
        async.elapse(pastDebounce);

        expect(channel.client.enrichedUrls, isEmpty);
      });
    });

    test('cleared puts back the preview of the link written before it, without fetching it again', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = linkPreviewComposer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(pastDebounce);

        composer
          ..setCommand(giphy)
          ..clearCommand();
        async.elapse(pastDebounce);

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
        expect(channel.client.enrichedUrls, hasLength(1));
      });
    });
  });
}
