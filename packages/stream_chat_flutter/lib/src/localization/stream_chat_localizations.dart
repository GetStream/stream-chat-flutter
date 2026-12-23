import 'package:flutter/widgets.dart';

import 'translations.dart' show Translations;

/// Defines the localized resource values used by the StreamChatFlutter widgets.
///
/// Every string has a US English default, so a subclass overrides only the
/// strings it translates. Prefer extending this class over implementing it,
/// which requires adding every string a later release introduces.
///
/// See also:
///
///  * [GlobalStreamChatLocalizations], which provides stream chat localizations
///    for many languages.
abstract class StreamChatLocalizations extends Translations {
  /// Creates a [StreamChatLocalizations].
  const StreamChatLocalizations();

  /// The `StreamChatLocalizations` from the closest [Localizations] instance
  /// that encloses the given context.
  ///
  /// If no [StreamChatLocalizations] are available in the given `context`, this
  /// method returns null.
  ///
  /// This method is just a convenient shorthand for:
  /// `Localizations.of<StreamChatLocalizations>(
  ///     context,
  ///     StreamChatLocalizations
  /// )`.
  ///
  /// References to the localized resources defined by this class are typically
  /// written in terms of this method. For example:
  ///
  /// ```dart
  /// tooltip: StreamChatLocalizations.of(context).streamChatLabel,
  /// ```
  static StreamChatLocalizations? of(BuildContext context) {
    return Localizations.of<StreamChatLocalizations>(
      context,
      StreamChatLocalizations,
    );
  }
}
