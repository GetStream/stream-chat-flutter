// ignore_for_file: cascade_invocations

import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/src/keep_latest_runner.dart';

void main() {
  test('runs work at once when nothing is in flight', () {
    final runner = KeepLatestRunner<int>();
    var started = false;

    runner.run(() async {
      started = true;
      return 1;
    });

    expect(started, isTrue);
  });

  test('defers a call made while another is in flight', () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    final started = <int>[];
    runner.run(() {
      started.add(1);
      return first.future;
    });

    final second = runner.run(() async {
      started.add(2);
      return 2;
    });
    await pumpEventQueue();
    expect(started, [1]);

    first.complete(1);
    await second;
    expect(started, [1, 2]);
  });

  test('runs only the newest of several waiting calls', () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    final started = <int>[];
    runner.run(() => first.future);
    runner.run(() async {
      started.add(2);
      return 2;
    });
    final third = runner.run(() async {
      started.add(3);
      return 3;
    });

    first.complete(1);
    await third;

    expect(started, [3]);
  });

  test("replaced callers receive the newest call's result", () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    runner.run(() => first.future);
    final replaced = runner.run(() async => 2);
    runner.run(() async => 3);

    first.complete(1);

    expect(await replaced, 3);
  });

  test("replaced callers receive the newest call's error", () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    runner.run(() => first.future);
    final replaced = runner.run(() async => 2);
    final newest = runner.run(() async => throw StateError('newest'));
    unawaited(newest.catchError((_) => 0));

    first.complete(1);

    await expectLater(replaced, throwsStateError);
  });

  test('runs the waiting call after the call in flight fails', () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    final failing = runner.run(() => first.future);
    unawaited(failing.catchError((_) => 0));
    final waiting = runner.run(() async => 2);

    first.completeError(StateError('first'));

    expect(await waiting, 2);
  });

  test('inFlight is null before any call', () {
    final runner = KeepLatestRunner<int>();

    expect(runner.inFlight, isNull);
  });

  test('inFlight stays set while waiting work takes over', () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    final second = Completer<int>();
    runner.run(() => first.future);
    runner.run(() => second.future);

    first.complete(1);
    await pumpEventQueue();

    expect(runner.inFlight, isNotNull);
  });

  test('inFlight is null once every call settles', () async {
    final runner = KeepLatestRunner<int>();
    final first = Completer<int>();
    runner.run(() => first.future);
    final second = runner.run(() async => 2);

    first.complete(1);
    await second;
    await pumpEventQueue();

    expect(runner.inFlight, isNull);
  });

  test('wraps a synchronous throw inside work as a rejected future', () async {
    final runner = KeepLatestRunner<int>();

    final result = runner.run(() => throw StateError('sync'));

    await expectLater(result, throwsStateError);
  });

  test('frees the slot once the future settles', () async {
    final runner = KeepLatestRunner<int>();
    final ran = <int>[];

    await runner.run(() async {
      ran.add(1);
      return 1;
    });
    await runner.run(() async {
      ran.add(2);
      return 2;
    });

    expect(ran, [1, 2]);
  });

  test('inFlight returns the future in flight', () {
    final runner = KeepLatestRunner<int>();
    final pending = Completer<int>();

    final running = runner.run(() => pending.future);

    expect(runner.inFlight, same(running));
  });
}
