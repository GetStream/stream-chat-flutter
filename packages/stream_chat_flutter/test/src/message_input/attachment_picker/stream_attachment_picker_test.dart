import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// Imported from src: StreamGalleryPicker is not exported.
import 'package:stream_chat_flutter/src/message_input/attachment_picker/options/stream_gallery_picker.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../composer_controller.dart';

void main() {
  group('tabbedAttachmentPickerBuilder', () {
    group('optionsBuilder', () {
      testWidgets(
        'should call optionsBuilder with default options',
        (tester) async {
          var builderCalled = false;
          int? defaultOptionsCount;

          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      optionsBuilder: (context, defaultOptions) {
                        builderCalled = true;
                        defaultOptionsCount = defaultOptions.length;
                        return defaultOptions;
                      },
                    ),
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(builderCalled, isTrue);
          expect(defaultOptionsCount, isNotNull);
          expect(defaultOptionsCount, greaterThan(0));
        },
      );

      testWidgets(
        'should allow filtering default options',
        (tester) async {
          int? defaultOptionsCount;

          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      optionsBuilder: (context, defaultOptions) {
                        defaultOptionsCount = defaultOptions.length;
                        return [defaultOptions.first];
                      },
                    ),
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          final picker = tester.widget<StreamTabbedAttachmentPicker>(
            find.byType(StreamTabbedAttachmentPicker),
          );

          expect(picker.options.length, equals(1));
          expect(picker.options.length, lessThan(defaultOptionsCount!));
        },
      );

      testWidgets(
        'should throw ArgumentError when wrong option types are provided',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      optionsBuilder: (context, defaultOptions) {
                        return [
                          SystemAttachmentPickerOption(
                            key: 'wrong',
                            icon: Icons.error,
                            title: 'Wrong',
                            supportedTypes: [AttachmentPickerType.images],
                            onTap: (context, controller) async {},
                          ),
                        ];
                      },
                    ),
                  );
                },
              ),
            ),
          );

          expect(tester.takeException(), isA<ArgumentError>());
        },
      );

      testWidgets(
        'should allow adding a custom option without a title',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      allowedTypes: [
                        ...AttachmentPickerType.values,
                        const _TestPickerType(),
                      ],
                      optionsBuilder: (context, defaultOptions) {
                        return [
                          ...defaultOptions,
                          TabbedAttachmentPickerOption(
                            key: 'untitled',
                            icon: Icons.pin_drop,
                            supportedTypes: const [_TestPickerType()],
                            optionViewBuilder: (context, controller) {
                              return const Text('Untitled option');
                            },
                          ),
                        ];
                      },
                    ),
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(tester.takeException(), isNull);
          expect(find.byIcon(Icons.pin_drop), findsOneWidget);
        },
      );
    });

    group('allowedTypes', () {
      testWidgets(
        'should filter options based on allowedTypes',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      allowedTypes: [AttachmentPickerType.images],
                    ),
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          final picker = tester.widget<StreamTabbedAttachmentPicker>(
            find.byType(StreamTabbedAttachmentPicker),
          );

          expect(
            picker.options.every(
              (option) => option.supportedTypes.contains(AttachmentPickerType.images),
            ),
            isTrue,
          );
        },
      );

      testWidgets(
        'should keep the gallery option when only images are allowed',
        (tester) async {
          final controller = mockComposerController();

          await _pumpTabbedPicker(
            tester,
            controller: controller,
            allowedTypes: [
              AttachmentPickerType.images,
              AttachmentPickerType.files,
            ],
          );

          final picker = tester.widget<StreamTabbedAttachmentPicker>(
            find.byType(StreamTabbedAttachmentPicker),
          );

          expect(picker.options.map((it) => it.key), contains('gallery-picker'));
        },
      );

      testWidgets(
        'should drop the options supporting none of the allowed types',
        (tester) async {
          final controller = mockComposerController();

          await _pumpTabbedPicker(
            tester,
            controller: controller,
            allowedTypes: [
              AttachmentPickerType.images,
              AttachmentPickerType.files,
            ],
          );

          final picker = tester.widget<StreamTabbedAttachmentPicker>(
            find.byType(StreamTabbedAttachmentPicker),
          );

          expect(
            picker.options.map((it) => it.key),
            isNot(contains('video-picker')),
          );
        },
      );

      testWidgets(
        'should load only images in the gallery when videos are not allowed',
        (tester) async {
          final controller = mockComposerController();

          await _pumpTabbedPicker(
            tester,
            controller: controller,
            allowedTypes: [
              AttachmentPickerType.images,
              AttachmentPickerType.files,
            ],
          );

          final gallery = tester.widget<StreamGalleryPicker>(
            find.byType(StreamGalleryPicker),
          );

          expect(gallery.mediaType, RequestType.image);
        },
      );

      testWidgets(
        'should load only videos in the gallery when images are not allowed',
        (tester) async {
          final controller = mockComposerController();

          await _pumpTabbedPicker(
            tester,
            controller: controller,
            allowedTypes: [
              AttachmentPickerType.videos,
              AttachmentPickerType.files,
            ],
          );

          final gallery = tester.widget<StreamGalleryPicker>(
            find.byType(StreamGalleryPicker),
          );

          expect(gallery.mediaType, RequestType.video);
        },
      );

      testWidgets(
        'should load images and videos in the gallery when both are allowed',
        (tester) async {
          final controller = mockComposerController();

          await _pumpTabbedPicker(
            tester,
            controller: controller,
            allowedTypes: [
              AttachmentPickerType.images,
              AttachmentPickerType.videos,
            ],
          );

          final gallery = tester.widget<StreamGalleryPicker>(
            find.byType(StreamGalleryPicker),
          );

          expect(gallery.mediaType, RequestType.common);
        },
      );

      testWidgets(
        'should keep a custom option declaring no supported type',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return SizedBox(
                    height: 400,
                    child: tabbedAttachmentPickerBuilder(
                      context: context,
                      controller: controller,
                      onAddAttachments: (_) async => true,
                      onPollCreated: (_) {},
                      onCommandSelected: (_) {},
                      allowedTypes: [AttachmentPickerType.images],
                      optionsBuilder: (context, defaultOptions) {
                        return [
                          ...defaultOptions,
                          TabbedAttachmentPickerOption(
                            key: 'untyped',
                            icon: Icons.pin_drop,
                            supportedTypes: const [],
                            optionViewBuilder: (context, controller) {
                              return const Text('Untyped option');
                            },
                          ),
                        ];
                      },
                    ),
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          final picker = tester.widget<StreamTabbedAttachmentPicker>(
            find.byType(StreamTabbedAttachmentPicker),
          );

          expect(picker.options.map((it) => it.key), contains('untyped'));
        },
      );
    });
  });

  group('systemAttachmentPickerBuilder', () {
    group('optionsBuilder', () {
      testWidgets(
        'should call optionsBuilder with default options',
        (tester) async {
          var builderCalled = false;

          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return systemAttachmentPickerBuilder(
                    context: context,
                    controller: controller,
                    onAddAttachments: (_) async => true,
                    onPollCreated: (_) {},
                    optionsBuilder: (context, defaultOptions) {
                      builderCalled = true;
                      return defaultOptions;
                    },
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(builderCalled, isTrue);
          expect(
            find.byType(StreamSystemAttachmentPicker),
            findsOneWidget,
          );
        },
      );

      testWidgets(
        'should allow adding custom system picker options',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return systemAttachmentPickerBuilder(
                    context: context,
                    controller: controller,
                    onAddAttachments: (_) async => true,
                    onPollCreated: (_) {},
                    optionsBuilder: (context, defaultOptions) {
                      return [
                        ...defaultOptions,
                        SystemAttachmentPickerOption(
                          key: 'custom-upload',
                          icon: Icons.cloud_upload,
                          title: 'Custom Upload',
                          supportedTypes: [AttachmentPickerType.files],
                          onTap: (context, controller) async {},
                        ),
                      ];
                    },
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.text('Custom Upload'), findsOneWidget);
        },
      );

      testWidgets(
        'should throw ArgumentError when wrong option types are provided',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return systemAttachmentPickerBuilder(
                    context: context,
                    controller: controller,
                    onAddAttachments: (_) async => true,
                    onPollCreated: (_) {},
                    optionsBuilder: (context, defaultOptions) {
                      return [
                        TabbedAttachmentPickerOption(
                          key: 'wrong',
                          icon: Icons.error,
                          title: 'Wrong',
                          supportedTypes: [AttachmentPickerType.images],
                          optionViewBuilder: (context, controller) {
                            return const Text('Wrong');
                          },
                        ),
                      ];
                    },
                  );
                },
              ),
            ),
          );

          expect(tester.takeException(), isA<ArgumentError>());
        },
      );
    });

    group('allowedTypes', () {
      testWidgets(
        'should filter options based on allowedTypes',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return systemAttachmentPickerBuilder(
                    context: context,
                    controller: controller,
                    onAddAttachments: (_) async => true,
                    onPollCreated: (_) {},
                    allowedTypes: [AttachmentPickerType.images],
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          final picker = tester.widget<StreamSystemAttachmentPicker>(
            find.byType(StreamSystemAttachmentPicker),
          );

          expect(
            picker.options.every(
              (option) => option.supportedTypes.contains(AttachmentPickerType.images),
            ),
            isTrue,
          );
        },
      );

      testWidgets(
        'should keep a custom option declaring no supported type',
        (tester) async {
          final controller = mockComposerController();

          await tester.pumpWidget(
            _wrapWithStreamChatApp(
              Builder(
                builder: (context) {
                  return systemAttachmentPickerBuilder(
                    context: context,
                    controller: controller,
                    onAddAttachments: (_) async => true,
                    onPollCreated: (_) {},
                    allowedTypes: [AttachmentPickerType.images],
                    optionsBuilder: (context, defaultOptions) {
                      return [
                        ...defaultOptions,
                        SystemAttachmentPickerOption(
                          key: 'untyped',
                          icon: Icons.cloud_upload,
                          title: 'Untyped Upload',
                          supportedTypes: const [],
                          onTap: (context, controller) async {},
                        ),
                      ];
                    },
                  );
                },
              ),
            ),
          );

          await tester.pumpAndSettle();

          expect(find.text('Untyped Upload'), findsOneWidget);
        },
      );
    });
  });
}

final class _TestPickerType extends CustomAttachmentPickerType {
  const _TestPickerType();
}

Future<void> _pumpTabbedPicker(
  WidgetTester tester, {
  required StreamMessageComposerController controller,
  required List<AttachmentPickerType> allowedTypes,
}) async {
  await tester.pumpWidget(
    _wrapWithStreamChatApp(
      Builder(
        builder: (context) {
          return SizedBox(
            height: 400,
            child: tabbedAttachmentPickerBuilder(
              context: context,
              controller: controller,
              onAddAttachments: (_) async => true,
              onPollCreated: (_) {},
              onCommandSelected: (_) {},
              allowedTypes: allowedTypes,
            ),
          );
        },
      ),
    ),
  );

  await tester.pumpAndSettle();
}

Widget _wrapWithStreamChatApp(
  Widget widget,
) {
  return MaterialApp(
    debugShowCheckedModeBanner: false,
    home: StreamChatTheme(
      data: StreamChatThemeData(),
      child: Builder(
        builder: (context) {
          return Scaffold(
            backgroundColor: context.streamColorScheme.backgroundApp,
            body: widget,
          );
        },
      ),
    ),
  );
}
