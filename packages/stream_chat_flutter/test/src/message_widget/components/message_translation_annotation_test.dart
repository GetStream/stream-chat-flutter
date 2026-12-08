import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:mocktail/mocktail.dart';
import 'package:stream_chat_flutter/src/message_widget/components/stream_message_text.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart' hide StreamMessageText;
import 'package:stream_core_flutter/chat.dart' as core;

import '../../mocks.dart';

void main() {
  group('DefaultStreamMessageHeader translation annotation', () {
    Future<void> pumpHeader(
      WidgetTester tester, {
      required Message message,
      String? userLanguage,
      StreamMessageTranslationConfiguration? translationConfig,
      bool showTranslatedText = true,
    }) {
      final currentUser = OwnUser(id: 'current-user', language: userLanguage);

      final client = MockClient();
      final clientState = MockClientState();
      when(() => client.state).thenReturn(clientState);
      when(() => clientState.currentUser).thenReturn(currentUser);
      when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(currentUser));

      return tester.pumpWidget(
        MaterialApp(
          home: StreamChat(
            client: client,
            configData: StreamChatConfigurationData(
              messageTranslation: translationConfig ?? const StreamMessageTranslationConfiguration(),
            ),
            child: Scaffold(
              body: core.StreamMessageLayout(
                data: const core.StreamMessageLayoutData(),
                child: DefaultStreamMessageHeader(
                  props: StreamMessageHeaderProps(
                    message: message,
                    showTranslatedText: showTranslatedText,
                    onToggleTranslatedText: () {},
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }

    final translated = Message(
      id: 'translated',
      text: 'Hola, mundo!',
      createdAt: DateTime(2026),
      user: User(id: 'other-user'),
      i18n: const {
        'language': 'es',
        'es_text': 'Hola, mundo!',
        'en_text': 'Hello, world!',
      },
    );

    final translatedPoll = Message(
      id: 'translated-poll',
      createdAt: DateTime(2026),
      user: User(id: 'other-user'),
      poll: Poll(
        name: '¿Color favorito?',
        nameI18n: const {'language': 'es', 'en_text': 'Favourite colour?'},
        options: const [PollOption(id: 'option-1', text: 'Rojo')],
      ),
    );

    testWidgets('is shown for a poll message whose poll is translated', (tester) async {
      await pumpHeader(
        tester,
        message: translatedPoll,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated from Spanish ·'), findsOneWidget);
      expect(find.text('Show original'), findsOneWidget);
    });

    testWidgets('is generic when the text and the poll were written in different languages', (tester) async {
      final mixed = translatedPoll.copyWith(
        text: 'Bonjour',
        i18n: const {'language': 'fr', 'en_text': 'Hello'},
      );

      await pumpHeader(
        tester,
        message: mixed,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated ·'), findsOneWidget);
    });

    testWidgets('names the language when the text and the poll differ only in its case', (tester) async {
      final sameLanguage = translatedPoll.copyWith(
        text: 'Hola',
        i18n: const {'language': 'es', 'en_text': 'Hello'},
        poll: translatedPoll.poll!.copyWith(nameI18n: const {'language': 'ES', 'en_text': 'Favourite colour?'}),
      );

      await pumpHeader(
        tester,
        message: sameLanguage,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated from Spanish ·'), findsOneWidget);
    });

    testWidgets('is generic when the translated text has no known language', (tester) async {
      final unknownTextLanguage = translatedPoll.copyWith(
        text: 'Hola',
        i18n: const {'en_text': 'Hello'},
      );

      await pumpHeader(
        tester,
        message: unknownTextLanguage,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated ·'), findsOneWidget);
    });

    testWidgets('names the language of the text when only the text is translated', (tester) async {
      final textOnly = Message(
        id: 'translated-text',
        createdAt: DateTime(2026),
        user: User(id: 'other-user'),
        text: 'Bonjour',
        i18n: const {'language': 'fr', 'en_text': 'Hello'},
        poll: Poll(
          name: 'Favourite colour?',
          nameI18n: const {'language': 'en', 'es_text': '¿Color favorito?'},
          options: const [PollOption(id: 'option-1', text: 'Red')],
        ),
      );

      await pumpHeader(
        tester,
        message: textOnly,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated from French ·'), findsOneWidget);
    });

    testWidgets('stays hidden for a poll message read in the language it was written in', (tester) async {
      await pumpHeader(
        tester,
        message: translatedPoll,
        userLanguage: 'es',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('is hidden by default, matching the SDK behaviour before it existed', (tester) async {
      await pumpHeader(tester, message: translated, userLanguage: 'en');

      expect(find.textContaining('Translated'), findsNothing);
      expect(find.text('Show original'), findsNothing);
    });

    testWidgets('is shown once annotationEnabled is set', (tester) async {
      await pumpHeader(
        tester,
        message: translated,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated from Spanish ·'), findsOneWidget);
      expect(find.text('Show original'), findsOneWidget);
    });

    testWidgets('flips to "Original" while the original text is shown', (tester) async {
      await pumpHeader(
        tester,
        message: translated,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
        showTranslatedText: false,
      );

      expect(find.text('Original ·'), findsOneWidget);
      expect(find.text('Show translation'), findsOneWidget);
    });

    testWidgets('stays hidden when translations are disabled entirely', (tester) async {
      await pumpHeader(
        tester,
        message: translated,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(
          enabled: false,
          annotationEnabled: true,
        ),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('stays hidden when the user has no language set', (tester) async {
      await pumpHeader(
        tester,
        message: translated,
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('stays hidden when the user language is empty', (tester) async {
      // Stream's API reports an unset `User.language` as `''` rather than
      // omitting it, so the empty string must not be looked up as `_text`.
      await pumpHeader(
        tester,
        message: translated,
        userLanguage: '',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('falls back to a bare "Translated" when the source language is unknown', (tester) async {
      // `i18n` carries the translation but no `language` key, so there is no
      // source language to name.
      final unknownSource = Message(
        id: 'unknown-source',
        text: 'Hola, mundo!',
        createdAt: DateTime(2026),
        user: User(id: 'other-user'),
        i18n: const {'en_text': 'Hello, world!'},
      );

      await pumpHeader(
        tester,
        message: unknownSource,
        userLanguage: 'en',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.text('Translated ·'), findsOneWidget);
      expect(find.text('Show original'), findsOneWidget);
    });

    testWidgets('follows the current user language changing after the first frame', (tester) async {
      // The annotation names the source language and only appears once the
      // user has a language, so a language arriving over `currentUserStream`
      // has to rebuild the header rather than being read once at mount.
      final users = StreamController<OwnUser>();
      addTearDown(users.close);

      final client = MockClient();
      final clientState = MockClientState();
      when(() => client.state).thenReturn(clientState);
      when(() => clientState.currentUser).thenReturn(OwnUser(id: 'current-user'));
      when(() => clientState.currentUserStream).thenAnswer((_) => users.stream);

      await tester.pumpWidget(
        MaterialApp(
          home: StreamChat(
            client: client,
            configData: StreamChatConfigurationData(
              messageTranslation: const StreamMessageTranslationConfiguration(annotationEnabled: true),
            ),
            child: Scaffold(
              body: core.StreamMessageLayout(
                data: const core.StreamMessageLayoutData(),
                child: DefaultStreamMessageHeader(
                  props: StreamMessageHeaderProps(message: translated),
                ),
              ),
            ),
          ),
        ),
      );

      // No language yet, so there is no translation to annotate.
      expect(find.textContaining('Translated'), findsNothing);

      users.add(OwnUser(id: 'current-user', language: 'en'));
      await tester.pumpAndSettle();

      expect(find.text('Translated from Spanish ·'), findsOneWidget);
    });

    testWidgets('stays hidden for a user whose language is the source language', (tester) async {
      // The server echoes the message's own language back in `i18n`, so
      // `es_text` exists for a Spanish reader — but there is nothing to
      // toggle between.
      await pumpHeader(
        tester,
        message: translated,
        userLanguage: 'es',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('stays hidden for the source language even when its entry differs from the text', (tester) async {
      // Editing a message leaves the previously translated entries in place,
      // so the echoed `es_text` can drift from `message.text`. The languages
      // still match, so there is nothing to toggle between.
      final edited = translated.copyWith(text: 'Hola, mundo! (editado)');

      await pumpHeader(
        tester,
        message: edited,
        userLanguage: 'es',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });

    testWidgets('compares the source language case-insensitively', (tester) async {
      final message = translated.copyWith(
        i18n: const {
          'language': 'ES',
          'es_text': 'Hola, mundo!',
          'en_text': 'Hello, world!',
        },
      );

      await pumpHeader(
        tester,
        message: message,
        userLanguage: 'es',
        translationConfig: const StreamMessageTranslationConfiguration(annotationEnabled: true),
      );

      expect(find.textContaining('Translated'), findsNothing);
    });
  });

  group('StreamMessageText translated text', () {
    Future<void> pumpText(
      WidgetTester tester, {
      required Message message,
      String? userLanguage = 'en',
      StreamMessageTranslationConfiguration? translationConfig,
      bool showTranslatedText = true,
    }) {
      final currentUser = OwnUser(id: 'current-user', language: userLanguage);

      final client = MockClient();
      final clientState = MockClientState();
      when(() => client.state).thenReturn(clientState);
      when(() => clientState.currentUser).thenReturn(currentUser);
      when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(currentUser));

      return tester.pumpWidget(
        MaterialApp(
          home: StreamChat(
            client: client,
            configData: StreamChatConfigurationData(
              messageTranslation: translationConfig ?? const StreamMessageTranslationConfiguration(),
            ),
            child: Scaffold(
              body: StreamMessageText(
                message: message,
                showTranslatedText: showTranslatedText,
              ),
            ),
          ),
        ),
      );
    }

    final translated = Message(
      id: 'translated',
      text: 'Hola, mundo!',
      createdAt: DateTime(2026),
      user: User(id: 'other-user'),
      i18n: const {
        'language': 'es',
        'es_text': 'Hola, mundo!',
        'en_text': 'Hello, world!',
      },
    );

    testWidgets('shows the translation by default', (tester) async {
      await pumpText(tester, message: translated);

      expect(find.text('Hello, world!'), findsOneWidget);
    });

    testWidgets('shows the original text when showTranslatedText is false', (tester) async {
      await pumpText(tester, message: translated, showTranslatedText: false);

      expect(find.text('Hola, mundo!'), findsOneWidget);
    });

    testWidgets('shows the original text when translations are disabled', (tester) async {
      await pumpText(
        tester,
        message: translated,
        translationConfig: const StreamMessageTranslationConfiguration(enabled: false),
      );

      expect(find.text('Hola, mundo!'), findsOneWidget);
    });

    testWidgets('shows the original text when the user has no language', (tester) async {
      await pumpText(tester, message: translated, userLanguage: null);

      expect(find.text('Hola, mundo!'), findsOneWidget);
    });
  });

  group('StreamMessageHeaderProps copyWith', () {
    final message = Message(id: 'message', text: 'Hola', createdAt: DateTime(2026));

    test('carries the translation fields over unchanged', () {
      void onToggle() {}
      final props = StreamMessageHeaderProps(
        message: message,
        showTranslatedText: false,
        onToggleTranslatedText: onToggle,
      );

      final copy = props.copyWith();
      expect(copy.showTranslatedText, isFalse);
      expect(copy.onToggleTranslatedText, same(onToggle));
    });

    test('replaces the translation fields when given', () {
      void onToggle() {}
      final props = StreamMessageHeaderProps(message: message, showTranslatedText: false);

      final copy = props.copyWith(showTranslatedText: true, onToggleTranslatedText: onToggle);
      expect(copy.showTranslatedText, isTrue);
      expect(copy.onToggleTranslatedText, same(onToggle));
      expect(copy.message, same(message));
    });
  });
}
