import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';

/// Selection of a part of a [ValueListenable]'s value.
extension ValueListenableSelect<T> on ValueListenable<T> {
  /// A [ValueListenable] of the part of this value that [selector] picks.
  ///
  /// It notifies its listeners only when that part changes, as [equals]
  /// tells, so a widget that shows one part does not rebuild when another
  /// part changes. [equals] defaults to comparing collections by their
  /// elements and anything else with `==`.
  ///
  /// It follows this listenable only while it has listeners itself, so it
  /// needs no disposing and costs nothing while unused.
  ///
  /// ```dart
  /// ValueListenableBuilder(
  ///   valueListenable: composer.select((value) => value.attachments),
  ///   builder: (context, attachments, _) => AttachmentStrip(attachments),
  /// );
  /// ```
  ValueListenable<R> select<R>(
    R Function(T value) selector, {
    bool Function(R previous, R next)? equals,
  }) {
    return _SelectedValueListenable(this, selector, equals ?? _deepEquals);
  }
}

bool _deepEquals(Object? previous, Object? next) => const DeepCollectionEquality().equals(previous, next);

class _SelectedValueListenable<T, R> extends ChangeNotifier implements ValueListenable<R> {
  _SelectedValueListenable(this._source, this._selector, this._equals);

  final ValueListenable<T> _source;
  final R Function(T value) _selector;
  final bool Function(R previous, R next) _equals;

  // The selected part while the source is followed; read fresh otherwise.
  late R _selected;
  bool _following = false;

  @override
  R get value => _following ? _selected : _selector(_source.value);

  @override
  void addListener(VoidCallback listener) {
    if (!_following) {
      _selected = _selector(_source.value);
      _source.addListener(_handleSourceChanged);
      _following = true;
    }
    super.addListener(listener);
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    if (_following && !hasListeners) {
      _source.removeListener(_handleSourceChanged);
      _following = false;
    }
  }

  void _handleSourceChanged() {
    final next = _selector(_source.value);
    if (_equals(_selected, next)) return;
    _selected = next;
    notifyListeners();
  }

  @override
  void dispose() {
    if (_following) _source.removeListener(_handleSourceChanged);
    _following = false;
    super.dispose();
  }
}
