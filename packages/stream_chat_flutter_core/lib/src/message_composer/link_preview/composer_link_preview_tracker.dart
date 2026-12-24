import 'package:flutter/foundation.dart' show ChangeNotifier;
import 'package:meta/meta.dart';
import 'package:stream_chat/stream_chat.dart';
import 'package:stream_core/stream_core.dart' show Standard, findLinks;

import '../../paged_value_notifier.dart' show DisposeAwareChangeNotifier;
import '../capabilities/composer_capabilities_tracker.dart';
import '../capabilities/message_composer_capabilities.dart';
import '../message_composer_value.dart';
import 'message_composer_link_preview.dart';

/// Previews the first link in the message being written in a composer.
///
/// Once typing settles, [preview] is the preview of the first link that
/// [config] accepts, while [capabilities] allow previews. It is cleared when
/// its link is removed from the text, and no preview is shown for a command
/// or after the preview is dismissed.
@internal
class ComposerLinkPreviewTracker extends ChangeNotifier with DisposeAwareChangeNotifier {
  /// Creates a tracker that previews links in [channel], with [config].
  ComposerLinkPreviewTracker(
    this.channel,
    this.capabilities, {
    this.config,
  }) {
    capabilities.addListener(_armCheck);
  }

  /// The channel the previews are fetched for.
  final Channel channel;

  /// The capabilities that turn previews on or off.
  ///
  /// Previews follow [MessageComposerCapabilities.canPreviewLinks].
  final ComposerCapabilitiesTracker capabilities;

  /// Which links are previewed, and when.
  ///
  /// Previews are turned off when `null`.
  final LinkPreviewConfig? config;

  /// The current link preview, or `null` when there is none.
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

  // The message being written, as of the last [update].
  MessageComposerValue _value = const MessageComposerValue();

  /// Updates the preview for [value], the message now being written.
  void update(MessageComposerValue value) {
    _value = value;
    final preview = value.linkPreview;
    if (preview != null && !_hasLinkOf(value, preview)) _show(null);
    _armCheck();
  }

  // Schedules a check for when typing settles, while the text has a link;
  // without a link a check would find nothing, so none is scheduled.
  void _armCheck() {
    if (findLinks(_value.text).isEmpty) return _debouncedCheck.cancel();
    _debouncedCheck();
  }

  // The link to preview: the first one the filter accepts, unless previews
  // are turned off, or its preview is already shown.
  Uri? _linkToPreview() {
    final config = this.config;
    if (config == null) return null;
    if (!capabilities.value.canPreviewLinks) return null;

    final value = _value;
    // A message with a command can't have attachments.
    if (value.command != null) return null;
    if (value.skipLinkPreview) return null;

    final link = _firstAcceptedLink(value, config);
    if (link == null) return null;

    final shown = value.linkPreview?.ogScrapeUrl?.let(Uri.tryParse);
    if (link == shown) return null;
    return link;
  }

  // The first link in [value]'s text that [config] accepts, as written.
  Uri? _firstAcceptedLink(MessageComposerValue value, LinkPreviewConfig config) {
    for (final found in findLinks(value.text)) {
      final url = Uri.tryParse(found.url);
      if (url == null) continue;

      final details = LinkPreviewFilterDetails(url: url, value: value);
      if (!(config.filter?.call(details) ?? true)) continue;

      final written = Uri.tryParse(found.text);
      if (written == null) continue;
      return written;
    }
    return null;
  }

  static bool _hasLinkOf(MessageComposerValue value, Attachment preview) {
    final shown = preview.ogScrapeUrl?.let(Uri.tryParse);
    if (shown == null) return false;
    return findLinks(value.text).any((it) => Uri.tryParse(it.text) == shown);
  }

  // Each link's preview, or `null` for a link that has none. A fetch that
  // fails for any other reason is forgotten, so the link is fetched again.
  final _previewCache = <Uri, Future<Attachment?>>{};

  Future<void> _checkContainsUrl() async {
    if (disposed) return;
    final link = _linkToPreview();
    if (link == null) return;

    final preview = await _previewCache.putIfAbsent(link, () => _fetchPreview(link));
    // A failed load clears nothing, and the text may have changed while it
    // loaded.
    if (disposed || preview == null || _linkToPreview() != link) return;
    _show(preview);
  }

  Future<Attachment?> _fetchPreview(Uri link) async {
    final result = await channel.client.enrichUrl('$link');
    return result.fold(
      // Stored under the link as written, since a preview is matched by it.
      onSuccess: (data) => Attachment.fromOGAttachment(data).copyWith(ogScrapeUrl: '$link'),
      onFailure: (error, _) {
        // A failure that would recur means no preview, so it stays cached.
        if (error case StreamChatException(isRetriable: false)) return null;
        _previewCache.remove(link);
        return null;
      },
    );
  }

  @override
  void dispose() {
    capabilities.removeListener(_armCheck);
    _debouncedCheck.cancel();
    super.dispose();
  }
}
