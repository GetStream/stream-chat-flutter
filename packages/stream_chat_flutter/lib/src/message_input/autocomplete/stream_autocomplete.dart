import 'package:flutter/foundation.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:material_ui/material_ui.dart';

import '../../../stream_chat_flutter.dart';

/// The position of a [StreamAutocomplete]'s suggestions around its field.
enum OptionsAlignment {
  /// The options show below the field.
  below(
    Aligned(
      widthFactor: 1,
      follower: .topCenter,
      target: .bottomCenter,
    ),
  ),

  /// The options show above the field.
  above(
    Aligned(
      widthFactor: 1,
      follower: .bottomCenter,
      target: .topCenter,
    ),
  );

  const OptionsAlignment(this._anchor);

  final Anchor _anchor;
}

/// The suggestions for the field in [child], shown above or below it.
///
/// The suggestions show while there are options, and after a failed search so
/// its error can be shown. [autocompleteBuilder] builds them, or else a
/// [StreamAutocompleteView] does.
///
/// To show the suggestions of a [StreamMessageComposerController] next to a
/// custom field, consider:
///
/// ```dart
/// final field = TextField(
///   controller: controller.textEditingController,
///   focusNode: focusNode,
/// );
///
/// return StreamAutocomplete(
///   suggestions: controller.suggestions,
///   focusNode: focusNode,
///   onSelect: controller.selectSuggestion,
///   onTapOutside: (_) => controller.dismissSuggestions(),
///   child: field,
/// );
/// ```
///
/// See also:
///
///  * [StreamAutocompleteView], which builds the suggestions of every field
///    without an [autocompleteBuilder].
///  * [StreamMessageComposer], which already shows suggestions for its own
///    field.
class StreamAutocomplete extends StatefulWidget {
  /// Creates a widget that shows [suggestions] around [child].
  const StreamAutocomplete({
    super.key,
    required this.suggestions,
    this.focusNode,
    this.onSelect,
    this.onTapOutside,
    this.autocompleteBuilder,
    this.optionsAlignment = .above,
    required this.child,
  });

  /// The suggestions to show, whose value is `null` while there are none.
  ///
  /// Each value is built by the case for its option type, so a value typed as
  /// `StreamAutocompleteValue<Object>` matches no trigger's case. The values of
  /// [StreamMessageComposerController.suggestions] carry their trigger's type.
  final ValueListenable<StreamAutocompleteValue<Object>?> suggestions;

  /// The focus of the field the suggestions complete.
  ///
  /// When given, the suggestions hide while it is unfocused. When `null`, they
  /// show regardless of focus.
  final FocusNode? focusNode;

  /// Called with the option selected in the suggestions.
  ///
  /// When `null`, the options can't be selected.
  final ValueSetter<Object>? onSelect;

  /// Called on a tap outside the field and the suggestions while they show.
  final TapRegionCallback? onTapOutside;

  /// Builds the suggestions for [child].
  ///
  /// When `null`, a [StreamAutocompleteView] builds them. A builder that builds
  /// only some suggestions can return a [DefaultStreamAutocompleteView] for
  /// the rest, or a [StreamAutocompleteView] to keep an app-wide
  /// `autocompleteView`:
  ///
  /// ```dart
  /// autocompleteBuilder: (context, props) => switch (props.suggestions) {
  ///   final StreamAutocompleteValue<Emoji> value when value.hasOptions =>
  ///     StreamAutocompleteOptions(
  ///       options: value.options,
  ///       optionBuilder: (context, emoji) => ListTile(
  ///         title: Text(emoji.char),
  ///         onTap: props.onSelect == null
  ///             ? null
  ///             : () => props.onSelect!(emoji),
  ///       ),
  ///     ),
  ///   _ => DefaultStreamAutocompleteView(props: props),
  /// },
  /// ```
  final StreamComponentBuilder<StreamAutocompleteViewProps>? autocompleteBuilder;

  /// The position of the suggestions around the field.
  ///
  /// Defaults to [OptionsAlignment.above].
  final OptionsAlignment optionsAlignment;

  /// The field the suggestions complete.
  final Widget child;

  @override
  State<StreamAutocomplete> createState() => _StreamAutocompleteState();
}

class _StreamAutocompleteState extends State<StreamAutocomplete> {
  // A tap on the suggestions isn't a tap outside the field.
  final _tapRegionGroupId = Object();

  late Listenable _listenable = _merge();

  Listenable _merge() => .merge([widget.suggestions, ?widget.focusNode]);

  @override
  void didUpdateWidget(StreamAutocomplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.suggestions != widget.suggestions || oldWidget.focusNode != widget.focusNode) {
      _listenable = _merge();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _listenable,
      builder: (context, field) {
        final suggestions = _buildSuggestions(context);
        final visible = suggestions != null;

        return PortalTarget(
          anchor: widget.optionsAlignment._anchor,
          visible: visible,
          portalFollower: switch (suggestions) {
            final view? => TapRegion(
              groupId: _tapRegionGroupId,
              child: TextFieldTapRegion(child: view),
            ),
            null => null,
          },
          child: TapRegion(
            groupId: _tapRegionGroupId,
            enabled: visible,
            onTapOutside: widget.onTapOutside,
            child: field,
          ),
        );
      },
      child: widget.child,
    );
  }

  // The suggestions to show, or `null` while none show.
  Widget? _buildSuggestions(BuildContext context) {
    final value = widget.suggestions.value;
    if (value == null) return null;
    if (widget.focusNode?.hasFocus == false) return null;
    if (!value.hasOptions && value.error == null) return null;

    final props = StreamAutocompleteViewProps(
      suggestions: value,
      onSelect: widget.onSelect,
    );

    final builder = widget.autocompleteBuilder;
    if (builder != null) return builder(context, props);
    return StreamAutocompleteView.fromProps(props: props);
  }
}
