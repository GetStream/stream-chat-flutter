/// @docImport '../stream_message_composer_config.dart';
/// @docImport '../stream_message_composer_controller.dart';
library;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../message_composer_value.dart';

part 'message_composer_link_preview.freezed.dart';

/// Signature for deciding whether a link gets a preview.
///
/// See also:
///
///  * [LinkPreviewConfig.filter], which takes one.
typedef LinkPreviewFilter = bool Function(LinkPreviewFilterDetails details);

/// The link a [LinkPreviewFilter] decides on, and the message it is in.
@freezed
final class LinkPreviewFilterDetails with _$LinkPreviewFilterDetails {
  /// Creates the details for [url], found in [value].
  const LinkPreviewFilterDetails({
    required this.url,
    required this.value,
  });

  /// The link, with `https` added when it has no scheme.
  final Uri url;

  /// The message that contains the link.
  final MessageComposerValue value;
}

/// How a composer previews the links written in a message.
///
/// The first link that [filter] accepts is previewed once typing has
/// settled for [debounce]. To use its own source of previews, an app can set
/// [enabled] to false and show the previews with
/// [StreamMessageComposerController.setLinkPreview].
///
/// See also:
///
///  * [StreamMessageComposerConfig.linkPreviews], which sets the one used.
@freezed
final class LinkPreviewConfig with _$LinkPreviewConfig {
  /// Creates the settings for link previews.
  const LinkPreviewConfig({
    this.enabled = true,
    this.debounce = const Duration(milliseconds: 350),
    this.filter,
  });

  /// Whether the composer previews links while the message is being written.
  ///
  /// A sent message can still show a preview of its link. Defaults to true.
  final bool enabled;

  /// How long the text has to stay unchanged before its link is previewed.
  final Duration debounce;

  /// The check that decides which links can be previewed.
  ///
  /// The first link it accepts is previewed. A link without a scheme (such as
  /// `getstream.io`) is checked as `https://getstream.io`. Any link is
  /// accepted when `null`.
  final LinkPreviewFilter? filter;
}
