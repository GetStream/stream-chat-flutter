import 'dart:async';

import 'package:meta/meta.dart';

/// Runs async work one call at a time, keeping only the newest waiting call.
///
/// When [run] is called and nothing is in flight, the work closure runs at
/// once. Concurrent callers wait for it, and each replaces the work waiting
/// before it, so only the newest waiting work runs next. Callers whose work
/// was replaced receive the outcome of the work that replaced it — both
/// success and failure, including a synchronous throw from the work.
/// Sequential callers arriving after everything settles start fresh.
///
/// Replacing waiting work is intentional: it suits work where each call
/// supersedes the ones before it, such as saving the latest state, so older
/// waiting work would only be undone by the newest. A failure never blocks
/// the work waiting behind it.
///
/// ```dart
/// final saves = KeepLatestRunner<void>();
///
/// saves.run(() => api.saveDraft('a')); // Runs at once.
/// saves.run(() => api.saveDraft('ab')); // Replaced by 'abc'; never runs.
/// saves.run(() => api.saveDraft('abc')); // Runs once 'a' settles.
/// ```
///
/// This is the keep-latest pattern, known in Kotlin as `conflate`.
@internal
class KeepLatestRunner<V> {
  Future<V>? _inFlight;
  ({Future<V> Function() work, Completer<V> result})? _waiting;

  /// The [Future] in flight, or null when none is.
  ///
  /// Starts no work: a caller that must know whether a call is under way
  /// checks this instead of starting one with [run]. Work waiting behind it
  /// is not part of this [Future].
  Future<V>? get inFlight => _inFlight;

  /// Runs [work] now, or once the call in flight settles.
  ///
  /// Replaces any work already waiting, whose callers then receive the
  /// outcome of [work].
  Future<V> run(Future<V> Function() work) {
    if (_inFlight == null) return _start(work);

    final result = _waiting?.result ?? Completer<V>();
    _waiting = (work: work, result: result);

    return result.future;
  }

  Future<V> _start(Future<V> Function() work) {
    final future = Future.sync(work);
    _inFlight = future;
    future.whenComplete(_runWaiting).ignore();

    return future;
  }

  void _runWaiting() {
    _inFlight = null;
    final waiting = _waiting;
    _waiting = null;
    if (waiting == null) return;

    waiting.result.complete(_start(waiting.work));
  }
}
