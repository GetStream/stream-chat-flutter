import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show Standard, findLinks;

import '../paged_value_notifier.dart' show DisposeAwareChangeNotifier;
import 'message_composer_capabilities.dart';
import 'message_composer_value.dart';
import 'stream_message_composer_config.dart';
import 'stream_message_composer_controller.dart';

part 'message_composer_link_preview.freezed.dart';

/// Signature for deciding whether a link gets a preview.
///
/// See also:
///
///  * [LinkPreviewConfig.filter], which takes one.
typedef LinkPreviewFilter = bool Function(LinkPreviewFilterDetails details);

/// The link a [LinkPreviewFilter] decides on.
@freezed
final class LinkPreviewFilterDetails with _$LinkPreviewFilterDetails {
  /// Creates the details for [url], written in [value].
  const LinkPreviewFilterDetails({required this.url, required this.value});

  /// The link, with `https` added when it was written without a scheme.
  @override
  final Uri url;

  /// The message the link is written in.
  @override
  final MessageComposerValue value;
}

/// How a composer previews the links written in a message.
///
/// The first link the [filter] accepts is previewed once typing has settled
/// for [debounce]. An app with its own source of previews sets
/// [StreamMessageComposerConfig.linkPreviews] to `null` and shows them with
/// [StreamMessageComposerController.setLinkPreview].
///
/// See also:
///
///  * [StreamMessageComposerConfig.linkPreviews], which sets the one used.
@freezed
final class LinkPreviewConfig with _$LinkPreviewConfig {
  /// Creates the settings for link previews.
  const LinkPreviewConfig({
    this.debounce = const Duration(milliseconds: 350),
    this.filter,
  });

  /// How long the text has to stay unchanged before its link is previewed.
  @override
  final Duration debounce;

  /// The check that decides whether a link is previewed.
  ///
  /// A link written without a scheme, such as `getstream.io`, is checked as
  /// `https://getstream.io`. Every link is previewed when `null`.
  @override
  final LinkPreviewFilter? filter;
}

/// Previews the link in the message being written in a composer.
///
/// Once typing settles, [preview] is the first link the [config]'s filter
/// accepts, fetched once, while [capabilities] allow link previews. It is
/// cleared as soon as its link leaves the text, and a failed fetch never
/// clears it. None is shown for a command, or after a dismissal until the
/// text is cleared.
@internal
class ComposerLinkPreviewTracker extends ChangeNotifier with DisposeAwareChangeNotifier {
  /// Creates a tracker that previews links in [channel], as [config] says.
  ComposerLinkPreviewTracker(
    this.channel,
    this.capabilities, {
    this.config,
  }) {
    capabilities.addListener(_armCheck);
  }

  /// The channel the previews are fetched for.
  final Channel channel;

  /// Whether links may be previewed.
  ///
  /// It follows [MessageComposerCapabilities.canPreviewLinks].
  final ComposerCapabilities capabilities;

  /// Which links are previewed, and when.
  ///
  /// None are when `null`.
  final LinkPreviewConfig? config;

  /// The preview to show, or `null` to clear it.
  ///
  /// It is as of the last time listeners were told.
  Attachment? get preview => _preview;
  Attachment? _preview;

  void _show(Attachment? preview) {
    _preview = preview;
    notifyListeners();
  }

  late final _debouncedCheck = debounce(
    () => _checkContainsUrl().ignore(),
    config?.debounce ?? Duration.zero,
  );

  // Each link's preview, or null when the server has none for it; any other
  // failed fetch is forgotten, so the link is fetched again.
  final _previewCache = <Uri, Future<Attachment?>>{};
  MessageComposerValue _value = const MessageComposerValue();

  /// Looks at [value], the message now being written.
  void update(MessageComposerValue value) {
    _value = value;
    // A preview goes as soon as its link leaves the text.
    final preview = value.linkPreview;
    if (preview != null && !_hasLinkOf(value, preview)) _show(null);
    _armCheck();
  }

  // Checks once typing settles, while the text has a link; otherwise a
  // check would find nothing, so none waits.
  void _armCheck() {
    if (findLinks(_value.text).isEmpty) return _debouncedCheck.cancel();
    _debouncedCheck();
  }

  // The first link the filter accepts, as written, unless the message takes
  // no preview or already shows that link's.
  Uri? _linkIn() {
    final config = this.config;
    if (config == null || !capabilities.value.canPreviewLinks) return null;
    final value = _value;
    // A command's message carries no attachments.
    if (value.command != null || value.skipLinkPreview) return null;
    for (final link in findLinks(value.text)) {
      final checked = Uri.tryParse(link.url);
      if (checked == null) continue;
      final details = LinkPreviewFilterDetails(url: checked, value: value);
      if (!(config.filter?.call(details) ?? true)) continue;
      final url = Uri.tryParse(link.text);
      if (url == null) continue;
      // The link whose preview is shown needs none.
      final shown = value.linkPreview?.ogScrapeUrl?.let(Uri.tryParse);
      if (shown == url) return null;
      return url;
    }
    return null;
  }

  static bool _hasLinkOf(MessageComposerValue value, Attachment preview) {
    final shown = preview.ogScrapeUrl?.let(Uri.tryParse);
    if (shown == null) return false;
    return findLinks(value.text).any((it) => Uri.tryParse(it.text) == shown);
  }

  Future<void> _checkContainsUrl() async {
    if (disposed) return;
    final link = _linkIn();
    if (link == null) return;

    final preview = await _previewCache.putIfAbsent(link, () => _enrichUrl(link));
    // A failed load clears nothing, and the text may have moved on while it
    // loaded.
    if (disposed || preview == null || _linkIn() != link) return;
    _show(preview);
  }

  Future<Attachment?> _enrichUrl(Uri link) async {
    final result = await channel.client.enrichUrl('$link');
    switch (result) {
      case Success(:final data):
        // Kept under the link as written, which a preview is matched by.
        final preview = Attachment.fromOGAttachment(data);
        return preview.copyWith(ogScrapeUrl: '$link');
      case Failure(error: StreamApiException(:final statusCode))
          when statusCode >= 400 && statusCode < 500 && statusCode != 429:
        // A 4xx other than a rate limit: the server found no preview for the
        // link, remembered as none.
        return null;
      case Failure():
        // Any other failure, such as a lost connection, a rate limit or a
        // server error: forgotten, so it loads again.
        _previewCache.remove(link);
        return null;
    }
  }

  @override
  void dispose() {
    capabilities.removeListener(_armCheck);
    _debouncedCheck.cancel();
    super.dispose();
  }
}
