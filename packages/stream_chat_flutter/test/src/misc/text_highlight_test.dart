import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/src/misc/text_highlight.dart';

void main() {
  testWidgets('highlights each line of a range that wraps', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 0, end: 11)],
        child: const Text('Hello world'),
      ),
    );

    final [first, second] = _highlights(tester);
    expect(second.top, greaterThanOrEqualTo(first.bottom));
  });

  testWidgets('draws one highlight for a range with several styles', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 0, end: 11)],
        child: const Text.rich(
          TextSpan(
            text: 'Hello ',
            children: [
              TextSpan(
                text: 'world',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );

    expect(_highlights(tester), hasLength(1));
  });

  testWidgets('counts a widget in the text as one character', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 1, end: 6)],
        child: const Text.rich(
          TextSpan(
            children: [
              WidgetSpan(child: SizedBox.square(dimension: 30)),
              TextSpan(text: 'Hello world'),
            ],
          ),
        ),
      ),
    );

    expect(_highlights(tester).single.left, 30);
  });

  testWidgets('moves the highlight when only the range changes', (tester) async {
    const text = Text('Hello world');
    await tester.pumpWidget(_wrap(ranges: [const TextRange(start: 0, end: 5)], child: text));
    final before = _highlights(tester).single;

    final renderObject = tester.renderObject(find.byType(TextHighlight));
    await tester.pumpWidget(
      _wrap(ranges: [const TextRange(start: 6, end: 11)], child: text),
      phase: EnginePhase.compositingBits,
    );

    expect(renderObject.debugNeedsPaint, isTrue);
    await tester.pump();
    expect(_highlights(tester).single.left, greaterThan(before.right));
  });

  testWidgets('follows the text inside its child', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 0, end: 5)],
        child: const Padding(padding: EdgeInsets.only(left: 20), child: Text('Hello')),
      ),
    );

    expect(_highlights(tester).single.left, 20);
  });

  testWidgets('stays within a text that is clipped', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 0, end: 11)],
        child: const Text('Hello world', softWrap: false, overflow: TextOverflow.clip),
      ),
    );

    expect(_highlights(tester).single.right, 100);
  });

  testWidgets('draws nothing for a range hidden by the ellipsis', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 12, end: 17)],
        child: const Text('Hello there world', maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );

    expect(_highlights(tester), isEmpty);
  });

  testWidgets('draws nothing for an invalid range', (tester) async {
    await tester.pumpWidget(_wrap(ranges: [TextRange.empty], child: const Text('Hello')));

    expect(_highlights(tester), isEmpty);
  });

  testWidgets('grows a highlight by its padding, and shrinks it by a negative one', (tester) async {
    const ranges = [TextRange(start: 0, end: 5)];
    await tester.pumpWidget(_wrap(ranges: ranges, child: const Text('Hello')));
    final unpadded = _highlights(tester).single;

    await tester.pumpWidget(
      _wrap(
        ranges: ranges,
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: -1),
        child: const Text('Hello'),
      ),
    );

    expect(_highlights(tester).single.size, unpadded.size + const Offset(4, -2));
  });

  testWidgets('follows the direction of the text for directional padding', (tester) async {
    const ranges = [TextRange(start: 0, end: 5)];
    const text = Text('Hello', textDirection: TextDirection.rtl);
    await tester.pumpWidget(_wrap(ranges: ranges, child: text));
    final unpadded = _highlights(tester).single;

    await tester.pumpWidget(
      _wrap(ranges: ranges, padding: const EdgeInsetsDirectional.only(start: 5), child: text),
    );

    final padded = _highlights(tester).single;
    expect(padded.left, unpadded.left);
    expect(padded.right, unpadded.right + 5);
  });
}

const _color = Color(0xFFFFFF00);

Widget _wrap({
  double? width,
  EdgeInsetsGeometry padding = EdgeInsets.zero,
  required List<TextRange> ranges,
  required Widget child,
}) {
  return Directionality(
    textDirection: TextDirection.ltr,
    child: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: width,
        child: TextHighlight(ranges: ranges, color: _color, padding: padding, child: child),
      ),
    ),
  );
}

// The highlights drawn on screen.
List<Rect> _highlights(WidgetTester tester) {
  final highlights = <Rect>[];
  expect(
    find.byType(TextHighlight),
    paints..everything((method, arguments) {
      if (method == #drawRRect && (arguments[1] as Paint).color == _color) {
        highlights.add((arguments[0] as RRect).outerRect);
      }
      return true;
    }),
  );
  return highlights;
}
