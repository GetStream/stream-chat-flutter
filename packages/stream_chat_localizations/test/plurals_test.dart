import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

void main() {
  // Languages whose nouns in these strings change form for a count of one.
  const languages = ['ca', 'de', 'es', 'fr', 'it', 'no', 'pt'];

  for (final language in languages) {
    test('$language uses a distinct singular for a count of one', () async {
      final l10n = await GlobalStreamChatLocalizations.delegate.load(Locale(language));

      String withoutCount(String text, int count) => text.replaceAll('$count', '#');

      expect(
        withoutCount(l10n.resultCountText(1), 1),
        isNot(withoutCount(l10n.resultCountText(2), 2)),
      );
      expect(
        withoutCount(l10n.reactionsCountText(1), 1),
        isNot(withoutCount(l10n.reactionsCountText(2), 2)),
      );
      expect(
        withoutCount(l10n.scheduleUserLimitReachedError(limit: 1), 1),
        isNot(withoutCount(l10n.scheduleUserLimitReachedError(limit: 2), 2)),
      );
    });
  }

  test('pt uses the plural for zero votes', () async {
    final l10n = await GlobalStreamChatLocalizations.delegate.load(const Locale('pt'));

    expect(l10n.voteCountLabel(count: 0), '0 votos');
  });
}
