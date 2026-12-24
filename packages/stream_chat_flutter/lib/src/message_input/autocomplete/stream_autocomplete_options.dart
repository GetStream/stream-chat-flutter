import 'package:material_ui/material_ui.dart';

import '../../../stream_chat_flutter.dart';

/// The look and placement of a card of autocomplete options.
enum AutocompleteOptionsStyle {
  /// A flat card with a top border, flush with the field.
  fixed,

  /// A raised card with rounded corners and an outline, inset from the edges.
  floating,
}

/// The card settings of a [StreamAutocompleteOptions] for each style.
extension AutocompleteOptionsStyleX on AutocompleteOptionsStyle {
  /// The elevation, margin and shape of a card in this style.
  ///
  /// The `borderColor` colors the top border of a fixed card and the outline
  /// of a floating one.
  ({double elevation, EdgeInsetsGeometry margin, ShapeBorder shape}) resolve(
    Color borderColor,
  ) {
    return switch (this) {
      AutocompleteOptionsStyle.fixed => (
        elevation: 0.0,
        margin: EdgeInsets.zero,
        shape: _TopBorderShape(BorderSide(color: borderColor)),
      ),
      AutocompleteOptionsStyle.floating => (
        elevation: 4.0,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.all(Radius.circular(24)),
          side: BorderSide(color: borderColor),
        ),
      ),
    };
  }
}

// A [ShapeBorder] that paints only a top border, with no rounding or sides.
class _TopBorderShape extends ShapeBorder {
  const _TopBorderShape(this.top);

  final BorderSide top;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.only(top: top.width);

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) => Path()..addRect(rect);

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    final paint = top.toPaint()..strokeCap = StrokeCap.square;
    final y = rect.top + top.width / 2;
    canvas.drawLine(Offset(rect.left, y), Offset(rect.right, y), paint);
  }

  @override
  ShapeBorder scale(double t) => _TopBorderShape(top.scale(t));
}

/// A card that lists options, such as the suggestions of a composer.
///
/// Its options stay clear of the display cutouts and system bars at the sides
/// of the screen.
///
/// See also:
///
///  * [StreamAutocomplete.autocompleteBuilder], which lists the options of a
///    custom trigger in one.
///  * [StreamMentionSuggestionList] and [StreamCommandSuggestionList], which
///    list the mentions and commands in one.
class StreamAutocompleteOptions<T extends Object> extends StatelessWidget {
  /// Creates a card listing [options], each built by [optionBuilder].
  const StreamAutocompleteOptions({
    super.key,
    this.color,
    this.elevation = 2,
    this.margin = const EdgeInsets.all(8),
    this.clipBehavior = Clip.hardEdge,
    required this.options,
    this.maxHeight,
    required this.optionBuilder,
    this.headerBuilder,
    this.shape = _defaultShape,
  });

  /// The background color of this card.
  ///
  /// Defaults to `context.streamColorScheme.backgroundElevation1`.
  final Color? color;

  /// The elevation of this card.
  ///
  /// Defaults to 2.
  final double elevation;

  /// The margin of this card.
  ///
  /// Defaults to `EdgeInsets.all(8)`.
  final EdgeInsetsGeometry margin;

  /// The clip behavior of this card.
  ///
  /// Defaults to [Clip.hardEdge].
  final Clip clipBehavior;

  /// The shape of this card.
  ///
  /// Defaults to a rectangle with corners rounded by 8.
  final ShapeBorder shape;

  /// The options to list.
  final Iterable<T> options;

  /// The maximum height of this card.
  ///
  /// Defaults to half the height of the screen.
  final double? maxHeight;

  /// Builds the row of each option.
  final Widget Function(BuildContext context, T option) optionBuilder;

  /// Builds a header shown above the options, or none when `null`.
  final WidgetBuilder? headerBuilder;

  static const _defaultShape = RoundedRectangleBorder(
    borderRadius: BorderRadius.all(Radius.circular(8)),
  );

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final content = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (headerBuilder != null) headerBuilder!(context),
        LimitedBox(
          maxHeight: maxHeight ?? height * 0.5,
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: options.length,
            itemBuilder: (context, index) {
              final option = options.elementAt(index);
              return optionBuilder(context, option);
            },
          ),
        ),
      ],
    );

    return Card(
      margin: margin,
      elevation: elevation,
      color: color ?? context.streamColorScheme.backgroundElevation1,
      shape: shape,
      clipBehavior: clipBehavior,
      child: StreamSafeArea(top: false, bottom: false, child: content),
    );
  }
}
