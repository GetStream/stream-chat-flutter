// ignore_for_file: no-empty-block

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_portal/flutter_portal.dart';

import '../../stream_chat_flutter.dart';

export 'stream_command_autocomplete_options.dart';
export 'stream_mention_autocomplete_options.dart';

/// Where [StreamAutocomplete] shows a trigger's options, relative to its field.
enum OptionsAlignment {
  /// The options are displayed below the field.
  below,

  /// The options are displayed above the field.
  ///
  /// This is the default.
  above;

  Anchor _toAnchor() => switch (this) {
    OptionsAlignment.below => const Aligned(
      widthFactor: 1,
      follower: Alignment.topCenter,
      target: Alignment.bottomCenter,
    ),
    OptionsAlignment.above => const Aligned(
      widthFactor: 1,
      follower: Alignment.bottomCenter,
      target: Alignment.topCenter,
    ),
  };
}

/// Signature for building the field [StreamAutocomplete] completes.
///
/// It takes the [StreamMessageComposerController.textEditingController] of
/// [controller], and [focusNode].
///
/// See also:
///
///  * [StreamAutocomplete.fieldViewBuilder], which is of this type.
typedef StreamAutocompleteFieldViewBuilder =
    Widget Function(
      BuildContext context,
      StreamMessageComposerController controller,
      FocusNode focusNode,
    );

/// Signature for building the options of an [autocompleteQuery].
///
/// The query is the one a [StreamAutocompleteTrigger] started. The options act
/// on the composer through [controller], for example adding the mention picked.
///
/// See also:
///
///  * [StreamAutocompleteTrigger.optionsViewBuilder], which is of this type.
typedef StreamAutocompleteOptionsViewBuilder =
    Widget Function(
      BuildContext context,
      StreamAutocompleteQuery autocompleteQuery,
      StreamMessageComposerController controller,
    );

/// The text typed after a trigger, which its options are looked up for.
final class StreamAutocompleteQuery {
  /// Creates a query for [query], typed at [selection].
  const StreamAutocompleteQuery({
    required this.query,
    required this.selection,
  });

  /// The text typed after the trigger.
  final String query;

  /// Where [query] is in the field's text.
  final TextSelection selection;

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) {
      return true;
    }
    return other is StreamAutocompleteQuery && other.query == query && other.selection == selection;
  }

  @override
  int get hashCode => Object.hash(query, selection);
}

/// Text that starts an autocomplete query, such as `@`.
///
/// The trigger also builds the options shown for the query.
final class StreamAutocompleteTrigger {
  /// Creates a trigger that starts a query at [trigger].
  const StreamAutocompleteTrigger({
    required this.trigger,
    required this.optionsViewBuilder,
    this.triggerOnlyAfterSpace = false,
    this.triggerOnlyAtStart = false,
    this.minimumRequiredCharacters = 0,
  });

  /// The text that starts a query, such as `@`, `#` or `:`.
  final String trigger;

  /// Whether a query starts only at the very start of the text.
  final bool triggerOnlyAtStart;

  /// Whether a query starts only at the start of the text or after whitespace.
  final bool triggerOnlyAfterSpace;

  /// The fewest characters a query needs after [trigger].
  final int minimumRequiredCharacters;

  /// Builds the options for a query this trigger started.
  ///
  /// It is not part of the trigger's equality: two triggers that start
  /// queries the same way are the same trigger.
  ///
  /// See also:
  ///
  ///  * [StreamAutocompleteOptions], which helps in displaying the options.
  final StreamAutocompleteOptionsViewBuilder optionsViewBuilder;

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) {
      return true;
    }
    return other is StreamAutocompleteTrigger &&
        other.trigger == trigger &&
        other.triggerOnlyAtStart == triggerOnlyAtStart &&
        other.triggerOnlyAfterSpace == triggerOnlyAfterSpace &&
        other.minimumRequiredCharacters == minimumRequiredCharacters;
  }

  @override
  int get hashCode => Object.hash(trigger, triggerOnlyAtStart, triggerOnlyAfterSpace, minimumRequiredCharacters);

  /// The query this trigger starts at the cursor of [textEditingValue], if any.
  StreamAutocompleteQuery? invokingTrigger(TextEditingValue textEditingValue) {
    // Text set without a cursor, such as while unfocused, invokes nothing.
    if (!textEditingValue.selection.isValid) return null;

    final text = textEditingValue.text;
    final cursorPosition = textEditingValue.selection.baseOffset;

    // Find the first [trigger] location before the input cursor.
    final firstTriggerIndexBeforeCursor = text.substring(0, cursorPosition).lastIndexOf(trigger);

    // If the [trigger] is not found before the cursor, then it's not a trigger.
    if (firstTriggerIndexBeforeCursor == -1) return null;

    // If the [trigger] is found before the cursor, but the [trigger] is only
    // recognised at the start of the input, then it's not a trigger.
    if (triggerOnlyAtStart && firstTriggerIndexBeforeCursor != 0) {
      return null;
    }

    // Only show typing suggestions after whitespace, or at the start of the
    // input. valid examples: "@user", "Hello @user", "Hello\n@user"
    // invalid examples: "Hello@user"
    final textBeforeTrigger = text.substring(0, firstTriggerIndexBeforeCursor);
    final afterWhitespace = textBeforeTrigger.isEmpty || _endsWithWhitespace.hasMatch(textBeforeTrigger);
    if (triggerOnlyAfterSpace && !afterWhitespace) return null;

    // The suggestion range. Protect against invalid ranges.
    final suggestionStart = firstTriggerIndexBeforeCursor + trigger.length;
    final suggestionEnd = cursorPosition;
    if (suggestionStart > suggestionEnd) return null;

    // Fetch the suggestion text. The suggestions can't have spaces.
    // valid example: "@luke_skywa..."
    // invalid example: "@luke skywa..."
    final suggestionText = text.substring(suggestionStart, suggestionEnd);
    if (suggestionText.contains(' ')) return null;

    // Suggestions can wait until enough characters are typed.
    if (suggestionText.length < minimumRequiredCharacters) return null;

    return StreamAutocompleteQuery(
      query: suggestionText,
      selection: TextSelection(
        baseOffset: suggestionStart,
        extentOffset: suggestionEnd,
      ),
    );
  }
}

final _endsWithWhitespace = RegExp(r'\s$');

/// A text field that offers options while a trigger, such as `@`, is typed.
///
/// See also:
///
///  * [StreamAutocompleteState], which picks and closes the options.
class StreamAutocomplete extends StatefulWidget {
  /// Creates a field that offers the options of [autocompleteTriggers].
  const StreamAutocomplete({
    super.key,
    this.focusNode,
    required this.controller,
    required this.autocompleteTriggers,
    this.fieldViewBuilder = _defaultFieldViewBuilder,
    this.optionsAlignment = OptionsAlignment.above,
    this.debounceDuration = const Duration(milliseconds: 300),
  });

  /// The triggers that trigger autocomplete.
  final Iterable<StreamAutocompleteTrigger> autocompleteTriggers;

  /// Builds the field whose input is used to get the options.
  ///
  /// Pass the provided controller's
  /// [StreamMessageComposerController.textEditingController] to the field
  /// built here, so that StreamAutocomplete follows what is typed.
  final StreamAutocompleteFieldViewBuilder fieldViewBuilder;

  /// The [FocusNode] that is used for the text field.
  ///
  /// The main purpose of this parameter is to allow the use of a separate text
  /// field located in another part of the widget tree instead of the text
  /// field built by [fieldViewBuilder]. For example, it may be desirable to
  /// place the text field in the AppBar and the options below in the main body.
  ///
  /// When following this pattern, [fieldViewBuilder] can return an empty
  /// widget so that nothing is drawn where the text field would normally be.
  /// A separate text field can be created elsewhere, and a [FocusNode] and
  /// the [controller]'s text editing controller can be passed both to that
  /// text field and to [StreamAutocomplete].
  ///
  /// When null, one is created for the field [fieldViewBuilder] builds.
  final FocusNode? focusNode;

  /// The composer whose text is completed.
  ///
  /// Its text is followed as it changes, and it is handed to the options so
  /// they can act on the composer.
  final StreamMessageComposerController controller;

  /// Where the options show relative to the field.
  ///
  /// Defaults to [OptionsAlignment.above].
  final OptionsAlignment optionsAlignment;

  /// How long typing has to pause before the options are looked up.
  ///
  /// Defaults to 300 milliseconds.
  final Duration debounceDuration;

  static Widget _defaultFieldViewBuilder(
    BuildContext context,
    StreamMessageComposerController controller,
    FocusNode focusNode,
  ) {
    return TextField(
      focusNode: focusNode,
      controller: controller.textEditingController,
    );
  }

  /// The state of the nearest [StreamAutocomplete] around [context].
  ///
  /// Returns `null` if there is none.
  ///
  /// See also:
  ///
  ///  * [of], which requires one.
  static StreamAutocompleteState? maybeOf(BuildContext context) {
    return context.findAncestorStateOfType<StreamAutocompleteState>();
  }

  /// The state of the nearest [StreamAutocomplete] around [context].
  ///
  /// It is found from the field and the options it builds.
  static StreamAutocompleteState of(BuildContext context) {
    final state = context.findAncestorStateOfType<StreamAutocompleteState>();
    assert(state != null, 'StreamAutocomplete not found in the widget tree');
    return state!;
  }

  @override
  StreamAutocompleteState createState() => StreamAutocompleteState();
}

/// The state of a [StreamAutocomplete], which picks and closes its options.
///
/// Obtained with [StreamAutocomplete.of].
class StreamAutocompleteState extends State<StreamAutocomplete> {
  FocusNode? _internalFocusNode;
  FocusNode get _focusNode {
    if (widget.focusNode case final focusNode?) return focusNode;
    if (_internalFocusNode case final focusNode?) return focusNode;

    final focusNode = FocusNode()..addListener(_onChangedFocus);
    return _internalFocusNode = focusNode;
  }

  StreamAutocompleteQuery? _currentQuery;
  StreamAutocompleteTrigger? _currentTrigger;

  bool _hideOptions = false;
  String _lastFieldText = '';

  // A tap on the options is not a tap outside the field.
  final _tapRegionGroupId = Object();

  /// Accepts and replaces the current query with the given [option] and closes
  /// the suggested options.
  ///
  /// Optionally, pass [keepTrigger] false to remove the trigger from the text.
  void acceptAutocompleteOption(
    String option, {
    bool keepTrigger = true,
  }) {
    if (!mounted || option.isEmpty) return;

    final query = _currentQuery;
    final trigger = _currentTrigger;
    if (query == null || trigger == null) return;

    final querySelection = query.selection;
    final text = widget.controller.text;

    var start = querySelection.baseOffset;
    if (!keepTrigger) start -= trigger.trigger.length;

    final end = querySelection.extentOffset;

    final alreadyContainsSpace = text.substring(end).startsWith(' ');
    // Having extra space helps dismissing the auto-completion view.
    // ignore: parameter_assignments
    if (!alreadyContainsSpace) option += ' ';

    var selectionOffset = start + option.length;
    // In case the extra space is already there, we need to move the cursor
    // after the space.
    if (alreadyContainsSpace) selectionOffset += 1;

    final newText = text.replaceRange(start, end, option);
    final newSelection = TextSelection.collapsed(offset: selectionOffset);

    widget.controller.textEditingValue = TextEditingValue(
      text: newText,
      selection: newSelection,
    );

    return closeSuggestions();
  }

  /// Closes the suggestions and resets the current query.
  void closeSuggestions() {
    final prev = _currentQuery;
    if (prev == null) return;

    _currentQuery = null;
    if (mounted) setState(() {});
  }

  /// Starts showing the suggestions for the given [query].
  void showSuggestions(
    StreamAutocompleteQuery query,
    StreamAutocompleteTrigger trigger,
  ) {
    final prevQuery = _currentQuery;
    final prevTrigger = _currentTrigger;
    if (prevQuery == query && prevTrigger == trigger) return;

    _currentQuery = query;
    _currentTrigger = trigger;
    if (mounted) setState(() {});
  }

  // Checks if there is any invoked autocomplete trigger and returns the first
  // one along with the query that matches the current input.
  (StreamAutocompleteTrigger, StreamAutocompleteQuery)? _getInvokedTriggerWithQuery(
    TextEditingValue textEditingValue,
  ) {
    final autocompleteTriggers = widget.autocompleteTriggers.toSet();
    for (final trigger in autocompleteTriggers) {
      final query = trigger.invokingTrigger(textEditingValue);
      if (query != null) return (trigger, query);
    }
    return null;
  }

  // Called when the composer's controller changes.
  late final _onChangedField = debounce(
    () {
      final textEditingValue = widget.controller.textEditingValue;

      // If the content has not changed, then there is nothing to do.
      if (textEditingValue.text == _lastFieldText) return;

      // Make sure the options are no longer hidden if the content of the
      // field changes.
      _hideOptions = false;
      _lastFieldText = textEditingValue.text;

      // If the text field is empty, then there is no need to do anything.
      if (textEditingValue.text.isEmpty) return closeSuggestions();

      final invoked = _getInvokedTriggerWithQuery(textEditingValue);
      if (invoked == null) return closeSuggestions();

      final (trigger, query) = invoked;
      return showSuggestions(query, trigger);
    },
    widget.debounceDuration,
  );

  // Called when the field's FocusNode changes.
  void _onChangedFocus() {
    // Options should no longer be hidden when the field is re-focused.
    _hideOptions = !_focusNode.hasFocus;
    if (mounted) setState(() {});
  }

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_onChangedField);
    widget.focusNode?.addListener(_onChangedFocus);
  }

  @override
  void didUpdateWidget(StreamAutocomplete oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.controller, widget.controller)) {
      oldWidget.controller.removeListener(_onChangedField);
      widget.controller.addListener(_onChangedField);
    }
    if (!identical(oldWidget.focusNode, widget.focusNode)) {
      oldWidget.focusNode?.removeListener(_onChangedFocus);
      if (oldWidget.focusNode == null) {
        _internalFocusNode?.dispose();
        _internalFocusNode = null;
      }
      widget.focusNode?.addListener(_onChangedFocus);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onChangedField);
    widget.focusNode?.removeListener(_onChangedFocus);
    _internalFocusNode?.dispose();
    _onChangedField.cancel();
    super.dispose();
  }

  // The options for the current query, or null when none show.
  Widget? _buildOptionsView(BuildContext context) {
    if (_hideOptions) return null;
    if (!_focusNode.hasFocus) return null;

    // The trigger as the widget has it now, so its builder is the latest.
    final trigger = widget.autocompleteTriggers.firstWhereOrNull((it) => it == _currentTrigger);
    if (trigger == null) return null;

    final query = _currentQuery;
    if (query == null) return null;

    final options = trigger.optionsViewBuilder(context, query, widget.controller);
    return TextFieldTapRegion(child: options);
  }

  @override
  Widget build(BuildContext context) {
    // Adding additional builder so that [.of] works.
    return Builder(
      builder: (context) {
        final anchor = widget.optionsAlignment._toAnchor();
        final optionsView = _buildOptionsView(context);
        final showOptions = optionsView != null;

        return PortalTarget(
          anchor: anchor,
          visible: showOptions,
          portalFollower: switch (optionsView) {
            final view? => TapRegion(groupId: _tapRegionGroupId, child: view),
            null => null,
          },
          child: TapRegion(
            groupId: _tapRegionGroupId,
            enabled: showOptions,
            // Hide the options the way losing focus does, for a touch outside
            // that keeps the field focused.
            onTapOutside: (_) => setState(() => _hideOptions = true),
            child: widget.fieldViewBuilder(context, widget.controller, _focusNode),
          ),
        );
      },
    );
  }
}

const _kDefaultStreamAutocompleteOptionsShape = RoundedRectangleBorder(
  borderRadius: BorderRadius.all(Radius.circular(8)),
);

/// Defines the visual style of autocomplete options overlay.
enum AutocompleteOptionsStyle {
  /// Flat overlay with no elevation or margin.
  ///
  /// Used for overlays that appear directly above the composer (default).
  fixed,

  /// Floating card with elevation and rounded corners.
  ///
  /// Used for overlays that appear in open space away from the composer.
  floating,
}

/// Resolves visual parameters for a [StreamAutocompleteOptions] widget based
/// on [AutocompleteOptionsStyle].
extension AutocompleteOptionsStyleX on AutocompleteOptionsStyle {
  /// Returns the elevation, margin, and shape for [StreamAutocompleteOptions].
  ///
  /// [borderColor] is used for the top border (fixed) or outline (floating).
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

/// A [ShapeBorder] that paints only a top border, with no rounding or sides.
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

/// A helper widget used to show the options of a [StreamAutocomplete].
///
/// Its options stay clear of the display cutouts and system bars at the sides
/// of the screen, as reported by [MediaQuery]'s padding.
class StreamAutocompleteOptions<T extends Object> extends StatelessWidget {
  /// Creates a [StreamAutocompleteOptions] widget.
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
    this.shape = _kDefaultStreamAutocompleteOptionsShape,
  });

  /// The background color of the options card.
  ///
  /// Defaults to [context.streamColorScheme.backgroundElevation1].
  final Color? color;

  /// The elevation of the options card.
  ///
  /// The default value is 2.
  final double elevation;

  /// The margin of the options card.
  ///
  /// The default value is [EdgeInsets.all(8)].
  final EdgeInsetsGeometry margin;

  /// The clip behavior of the options card.
  ///
  /// The default value is [Clip.hardEdge].
  final Clip clipBehavior;

  /// The shape of the options card.
  final ShapeBorder shape;

  /// The options to display.
  final Iterable<T> options;

  /// The maximum height of the options card.
  ///
  /// Defaults to half the height of the screen.
  final double? maxHeight;

  /// The builder for the options.
  final Widget Function(BuildContext context, T option) optionBuilder;

  /// The builder for the header of the options.
  final WidgetBuilder? headerBuilder;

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
