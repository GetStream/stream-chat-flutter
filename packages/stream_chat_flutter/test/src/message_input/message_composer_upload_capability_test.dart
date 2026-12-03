import 'dart:async';

import 'package:desktop_drop/desktop_drop.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:record/record.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_core_flutter/chat.dart' as core;

import '../fakes.dart';
import '../mocks.dart';

const _canUpload = [ChannelCapability.sendMessage, ChannelCapability.uploadFile];
const _cannotUpload = [ChannelCapability.sendMessage];
const _cannotUploadButCanSendPoll = [ChannelCapability.sendMessage, ChannelCapability.sendPoll];
final _giphy = Command(name: 'giphy', args: '[text]');

void main() {
  final originalRecordPlatform = RecordPlatform.instance;
  setUp(() => RecordPlatform.instance = FakeRecordPlatform());
  tearDown(() => RecordPlatform.instance = originalRecordPlatform);

  group('with the upload-file capability', () {
    testWidgets('shows the attachment button', (tester) async {
      await _pumpComposer(tester);

      expect(_attachmentButton, findsOneWidget);
    });

    testWidgets('shows voice recording', (tester) async {
      await _pumpComposer(tester);

      expect(_micButton, findsOneWidget);
    });

    testWidgets('accepts dropped files', (tester) async {
      final controller = await _pumpComposer(tester);

      await _dropFile(tester);

      expect(controller.value.attachments, hasLength(1));
    });

    testWidgets('copies dropped files before adding them', (tester) async {
      final fileStore = FakeFileStore();
      final controller = await _pumpComposer(tester, fileStore: fileStore);

      await _dropFile(tester);

      expect(fileStore.staged, [controller.value.attachments.single.id]);
    });

    testWidgets('accepts keyboard images', (tester) async {
      final controller = await _pumpComposer(tester);

      _insertImage(tester);
      await tester.pumpAndSettle();

      expect(controller.value.attachments, hasLength(1));
    });
  });

  group('without the upload-file capability', () {
    testWidgets('offers only the system picker options that upload nothing', (tester) async {
      await _pumpComposer(tester, ownCapabilities: _cannotUploadButCanSendPoll);

      expect(await _openSystemPicker(tester), {'poll-creator'});
    });

    testWidgets('offers only the tabbed picker tabs that upload nothing', (tester) async {
      CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
      addTearDown(() => CurrentPlatform.debugCurrentPlatformOverride = null);

      await _pumpComposer(
        tester,
        ownCapabilities: _cannotUploadButCanSendPoll,
        commands: [_giphy],
        useSystemAttachmentPicker: false,
      );

      expect(await _openTabbedPicker(tester), {'poll-creator', 'command-picker'});
    });

    testWidgets('hides the attachment button when the channel has no polls or commands', (tester) async {
      await _pumpComposer(tester, ownCapabilities: _cannotUpload);

      expect(_attachmentButton, findsNothing);
    });

    testWidgets('hides the attachment button when every allowed option uploads', (tester) async {
      await _pumpComposer(
        tester,
        ownCapabilities: _cannotUpload,
        allowedAttachmentPickerTypes: const [AttachmentPickerType.images, AttachmentPickerType.files],
      );

      expect(_attachmentButton, findsNothing);
    });

    testWidgets('hides voice recording', (tester) async {
      await _pumpComposer(tester, ownCapabilities: _cannotUpload);

      expect(_micButton, findsNothing);
    });

    testWidgets('does not accept dropped files', (tester) async {
      await _pumpComposer(tester, ownCapabilities: _cannotUpload);

      expect(_acceptsDroppedFiles(tester), isFalse);
    });

    testWidgets('ignores keyboard images', (tester) async {
      final controller = await _pumpComposer(tester, ownCapabilities: _cannotUpload);

      _insertImage(tester);
      await tester.pumpAndSettle();

      expect(controller.value.attachments, isEmpty);
    });
  });

  group('on a channel that is not created yet', () {
    testWidgets('shows the attachment button', (tester) async {
      await _pumpComposer(tester, ownCapabilities: const [], initialized: false);

      expect(_attachmentButton, findsOneWidget);
    });

    testWidgets('shows voice recording', (tester) async {
      await _pumpComposer(tester, ownCapabilities: const [], initialized: false);

      expect(_micButton, findsOneWidget);
    });

    testWidgets('accepts keyboard images', (tester) async {
      final controller = await _pumpComposer(tester, ownCapabilities: const [], initialized: false);

      _insertImage(tester);
      await tester.pumpAndSettle();

      expect(controller.value.attachments, hasLength(1));
    });

    testWidgets('does not offer polls', (tester) async {
      await _pumpComposer(tester, ownCapabilities: const [], initialized: false);

      expect(await _openSystemPicker(tester), isNot(contains('poll-creator')));
    });
  });

  group('once the upload-file capability is granted', () {
    testWidgets('shows voice recording', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(
        tester,
        ownCapabilities: _cannotUpload,
        ownCapabilitiesStream: capabilities.stream,
      );
      capabilities.add(_canUpload);
      await tester.pumpAndSettle();

      expect(_micButton, findsOneWidget);
    });

    testWidgets('shows the attachment button', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(
        tester,
        ownCapabilities: _cannotUpload,
        ownCapabilitiesStream: capabilities.stream,
      );
      capabilities.add(_canUpload);
      await tester.pumpAndSettle();

      expect(_attachmentButton, findsOneWidget);
    });
  });

  group('once the upload-file capability is revoked', () {
    testWidgets('hides voice recording', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(tester, ownCapabilitiesStream: capabilities.stream);
      capabilities.add(_cannotUpload);
      await tester.pumpAndSettle();

      expect(_micButton, findsNothing);
    });

    testWidgets('hides the attachment button when nothing is left to offer', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(tester, ownCapabilitiesStream: capabilities.stream);
      capabilities.add(_cannotUpload);
      await tester.pumpAndSettle();

      expect(_attachmentButton, findsNothing);
    });

    testWidgets('ignores keyboard images', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      final controller = await _pumpComposer(tester, ownCapabilitiesStream: capabilities.stream);
      capabilities.add(_cannotUpload);
      await tester.pumpAndSettle();

      _insertImage(tester);
      await tester.pumpAndSettle();

      expect(controller.value.attachments, isEmpty);
    });

    testWidgets('moves an open tabbed picker off a tab that uploads', (tester) async {
      CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
      addTearDown(() => CurrentPlatform.debugCurrentPlatformOverride = null);
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(
        tester,
        ownCapabilities: const [..._canUpload, ChannelCapability.sendPoll],
        ownCapabilitiesStream: capabilities.stream,
        useSystemAttachmentPicker: false,
        attachmentPickerOptionsBuilder: (context, defaultOptions) => [
          TabbedAttachmentPickerOption(
            key: 'upload-tab',
            icon: Icons.upload,
            supportedTypes: const [AttachmentPickerType.files],
            optionViewBuilder: (context, controller) => const Text('Upload tab'),
          ),
          ...defaultOptions.where((option) => option.key == 'poll-creator'),
        ],
      );
      await tester.tap(_attachmentButton);
      await tester.pumpAndSettle();
      expect(find.text('Upload tab'), findsOneWidget);

      capabilities.add(_cannotUploadButCanSendPoll);
      await tester.pumpAndSettle();

      expect(find.text('Upload tab'), findsNothing);
      expect(find.text('Create a poll and let everyone vote!'), findsOneWidget);
    });

    testWidgets('closes an open picker when nothing is left to offer', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);

      await _pumpComposer(tester, ownCapabilitiesStream: capabilities.stream);
      await tester.tap(_attachmentButton);
      await tester.pumpAndSettle();
      capabilities.add(_cannotUpload);
      await tester.pumpAndSettle();
      capabilities.add(_canUpload);
      await tester.pumpAndSettle();

      expect(find.byType(StreamSystemAttachmentPicker), findsNothing);
    });
  });

  testWidgets('leaves out the command tab when the channel has no commands', (tester) async {
    CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
    addTearDown(() => CurrentPlatform.debugCurrentPlatformOverride = null);

    await _pumpComposer(
      tester,
      ownCapabilities: _cannotUploadButCanSendPoll,
      useSystemAttachmentPicker: false,
    );

    expect(await _openTabbedPicker(tester), {'poll-creator'});
  });

  testWidgets('hides polls and commands too when attachments are disabled', (tester) async {
    await _pumpComposer(
      tester,
      ownCapabilities: const [..._canUpload, ChannelCapability.sendPoll],
      commands: [_giphy],
      enableAttachments: false,
    );

    expect(_attachmentButton, findsNothing);
  });

  testWidgets('does not accept dropped files when files are not an allowed type', (tester) async {
    await _pumpComposer(
      tester,
      allowedAttachmentPickerTypes: const [AttachmentPickerType.images],
    );

    expect(_acceptsDroppedFiles(tester), isFalse);
  });

  testWidgets('does not accept dropped files when attachments are disabled', (tester) async {
    await _pumpComposer(tester, enableAttachments: false);

    expect(_acceptsDroppedFiles(tester), isFalse);
  });

  group('polls and a staged location', () {
    final poll = Poll(
      name: 'Lunch?',
      options: const [
        PollOption(text: 'A'),
        PollOption(text: 'B'),
      ],
    );

    testWidgets('the poll creator sends the poll, and closes once it is sent', (tester) async {
      final controller = await _pumpPollCreator(tester);
      when(() => controller.channel.sendMessage(any())).thenAnswer((it) async {
        return SendMessageResponse()..message = it.positionalArguments.first as Message;
      });

      final closes = await _confirmPoll(tester, poll);

      expect(closes, isTrue);
      verify(() => controller.channel.sendMessage(any())).called(1);
    });

    testWidgets('a poll that failed in the channel closes the creator, as it can be retried there', (tester) async {
      final controller = await _pumpPollCreator(tester);
      when(() => controller.channel.sendMessage(any())).thenThrow(const StreamNetworkException(message: 'offline'));

      final closes = await _confirmPoll(tester, poll);

      expect(closes, isTrue);
    });

    testWidgets('a poll that could not be created keeps the creator open and shows an error', (tester) async {
      final controller = await _pumpPollCreator(tester);
      final client = controller.channel.client;
      when(() => client.createPoll(any())).thenAnswer((_) async => Result.failure(StateError('polls are down')));

      final closes = await _confirmPoll(tester, poll);
      await tester.pumpAndSettle();

      expect(closes, isFalse);
      expect(find.text('Something went wrong'), findsOneWidget);
    });

    testWidgets('a poll held back by slow mode keeps the creator open and says so', (tester) async {
      final capabilities = StreamController<List<ChannelCapability>>.broadcast();
      addTearDown(capabilities.close);
      final controller = await _pumpPollCreator(tester, ownCapabilitiesStream: capabilities.stream);
      // A wait of [seconds]; the channel's slow mode changes with it, which
      // is what makes the composer look at the wait again.
      void cooldown(int seconds) {
        final channel = controller.channel;
        when(() => channel.cooldown).thenReturn(seconds);
        when(channel.getRemainingCooldown).thenReturn(seconds);
        capabilities.add(_cannotUploadButCanSendPoll);
      }

      capabilities.add(_cannotUploadButCanSendPoll);
      cooldown(10);
      await tester.pump();

      await tester.pumpAndSettle();
      final before = find.textContaining('Slow mode').evaluate().length;

      final closes = await _confirmPoll(tester, poll);
      await tester.pumpAndSettle();

      expect(closes, isFalse);
      expect(find.textContaining('Slow mode').evaluate().length, before + 1);
      cooldown(0);
      await tester.pump();
    });

    testWidgets('the header shows the staged location, which can be removed', (tester) async {
      final controller = await _pumpComposer(tester);
      controller.shareLocation(const LocationCoordinate(latitude: 1, longitude: 2));
      await tester.pump();

      _removePreview(tester, find.text('Location'));
      await tester.pump();

      expect(controller.value.sharedLocation, isNull);
    });
  });
}

// Pumps a composer whose tabbed picker shows the poll creator, with polls
// created as they are asked for.
Future<StreamMessageComposerController> _pumpPollCreator(
  WidgetTester tester, {
  Stream<List<ChannelCapability>>? ownCapabilitiesStream,
}) async {
  CurrentPlatform.debugCurrentPlatformOverride = PlatformType.android;
  addTearDown(() => CurrentPlatform.debugCurrentPlatformOverride = null);
  registerFallbackValue(Poll(name: '', options: const []));
  registerFallbackValue(Message());
  final controller = await _pumpComposer(
    tester,
    ownCapabilities: _cannotUploadButCanSendPoll,
    ownCapabilitiesStream: ownCapabilitiesStream,
    useSystemAttachmentPicker: false,
  );
  final client = controller.channel.client;
  when(() => client.createPoll(any())).thenAnswer(
    (it) async => Result.success(PollResponse(duration: '1ms', poll: it.positionalArguments.first as Poll)),
  );
  await _openTabbedPicker(tester);
  return controller;
}

// Confirms [poll] in the open poll creator sheet, returning whether the sheet
// closes.
Future<bool> _confirmPoll(WidgetTester tester, Poll poll) async {
  await tester.pumpAndSettle();
  final sheet = tester.widget<StreamPollCreatorSheet>(find.byType(StreamPollCreatorSheet));
  return sheet.onCreate!(poll);
}

// Removes the composer preview showing [title], as its remove button does.
void _removePreview(WidgetTester tester, Finder title) {
  final preview = find.ancestor(of: title, matching: find.byType(core.StreamMessageComposerLinkPreviewAttachment));
  tester.widget<core.StreamMessageComposerLinkPreviewAttachment>(preview).props.onRemovePressed!();
}

// Pumps a composer on a mock channel and returns its controller.
Future<StreamMessageComposerController> _pumpComposer(
  WidgetTester tester, {
  List<ChannelCapability> ownCapabilities = _canUpload,
  Stream<List<ChannelCapability>>? ownCapabilitiesStream,
  List<AttachmentPickerType> allowedAttachmentPickerTypes = AttachmentPickerType.values,
  List<Command> commands = const [],
  bool enableAttachments = true,
  bool useSystemAttachmentPicker = true,
  AttachmentPickerOptionsBuilder? attachmentPickerOptionsBuilder,
  bool initialized = true,
  StreamMessageComposerFileStore? fileStore,
}) async {
  final client = MockClient();
  final clientState = MockClientState();
  final channel = switch (ownCapabilitiesStream) {
    final stream? => _ChannelWithCapabilitiesStream(ownCapabilities: ownCapabilities, capabilitiesStream: stream),
    _ => MockChannel(ownCapabilities: ownCapabilities),
  };
  final channelState = MockChannelState();
  final member = Member(
    userId: 'user-id',
    user: User(id: 'user-id'),
  );

  when(() => client.state).thenReturn(clientState);
  when(() => clientState.currentUser).thenReturn(OwnUser(id: 'user-id'));
  when(() => clientState.currentUserStream).thenAnswer((_) => Stream.value(OwnUser(id: 'user-id')));
  when(() => client.appSettings).thenReturn(
    const AppSettings(
      name: 'test',
      fileUploadConfig: UploadConfig(),
      imageUploadConfig: UploadConfig(),
      autoTranslationEnabled: false,
      asyncUrlEnrichEnabled: false,
    ),
  );
  when(() => channel.state).thenReturn(initialized ? channelState : null);
  when(() => channel.client).thenReturn(client);
  if (initialized) {
    when(() => channel.config).thenReturn(ChannelConfig(polls: true, commands: commands));
  } else {
    when(() => channel.config).thenThrow(StateError('Channel has not been initialized'));
  }
  when(() => channel.lastMessageAt).thenReturn(DateTime.parse('2020-06-22 12:00:00'));
  when(() => channel.custom).thenReturn({'name': 'test'});
  when(() => channel.customStream).thenAnswer((_) => Stream.value({'name': 'test'}));
  when(() => channelState.members).thenReturn([member]);
  when(() => channelState.membersStream).thenAnswer((_) => Stream.value([member]));
  when(() => channelState.messages).thenReturn([]);
  when(() => channelState.messagesStream).thenAnswer((_) => Stream.value([]));
  when(() => channelState.draft).thenReturn(null);
  when(() => channelState.draftStream).thenAnswer((_) => Stream.value(null));
  // As the client does, a change of capabilities is a change of the state.
  if (channel is _ChannelWithCapabilitiesStream) {
    when(() => channelState.channelStateStream).thenAnswer(
      (_) => channel.ownCapabilitiesStream.map((_) => const ChannelState()),
    );
  }

  final controller = StreamMessageComposerController(
    channel: channel,
    config: StreamMessageComposerConfig(fileStore: fileStore),
  );
  addTearDown(controller.dispose);

  await tester.pumpWidget(
    MaterialApp(
      home: StreamChat(
        client: client,
        child: StreamChannel(
          channel: channel,
          child: Scaffold(
            body: StreamMessageComposer(
              controller: controller,
              allowedAttachmentPickerTypes: allowedAttachmentPickerTypes,
              enableAttachments: enableAttachments,
              useSystemAttachmentPicker: useSystemAttachmentPicker,
              attachmentPickerOptionsBuilder: attachmentPickerOptionsBuilder,
            ),
          ),
        ),
      ),
    ),
  );

  await tester.pumpAndSettle();
  return controller;
}

final _attachmentButton = find.descendant(
  of: find.byType(DefaultStreamMessageComposerLeading),
  matching: find.byType(StreamButton),
);

final _micButton = find.byKey(const ValueKey('microphone_key'));

bool _acceptsDroppedFiles(WidgetTester tester) => tester.widget<DropTarget>(find.byType(DropTarget)).enable;

Future<void> _dropFile(WidgetTester tester) async {
  tester.widget<DropTarget>(find.byType(DropTarget)).onDragDone!(
    DropDoneDetails(
      files: [DropItemFile.fromData(Uint8List(100), path: '/tmp/doc.pdf', name: 'doc.pdf')],
      localPosition: Offset.zero,
      globalPosition: Offset.zero,
    ),
  );
  await tester.pumpAndSettle();
}

Future<Set<String?>> _openSystemPicker(WidgetTester tester) async {
  await tester.tap(_attachmentButton);
  await tester.pumpAndSettle();

  final picker = tester.widget<StreamSystemAttachmentPicker>(find.byType(StreamSystemAttachmentPicker));
  return {...picker.options.map((it) => it.key)};
}

Future<Set<String?>> _openTabbedPicker(WidgetTester tester) async {
  await tester.tap(_attachmentButton);
  await tester.pumpAndSettle();

  final picker = tester.widget<StreamTabbedAttachmentPicker>(find.byType(StreamTabbedAttachmentPicker));
  return {...picker.options.map((it) => it.key)};
}

void _insertImage(WidgetTester tester) {
  tester
      .state<EditableTextState>(find.byType(EditableText))
      .insertContent(
        KeyboardInsertedContent(mimeType: 'image/gif', uri: 'content://keyboard/cat.gif', data: Uint8List(100)),
      );
}

// A channel whose capabilities follow [capabilitiesStream], as a real
// channel's do.
class _ChannelWithCapabilitiesStream extends MockChannel {
  _ChannelWithCapabilitiesStream({
    required super.ownCapabilities,
    required Stream<List<ChannelCapability>> capabilitiesStream,
  }) : _capabilities = ownCapabilities {
    _stream = capabilitiesStream.map((capabilities) => _capabilities = capabilities).asBroadcastStream();
  }

  List<ChannelCapability> _capabilities;
  late final Stream<List<ChannelCapability>> _stream;

  @override
  List<ChannelCapability> get ownCapabilities => _capabilities;

  @override
  Stream<List<ChannelCapability>> get ownCapabilitiesStream => _stream;
}
