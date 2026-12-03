import 'package:flutter/widgets.dart';

/// Exposes a [State] of type [T] to descendants in constant time.
///
/// Backs the `static of(BuildContext)` accessor of a [StatefulWidget] that
/// exposes its [State], without the per-call cost of
/// [BuildContext.findAncestorStateOfType], which walks the element tree.
///
/// {@tool snippet}
///
/// Inside the widget's state, wrap the subtree in a [StreamStateScope] and
/// define `of` / `maybeOf` that read it back:
///
/// ```dart
/// class MyWidget extends StatefulWidget {
///   // ...
///   static MyWidgetState of(BuildContext context) =>
///       StreamStateScope.of<MyWidgetState>(context);
///
///   static MyWidgetState? maybeOf(BuildContext context) =>
///       StreamStateScope.maybeOf<MyWidgetState>(context);
/// }
///
/// class MyWidgetState extends State<MyWidget> {
///   @override
///   Widget build(BuildContext context) {
///     // [T] is inferred from `state: this`, no need to spell it out.
///     return StreamStateScope(state: this, child: widget.child);
///   }
/// }
/// ```
/// {@end-tool}
///
/// The [State] is the same for the life of the scope, so a plain lookup never
/// rebuilds its caller. A scope can also name a [dependency], such as the
/// object the [State] is built for; a lookup with `listen: true` rebuilds its
/// caller when the scope is given a different object.
class StreamStateScope<T extends State> extends InheritedWidget {
  /// Creates a [StreamStateScope] exposing [state] to descendants.
  const StreamStateScope({
    super.key,
    required this.state,
    this.dependency,
    required super.child,
  });

  /// The [State] exposed to descendants.
  final T state;

  /// The object that listening lookups of [state] depend on.
  ///
  /// Widgets that looked [state] up with `listen: true` rebuild when the
  /// scope is given a different object, compared by identity; changes inside
  /// the same object do not rebuild them. A scope that never sets it never
  /// rebuilds them.
  final Object? dependency;

  /// The [State] of type [T] from the closest enclosing [StreamStateScope].
  ///
  /// Throws a [FlutterError] if there is none.
  ///
  /// If [listen] is true, [context] rebuilds when the scope is given a
  /// different [dependency], and the lookup cannot be made from `initState`.
  static T of<T extends State>(
    BuildContext context, {
    bool listen = false,
  }) {
    final result = maybeOf<T>(context, listen: listen);
    if (result != null) return result;

    throw FlutterError.fromParts(<DiagnosticsNode>[
      ErrorSummary(
        'StreamStateScope.of<$T>() called with a context that does not '
        'contain a StreamStateScope<$T>.',
      ),
      ErrorDescription(
        'No StreamStateScope<$T> ancestor could be found starting from the '
        'context that was passed to StreamStateScope.of<$T>().',
      ),
      context.describeElement('The context used was'),
    ]);
  }

  /// The [State] of type [T] from the closest enclosing [StreamStateScope].
  ///
  /// Returns `null` if there is none. Without [listen], [context] does not
  /// depend on the scope and never rebuilds for it.
  ///
  /// If [listen] is true, [context] rebuilds when the scope is given a
  /// different [dependency], and the lookup cannot be made from `initState`.
  /// Either way, changes to data the [State] exposes reach [context] only
  /// through the [State]'s own streams or notifiers.
  static T? maybeOf<T extends State>(
    BuildContext context, {
    bool listen = false,
  }) {
    if (listen) {
      final scope = context.dependOnInheritedWidgetOfExactType<StreamStateScope<T>>();
      return scope?.state;
    }

    final element = context.getElementForInheritedWidgetOfExactType<StreamStateScope<T>>();
    final scope = element?.widget as StreamStateScope<T>?;
    return scope?.state;
  }

  @override
  bool updateShouldNotify(StreamStateScope<T> oldWidget) {
    return !identical(oldWidget.dependency, dependency);
  }
}
