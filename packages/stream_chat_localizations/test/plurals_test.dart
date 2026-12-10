import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';

final _strings = <String, String Function(StreamChatLocalizations l10n, int n)>{
  'threadReplyCountText': (l10n, n) => l10n.threadReplyCountText(n),
  'threadSeparatorText': (l10n, n) => l10n.threadSeparatorText(n),
  'resultCountText': (l10n, n) => l10n.resultCountText(n),
  'membersCountText': (l10n, n) => l10n.membersCountText(n),
  'attachmentLimitExceedError': (l10n, n) => l10n.attachmentLimitExceedError(n),
  'pollQuestionValidationError': (l10n, n) => l10n.pollQuestionValidationError(-1, (min: n, max: null)) ?? '',
  'pollQuestionMaxLengthError': (l10n, n) => l10n.pollQuestionValidationError(n + 1, (min: null, max: n)) ?? '',
  'voteCountLabel': (l10n, n) => l10n.voteCountLabel(count: n),
  'totalVoteCountLabel': (l10n, n) => l10n.totalVoteCountLabel(count: n),
  'newThreadsLabel': (l10n, n) => l10n.newThreadsLabel(count: n),
  'filesAttachmentCountText': (l10n, n) => l10n.filesAttachmentCountText(n),
  'photosAttachmentCountText': (l10n, n) => l10n.photosAttachmentCountText(n),
  'videosAttachmentCountText': (l10n, n) => l10n.videosAttachmentCountText(n),
  'reactionsCountText': (l10n, n) => l10n.reactionsCountText(n),
  'scheduleUserLimitReachedError': (l10n, n) => l10n.scheduleUserLimitReachedError(limit: n),
  'scheduledMessagesLimitText': (l10n, n) => l10n.scheduledMessagesLimitText(count: 3, limit: n),
  'slowModeTooltip': (l10n, n) => l10n.accessibility.slowModeTooltip(seconds: n),
};

const _allButPoll = [
  'threadReplyCountText',
  'threadSeparatorText',
  'resultCountText',
  'membersCountText',
  'attachmentLimitExceedError',
  'voteCountLabel',
  'totalVoteCountLabel',
  'newThreadsLabel',
  'filesAttachmentCountText',
  'photosAttachmentCountText',
  'videosAttachmentCountText',
  'reactionsCountText',
  'scheduleUserLimitReachedError',
  'scheduledMessagesLimitText',
  'slowModeTooltip',
];
const _all = [..._allButPoll, 'pollQuestionValidationError', 'pollQuestionMaxLengthError'];

// The strings each locale inflects for a count of one.
const _inflected = <String, List<String>>{
  'ca': _all,
  'de': _allButPoll,
  'es': _all,
  'fr': _all,
  'hi': [
    'newThreadsLabel',
    'filesAttachmentCountText',
    'photosAttachmentCountText',
    'videosAttachmentCountText',
    'reactionsCountText',
    'scheduleUserLimitReachedError',
  ],
  'it': [
    'threadReplyCountText',
    'threadSeparatorText',
    'resultCountText',
    'membersCountText',
    'pollQuestionValidationError',
    'pollQuestionMaxLengthError',
    'voteCountLabel',
    'totalVoteCountLabel',
    'newThreadsLabel',
    'filesAttachmentCountText',
    'photosAttachmentCountText',
    'videosAttachmentCountText',
    'reactionsCountText',
    'scheduleUserLimitReachedError',
    'scheduledMessagesLimitText',
    'slowModeTooltip',
  ],
  'no': [
    'resultCountText',
    'membersCountText',
    'voteCountLabel',
    'totalVoteCountLabel',
    'newThreadsLabel',
    'filesAttachmentCountText',
    'photosAttachmentCountText',
    'videosAttachmentCountText',
    'reactionsCountText',
    'scheduleUserLimitReachedError',
    'scheduledMessagesLimitText',
    'slowModeTooltip',
  ],
  'pt': _all,
};

// French reads a count of zero in the singular; the others in the plural.
const _singularZero = {'fr'};

// [text] with the count [n] replaced, so the forms can be compared.
String _form(String text, int n) => text.replaceAll(RegExp('\\b$n\\b'), '#');

void main() {
  for (final MapEntry(key: language, value: names) in _inflected.entries) {
    group(language, () {
      late StreamChatLocalizations l10n;

      setUpAll(() async {
        l10n = await GlobalStreamChatLocalizations.delegate.load(Locale(language));
      });

      for (final name in names) {
        final zeroForm = _singularZero.contains(language) ? 'singular' : 'plural';

        test('$name uses a distinct singular for one', () {
          final counted = _strings[name]!;

          expect(_form(counted(l10n, 1), 1), isNot(_form(counted(l10n, 2), 2)));
        });

        test('$name uses the $zeroForm for zero', () {
          final counted = _strings[name]!;
          final reference = _singularZero.contains(language) ? 1 : 2;

          expect(_form(counted(l10n, 0), 0), _form(counted(l10n, reference), reference));
        });
      }
    });
  }
}
