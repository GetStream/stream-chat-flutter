import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/src/misc/text_highlight.dart';

void main() {
  testWidgets('highlights each line of a range that wraps', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 0, end: 11)],
        text: const TextSpan(text: 'Hello world'),
      ),
    );

    final [first, second] = _highlights(tester);
    expect(second.top, greaterThanOrEqualTo(first.bottom));
  });

  testWidgets('draws one highlight for a range with several styles', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 0, end: 11)],
        text: const TextSpan(
          text: 'Hello ',
          children: [
            TextSpan(
              text: 'world',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );

    expect(_highlights(tester), hasLength(1));
  });

  testWidgets('counts a widget in the text as one character', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 1, end: 6)],
        text: const TextSpan(
          children: [
            WidgetSpan(child: SizedBox.square(dimension: 30)),
            TextSpan(text: 'Hello world'),
          ],
        ),
      ),
    );

    expect(_highlights(tester).single.left, 30);
  });

  testWidgets('moves the highlight when only the range changes', (tester) async {
    const text = TextSpan(text: 'Hello world');
    await tester.pumpWidget(_wrap(ranges: [const TextRange(start: 0, end: 5)], text: text));
    final before = _highlights(tester).single;

    final renderObject = tester.renderObject(find.byType(TextHighlight));
    await tester.pumpWidget(
      _wrap(ranges: [const TextRange(start: 6, end: 11)], text: text),
      phase: EnginePhase.compositingBits,
    );

    expect(renderObject.debugNeedsPaint, isTrue);
    await tester.pump();
    expect(_highlights(tester).single.left, greaterThan(before.right));
  });

  testWidgets('stays within a text that is clipped', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 0, end: 11)],
        softWrap: false,
        overflow: TextOverflow.clip,
        text: const TextSpan(text: 'Hello world'),
      ),
    );

    expect(_highlights(tester).single.right, 100);
  });

  testWidgets('draws nothing for a range hidden by the ellipsis', (tester) async {
    await tester.pumpWidget(
      _wrap(
        width: 100,
        ranges: [const TextRange(start: 12, end: 17)],
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        text: const TextSpan(text: 'Hello there world'),
      ),
    );

    expect(_highlights(tester), isEmpty);
  });

  testWidgets('ignores invalid and reversed ranges', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: const [TextRange.empty, TextRange(start: -1, end: 3), TextRange(start: 5, end: 1)],
        highlightStyle: _bold,
        text: const TextSpan(text: 'Hello'),
      ),
    );

    expect(_highlights(tester), isEmpty);
    expect(_boldParts(tester), isEmpty);
  });

  testWidgets('keeps a link tappable where it is highlighted', (tester) async {
    var taps = 0;
    final recognizer = TapGestureRecognizer()..onTap = () => taps++;
    addTearDown(recognizer.dispose);

    await tester.pumpWidget(
      _wrap(
        ranges: const [TextRange(start: 0, end: 5)],
        highlightStyle: _bold,
        text: TextSpan(text: 'Hello world', recognizer: recognizer),
      ),
    );

    await tester.tapAt(_highlights(tester).single.center);
    expect(taps, 1);
  });

  testWidgets('grows a highlight by its padding, and shrinks it by a negative one', (tester) async {
    const ranges = [TextRange(start: 0, end: 5)];
    await tester.pumpWidget(
      _wrap(
        ranges: ranges,
        text: const TextSpan(text: 'Hello'),
      ),
    );
    final unpadded = _highlights(tester).single;

    await tester.pumpWidget(
      _wrap(
        ranges: ranges,
        padding: const EdgeInsets.symmetric(horizontal: 2, vertical: -1),
        text: const TextSpan(text: 'Hello'),
      ),
    );

    expect(_highlights(tester).single.size, unpadded.size + const Offset(4, -2));
  });

  testWidgets('follows the direction of the text for directional padding', (tester) async {
    const ranges = [TextRange(start: 0, end: 5)];
    const text = TextSpan(text: 'Hello');
    await tester.pumpWidget(_wrap(textDirection: TextDirection.rtl, ranges: ranges, text: text));
    final unpadded = _highlights(tester).single;

    await tester.pumpWidget(
      _wrap(
        textDirection: TextDirection.rtl,
        ranges: ranges,
        padding: const EdgeInsetsDirectional.only(start: 5),
        text: text,
      ),
    );

    final padded = _highlights(tester).single;
    expect(padded.left, unpadded.left);
    expect(padded.right, unpadded.right + 5);
  });

  testWidgets('styles only the highlighted parts', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 6, end: 11)],
        highlightStyle: _bold,
        text: const TextSpan(text: 'Hello world again'),
      ),
    );

    expect(_boldParts(tester), ['world']);
  });

  testWidgets('styles a range that spans several styles, after a widget', (tester) async {
    const red = Color(0xFFFF0000);
    await tester.pumpWidget(
      _wrap(
        ranges: [const TextRange(start: 4, end: 9)],
        highlightStyle: _bold,
        text: const TextSpan(
          children: [
            WidgetSpan(child: SizedBox.square(dimension: 30)),
            TextSpan(text: 'Hello '),
            TextSpan(
              text: 'world',
              style: TextStyle(color: red),
            ),
          ],
        ),
      ),
    );

    expect(_boldParts(tester), ['lo ', 'wo']);
    expect(_highlights(tester), hasLength(1));
  });

  testWidgets('styles overlapping and unordered ranges', (tester) async {
    await tester.pumpWidget(
      _wrap(
        ranges: const [TextRange(start: 6, end: 20), TextRange(start: 2, end: 4), TextRange(start: 0, end: 3)],
        highlightStyle: _bold,
        text: const TextSpan(text: 'Hello world'),
      ),
    );

    expect(_boldParts(tester).join(), 'Hellworld');
  });
}

const _bold = TextStyle(fontWeight: FontWeight.bold);

// The parts of the text shown in bold.
List<String> _boldParts(WidgetTester tester) {
  final parts = <String>[];
  tester.widget<RichText>(find.byType(RichText)).text.visitChildren((span) {
    if (span case TextSpan(:final text?, style: TextStyle(fontWeight: FontWeight.bold))) parts.add(text);
    return true;
  });
  return parts;
}

const _color = Color(0xFFFFFF00);

Widget _wrap({
  double? width,
  TextDirection textDirection = TextDirection.ltr,
  EdgeInsetsGeometry padding = EdgeInsets.zero,
  TextStyle? highlightStyle,
  bool softWrap = true,
  int? maxLines,
  TextOverflow? overflow,
  required List<TextRange> ranges,
  required TextSpan text,
}) {
  return Directionality(
    textDirection: textDirection,
    child: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: width,
        child: DefaultTextStyle.merge(
          softWrap: softWrap,
          child: TextHighlight(
            text,
            ranges: ranges,
            highlightColor: _color,
            highlightStyle: highlightStyle,
            highlightPadding: padding,
            maxLines: maxLines,
            overflow: overflow,
          ),
        ),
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
