// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'fake_chat.dart';

void main() {
  test('a link in the text shows its preview once typing settles', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = _preview('Stream');
      final composer = _composer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.title, 'Stream');
    });
  });

  test('a domain written without a scheme is fetched and previewed as written', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);

      composer.textEditingController.text = 'Some link: youtube.com';
      async.elapse(const Duration(seconds: 1));
      composer.textEditingController.text = 'Some link: youtube.com!';
      async.elapse(const Duration(seconds: 1));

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
      final composer = _composer(channel, config: config);

      composer.textEditingController.text = 'see youtube.com and flutter.dev';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, ['flutter.dev']);
    });
  });

  test('a link with an uppercase scheme is fetched with a lowercase one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);

      composer.textEditingController.text = 'look at HTTPS://getstream.io now';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, ['https://getstream.io']);
    });
  });

  test('a link in a value that is set shows its preview after the debounce', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);

      composer.value = const MessageComposerValue(text: 'see https://getstream.io');
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('sendMessage sends the link preview with the message', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.message.attachments.single.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('sendMessage of a message with a preview asks the server not to add another', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('sendMessage of a message whose link has no preview yet lets the server add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isFalse);
    });
  });

  test('removing the link removes the preview', () {
    fakeAsync((async) {
      final composer = _composer(FakeChannel());
      composer.textEditingController.text = 'see https://getstream.io';
      async.flushMicrotasks();

      composer.textEditingController.text = 'see';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a dismissed preview does not come back for the same link', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.dismissLinkPreview();
      composer.textEditingController.text = 'see https://getstream.io again';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a dismissed preview stays dismissed when a canceled send puts the text back', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(
        channel,
        config: StreamMessageComposerConfig(interceptors: [HookInterceptor(send: (_) => null)]),
      );
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();

      composer.sendMessage();
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.text, 'see https://getstream.io');
      expect(composer.value.linkPreview, isNull);
      expect(channel.client.enrichedUrls, hasLength(1));
    });
  });

  test('a link dismissed in a sent message is previewed again in the next one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();
      composer.sendMessage();
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, isNotNull);
    });
  });

  test('setLinkPreview shows the preview given', () {
    final composer = _composer(FakeChannel());
    composer.textEditingController.text = 'see https://getstream.io';

    composer.setLinkPreview(Attachment.fromOGAttachment(_preview('Mine')));

    expect(composer.value.linkPreview?.title, 'Mine');
  });

  test('setLinkPreview shows no preview once the message has as many attachments as allowed', () async {
    const config = StreamMessageComposerConfig(
      attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1),
    );
    final composer = _composer(FakeChannel(), config: config);
    await composer.addAttachments([Attachment(type: AttachmentType.image)]);

    composer.setLinkPreview(Attachment.fromOGAttachment(_preview('Mine')));

    expect(composer.value.linkPreview, isNull);
  });

  test('setLinkPreview returns whether the preview is shown', () async {
    const config = StreamMessageComposerConfig(
      attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 1),
    );
    final composer = _composer(FakeChannel(), config: config);
    composer.textEditingController.text = 'see https://getstream.io';
    final preview = Attachment.fromOGAttachment(_preview('Mine'));

    final image = Attachment(type: AttachmentType.image);
    await composer.addAttachments([image]);
    final shownWhenFull = composer.setLinkPreview(preview);
    composer.removeAttachments([image.id]);
    final shownWithRoom = composer.setLinkPreview(preview);

    expect((shownWhenFull, shownWithRoom), (false, true));
  });

  test('a preview set by hand is not replaced by a fetch already in flight', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client.previews['https://getstream.io'] = _preview('Stream');
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';

      composer.setLinkPreview(Attachment.fromOGAttachment(_preview('Mine')));
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.title, 'Mine');
    });
  });

  test('a preview set by hand is sent with the message', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);
    composer.textEditingController.text = 'see https://getstream.io';
    composer.setLinkPreview(Attachment.fromOGAttachment(_preview('Mine')));

    await composer.sendMessage();

    expect(channel.sent.single.message.attachments.single.title, 'Mine');
  });

  test('sendMessage of a message whose preview was dismissed asks the server not to add one', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();

      composer.sendMessage();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('a link is not previewed when the channel does not allow links', () async {
    final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
    final composer = _composer(channel);

    composer.textEditingController.text = 'see https://getstream.io';
    await pumpEventQueue();

    expect(channel.client.enrichedUrls, isEmpty);
  });

  test('a link is not previewed when the channel does not enrich links', () async {
    final channel = FakeChannel(urlEnrichment: false);
    final composer = _composer(channel);

    composer.textEditingController.text = 'see https://getstream.io';
    await pumpEventQueue();

    expect(channel.client.enrichedUrls, isEmpty);
  });

  test('links are not previewed when link previews are off', () async {
    final channel = FakeChannel();
    final composer = _composer(channel, config: const StreamMessageComposerConfig(linkPreviews: null));

    composer.textEditingController.text = 'see https://getstream.io';
    await pumpEventQueue();

    expect(channel.client.enrichedUrls, isEmpty);
  });

  test('a link the filter refuses is not previewed', () async {
    final channel = FakeChannel();
    final config = StreamMessageComposerConfig(
      linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
    );
    final composer = _composer(channel, config: config);

    composer.textEditingController.text = 'see https://getstream.io';
    await pumpEventQueue();

    expect(composer.value.linkPreview, isNull);
  });

  test('the first link the filter accepts is previewed', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
      );
      final composer = _composer(channel, config: config);

      composer.textEditingController.text = 'see https://getstream.io and https://flutter.dev';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, ['https://flutter.dev']);
    });
  });

  test('only the link left once typing settles for the debounce is looked up', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      const config = StreamMessageComposerConfig(
        linkPreviews: LinkPreviewConfig(debounce: Duration(seconds: 2)),
      );
      final composer = _composer(channel, config: config);
      composer.textEditingController.text = 'see https://getstream.io';
      async.flushMicrotasks();

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 1));
      expect(channel.client.enrichedUrls, isEmpty);

      async.elapse(const Duration(seconds: 1));
      expect(channel.client.enrichedUrls, ['https://flutter.dev']);
    });
  });

  test('a link typed again while its preview loads is fetched once', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichGate = Completer<void>();
      final composer = _composer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.textEditingController.text = 'see https://getstream.io now';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, hasLength(1));
    });
  });

  test('a value set with the preview of its link is not fetched again', () async {
    final channel = FakeChannel();
    final composer = _composer(channel);
    final preview = Attachment(ogScrapeUrl: 'https://getstream.io', title: 'Mine');

    composer.value = MessageComposerValue(text: 'see https://getstream.io', linkPreview: preview);
    await pumpEventQueue();

    expect((composer.value.linkPreview?.title, channel.client.enrichedUrls.length), ('Mine', 0));
  });

  test('a preview that arrives after the text moved to another shown link is dropped', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client
        ..enrichGate = Completer<void>()
        ..enrichGateUrl = 'https://flutter.dev';
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      channel.client.enrichGate!.complete();
      async.flushMicrotasks();

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a link the server has no preview for is not fetched again while typing goes on', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichError = _previewError;
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io now';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, hasLength(1));
    });
  });

  test('a failed link preview fetch shows no preview', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichError = _previewError;
      final composer = _composer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, isNull);
      expect(channel.client.enrichedUrls, ['https://getstream.io']);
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
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      var notified = 0;
      composer.addListener(() => notified += 1);

      async.elapse(const Duration(seconds: 3));

      expect((composer.value.linkPreview?.title, notified), ('Stream', 0));
    });
  });

  test('a failed load of another link keeps the preview shown', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
      final composer = _composer(channel);
      final shown = Attachment(ogScrapeUrl: 'https://flutter.dev', title: 'Flutter');

      composer.value = MessageComposerValue(
        text: 'see https://getstream.io and https://flutter.dev',
        linkPreview: shown,
      );
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, shown);
      expect(channel.client.enrichedUrls, ['https://getstream.io']);
    });
  });

  test('a link whose load failed on the network loads again', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io now';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, hasLength(2));
    });
  });

  test('a rate-limited load is tried again', () {
    fakeAsync((async) {
      final channel = FakeChannel()
        ..client.enrichError = const StreamApiException(statusCode: 429, message: 'too many requests');
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io now';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, hasLength(2));
    });
  });

  test('a failed load is not reported as an error', () {
    final records = <StreamLogRecord>[];
    StreamLogger.handler = StreamLogHandler.from(records.add);
    StreamLogger.priority = StreamLogPriority.verbose;
    addTearDown(StreamLogger.reset);

    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichError = const StreamNetworkException(message: 'offline');
      final composer = _composer(channel);

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      expect(channel.client.enrichedUrls, hasLength(1));
      expect(records.where((it) => it.priority == StreamLogPriority.error), isEmpty);
    });
  });

  test('a link in the value the composer starts with shows its preview after the debounce', () {
    fakeAsync((async) {
      final composer = StreamMessageComposerController(
        channel: FakeChannel(),
        value: const MessageComposerValue(text: 'see https://getstream.io'),
      );
      addTearDown(composer.dispose);

      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  test('a link written after a dismissed one in the same message gets no preview, nor one from the server', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      channel.client
        ..enrichGate = Completer<void>()
        ..enrichGateUrl = 'https://flutter.dev';
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();

      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 1));
      expect(composer.value.linkPreview, isNull);
      composer.sendMessage().ignore();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('sendMessage right after a dismissed link is replaced asks the server not to add a preview', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();

      composer.textEditingController.text = 'see https://flutter.dev';
      composer.sendMessage().ignore();
      async.flushMicrotasks();

      expect(channel.sent.single.skipEnrichUrl, isTrue);
    });
  });

  test('a link written again shows its preview without fetching it again', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.textEditingController.text = 'see https://flutter.dev';
      async.elapse(const Duration(seconds: 1));

      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
      expect(channel.client.enrichedUrls, ['https://getstream.io', 'https://flutter.dev']);
    });
  });

  test('a failed send that puts the text back keeps the preview dismissed', () {
    fakeAsync((async) {
      final channel = FakeChannel();
      final config = StreamMessageComposerConfig(
        interceptors: [HookInterceptor(send: (_) => throw StateError('hook failed'))],
      );
      final composer = _composer(channel, config: config);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));
      composer.dismissLinkPreview();

      composer.sendMessage();
      async.elapse(const Duration(seconds: 1));

      expect((composer.value.text, composer.value.skipLinkPreview), ('see https://getstream.io', true));
      expect(composer.value.linkPreview, isNull);
      expect(channel.client.enrichedUrls, hasLength(1));
    });
  });

  test('a preview that arrives after it was dismissed is not shown', () {
    fakeAsync((async) {
      final channel = FakeChannel()..client.enrichGate = Completer<void>();
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      composer.dismissLinkPreview();
      channel.client.enrichGate!.complete();
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview, isNull);
    });
  });

  test('a link is previewed once the channel allows links again', () {
    fakeAsync((async) {
      final channel = FakeChannel(capabilities: const [ChannelCapability.sendMessage]);
      final composer = _composer(channel);
      composer.textEditingController.text = 'see https://getstream.io';
      async.elapse(const Duration(seconds: 1));

      channel.capabilities = allCapabilities;
      async.elapse(const Duration(seconds: 1));

      expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
    });
  });

  group('the link preview flows', () {
    test('1: a link typed shows its preview, and typed again after it was removed comes from the cache', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));
        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');

        composer.textEditingController.text = 'see';
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
        expect(channel.client.enrichedUrls, hasLength(1));
      });
    });

    test('2: removing the link removes the preview at once, and a send right after has none', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));

        composer.textEditingController.text = 'see';
        expect(composer.value.linkPreview, isNull);
        composer.sendMessage();
        async.flushMicrotasks();

        final sent = channel.sent.single;
        expect(sent.message.attachments, isEmpty);
        expect(sent.skipEnrichUrl, isFalse);
      });
    });

    test('3: dismissing the preview removes it', () {
      fakeAsync((async) {
        final composer = _composer(FakeChannel());
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));

        composer.dismissLinkPreview();

        expect((composer.value.linkPreview, composer.value.skipLinkPreview), (null, true));
      });
    });

    test('5: after a dismissal, clearing the text lets another link be previewed', () {
      fakeAsync((async) {
        final composer = _composer(FakeChannel());
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));
        composer.dismissLinkPreview();

        composer.textEditingController.text = '';
        composer.textEditingController.text = 'see https://flutter.dev';
        async.elapse(const Duration(seconds: 1));

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://flutter.dev');
      });
    });

    test('6: the server adds a preview only when none is sent and none was dismissed', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel);
        void send() {
          composer.sendMessage();
          async.flushMicrotasks();
        }

        composer.textEditingController.text = 'see https://getstream.io';
        send();
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));
        send();
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));
        composer.textEditingController.text = 'see';
        send();
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));
        composer.dismissLinkPreview();
        send();

        expect([for (final it in channel.sent) it.skipEnrichUrl], [false, true, false, true]);
      });
    });
  });

  group('a command', () {
    final giphy = Command(name: 'giphy', set: CommandSet.fun);

    test('previews no link, and sends none', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel)..setCommand(giphy);

        composer.textEditingController.text = 'cats youtube.com';
        async.elapse(const Duration(seconds: 1));
        expect(channel.client.enrichedUrls, isEmpty);
        expect(composer.value.linkPreview, isNull);
        composer.sendMessage();
        async.flushMicrotasks();

        expect(channel.sent.single.message.attachments.where((it) => it.ogScrapeUrl != null), isEmpty);
      });
    });

    test('cleared puts back the preview of the link written before it, without fetching it again', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel);
        composer.textEditingController.text = 'see https://getstream.io';
        async.elapse(const Duration(seconds: 1));

        composer
          ..setCommand(giphy)
          ..clearCommand();
        async.elapse(const Duration(seconds: 1));

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
        expect(channel.client.enrichedUrls, hasLength(1));
      });
    });
  });

  group('an edit', () {
    Message withPreview(String text, String link) {
      return sentMessage(text: text).copyWith(
        attachments: [Attachment(ogScrapeUrl: link, title: link)],
      );
    }

    test('previews the link it changes to', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel)..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

        composer.textEditingController.text = 'see https://flutter.dev';
        async.elapse(const Duration(seconds: 1));
        composer.sendMessage();
        async.flushMicrotasks();

        final previews = channel.updated.single.message.attachments.map((it) => it.ogScrapeUrl);
        expect(previews, ['https://flutter.dev']);
      });
    });

    test('that removes the link removes the preview, and lets the server add none', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final composer = _composer(channel)..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

        composer.textEditingController.text = 'see you';
        composer.sendMessage();
        async.flushMicrotasks();

        final updated = channel.updated.single;
        expect(updated.message.attachments, isEmpty);
        expect(updated.skipEnrichUrl, isFalse);
      });
    });

    test('with link previews off keeps its preview, and sends it', () {
      fakeAsync((async) {
        final channel = FakeChannel(urlEnrichment: false);
        final composer = _composer(channel)..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

        composer.textEditingController.text = 'see https://getstream.io again';
        async.elapse(const Duration(seconds: 1));
        composer.sendMessage();
        async.flushMicrotasks();

        final updated = channel.updated.single;
        expect(updated.message.attachments.single.ogScrapeUrl, 'https://getstream.io');
        expect(updated.skipEnrichUrl, isTrue);
      });
    });

    test('keeps its preview when the filter refuses its link', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        final config = StreamMessageComposerConfig(
          linkPreviews: LinkPreviewConfig(filter: (details) => details.url.host != 'getstream.io'),
        );
        final composer = _composer(channel, config: config)
          ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

        composer.textEditingController.text = 'see https://getstream.io again';
        async.elapse(const Duration(seconds: 1));

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
        expect(channel.client.enrichedUrls, isEmpty);
      });
    });

    test('with link previews turned off removes the preview when its link is deleted', () {
      fakeAsync((async) {
        final channel = FakeChannel();
        const config = StreamMessageComposerConfig(linkPreviews: null);
        final composer = _composer(channel, config: config)
          ..edit(withPreview('see https://getstream.io', 'https://getstream.io'));

        composer.textEditingController.text = 'see you';
        composer.sendMessage();
        async.flushMicrotasks();

        final updated = channel.updated.single;
        expect(updated.message.attachments, isEmpty);
        expect(updated.skipEnrichUrl, isFalse);
      });
    });

    test('previews a link added to a message that had none', () {
      fakeAsync((async) {
        final composer = _composer(FakeChannel())..edit(sentMessage(text: 'hello'));

        composer.textEditingController.text = 'hello https://getstream.io';
        async.elapse(const Duration(seconds: 1));

        expect(composer.value.linkPreview?.ogScrapeUrl, 'https://getstream.io');
      });
    });
  });
}

OGAttachmentResponse _preview(String title) {
  return OGAttachmentResponse(duration: '1ms', ogScrapeUrl: 'https://getstream.io', title: title);
}

StreamMessageComposerController _composer(
  FakeChannel channel, {
  StreamMessageComposerConfig config = const StreamMessageComposerConfig(),
}) {
  final composer = StreamMessageComposerController(channel: channel, config: config);
  addTearDown(composer.dispose);
  return composer;
}

// The error a preview fetch fails with, as when the server refuses one.
const _previewError = StreamApiException(statusCode: 400, message: 'no preview');
