import 'dart:async';

import 'package:collection/collection.dart';
import 'package:file_picker/file_picker.dart' show FileType;
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:stream_core/stream_core.dart' show runSafely;

import '../../../stream_chat_flutter.dart';
import '../../misc/empty_widget.dart';
import 'options/options.dart';

/// {@template streamAttachmentPickerOptionsBuilder}
/// Signature for a function that creates a list of [AttachmentPickerOption]s
/// to be used in the attachment picker.
///
/// The function receives the [BuildContext] and a list of [defaultOptions]
/// that can be modified or extended.
/// {@endtemplate}
typedef AttachmentPickerOptionsBuilder<T extends AttachmentPickerOption> =
    List<T> Function(BuildContext context, List<T> defaultOptions);

/// Inline widget for the system attachment picker interface.
///
/// Shows a list of options that launch native platform dialogs.
/// What is picked is added to the composer's [controller] right away.
class StreamSystemAttachmentPicker extends StatelessWidget {
  /// Creates a new instance of [StreamSystemAttachmentPicker].
  const StreamSystemAttachmentPicker({
    super.key,
    required this.options,
    required this.controller,
  });

  /// The list of options.
  final Set<SystemAttachmentPickerOption> options;

  /// The composer the picked attachments are added to.
  final StreamMessageComposerController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([controller, controller.capabilities]),
      builder: (context, child) {
        final spacing = context.streamSpacing;
        final enabledTypes = controller.filterEnabledTypes(options: options);

        final firstEnabledOption = options.firstWhereOrNull(
          (option) => enabledTypes.any(option.supportedTypes.contains),
        );

        return ListView(
          shrinkWrap: true,
          padding: .symmetric(vertical: spacing.sm, horizontal: spacing.xxs),
          children: [
            ...options.map(
              (option) {
                final supported = option.supportedTypes;
                final isEnabled = enabledTypes.any(supported.contains);

                return StreamListTile(
                  enabled: isEnabled,
                  autofocus: option == firstEnabledOption,
                  leading: Icon(option.icon),
                  title: Text(option.title),
                  onTap: () => option.onTap(context, controller),
                );
              },
            ),
          ],
        );
      },
    );
  }
}

// The height of the attachment picker when using the tabbed interface.
const _kTabbedAttachmentPickerHeight = 260.0;

// The height of the attachment picker when using the tabbed interface on
// compact-height screens.
const _kCompactTabbedAttachmentPickerHeight = 158.0;

// Screens shorter than this have a compact height, such as a phone in landscape.
const _kCompactHeightBreakpoint = 480.0;

/// Inline widget for the tabbed attachment picker interface.
///
/// Displays a tabbed interface with horizontal tabs for different attachment
/// types (gallery, camera, files, etc.). Each tab shows a specialized
/// interface for selecting that type of attachment.
///
/// What is picked is added to the composer's [controller] right away, rather
/// than returned when the picker closes.
class StreamTabbedAttachmentPicker extends StatefulWidget {
  /// Creates a new instance of [StreamTabbedAttachmentPicker].
  const StreamTabbedAttachmentPicker({
    super.key,
    required this.options,
    required this.controller,
    this.initialOption,
  });

  /// The list of options.
  final Set<TabbedAttachmentPickerOption> options;

  /// The option selected when the picker opens.
  ///
  /// Ignored when it isn't one of the [options]; the first enabled option is
  /// selected instead.
  final TabbedAttachmentPickerOption? initialOption;

  /// The composer the picked attachments are added to.
  final StreamMessageComposerController controller;

  @override
  State<StreamTabbedAttachmentPicker> createState() => _StreamTabbedAttachmentPickerState();
}

class _StreamTabbedAttachmentPickerState extends State<StreamTabbedAttachmentPicker> {
  late var _currentOption = _calculateInitialOption();
  TabbedAttachmentPickerOption _calculateInitialOption() {
    final options = widget.options;
    if (widget.initialOption case final option? when options.contains(option)) return option;

    final enabledTypes = widget.controller.filterEnabledTypes(options: options);

    if (enabledTypes.isEmpty) return options.first;

    return options.firstWhere(
      (it) => enabledTypes.any(it.supportedTypes.contains),
    );
  }

  @override
  void didUpdateWidget(StreamTabbedAttachmentPicker oldWidget) {
    super.didUpdateWidget(oldWidget);

    // The selected option can disappear from the options, for example when
    // the user loses a permission while the picker is open.
    if (widget.options.isEmpty || widget.options.contains(_currentOption)) return;
    _currentOption = _calculateInitialOption();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.options.isEmpty) return const Empty();

    return ValueListenableBuilder<MessageComposerValue>(
      valueListenable: widget.controller,
      builder: (context, value, _) {
        final pickerHeight = switch (MediaQuery.sizeOf(context)) {
          Size(height: < _kCompactHeightBreakpoint) => _kCompactTabbedAttachmentPickerHeight,
          _ => _kTabbedAttachmentPickerHeight,
        };

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _TabbedAttachmentPickerOptions(
              controller: widget.controller,
              options: widget.options,
              currentOption: _currentOption,
              onOptionSelected: (option) async {
                setState(() => _currentOption = option);
              },
            ),
            Semantics(
              role: SemanticsRole.tabPanel,
              child: SizedBox(
                height: pickerHeight,
                child: _currentOption.optionViewBuilder(
                  context,
                  widget.controller,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _TabbedAttachmentPickerOptions extends StatelessWidget {
  const _TabbedAttachmentPickerOptions({
    required this.options,
    required this.currentOption,
    required this.controller,
    this.onOptionSelected,
  });

  final Iterable<TabbedAttachmentPickerOption> options;
  final TabbedAttachmentPickerOption currentOption;
  final StreamMessageComposerController controller;
  final ValueSetter<TabbedAttachmentPickerOption>? onOptionSelected;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final localizations = MaterialLocalizations.of(context);
    final optionsList = options.toList();

    return ListenableBuilder(
      listenable: Listenable.merge([controller, controller.capabilities]),
      builder: (context, _) {
        final enabledTypes = controller.filterEnabledTypes(options: optionsList);

        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsets.symmetric(horizontal: spacing.md, vertical: spacing.sm),
          child: Semantics(
            container: true,
            explicitChildNodes: true,
            role: SemanticsRole.tabBar,
            child: Row(
              spacing: spacing.xxxs,
              children: [
                ...options.mapIndexed(
                  (index, option) {
                    final supported = option.supportedTypes;
                    // An option with no supportedTypes is always enabled.
                    final isEnabled = supported.isEmpty || enabledTypes.any(supported.contains);
                    final isSelected = option == currentOption;

                    final onPressed = switch (isEnabled) {
                      true => () => onOptionSelected?.call(option),
                      _ => null,
                    };

                    Widget button = StreamButton.icon(
                      style: StreamButtonStyle.secondary,
                      type: StreamButtonType.ghost,
                      size: StreamButtonSize.large,
                      onPressed: onPressed,
                      isSelected: isSelected,
                      autofocus: isSelected,
                      icon: Icon(option.icon),
                    );

                    // Only show a tooltip if the option provides a title.
                    if (option.title case final title?) {
                      button = Tooltip(
                        message: title,
                        excludeFromSemantics: true,
                        child: button,
                      );
                    }

                    return MergeSemantics(
                      child: Semantics(
                        label: option.title,
                        selected: isSelected,
                        role: SemanticsRole.tab,
                        child: Stack(
                          children: [
                            button,
                            Semantics(
                              label: localizations.tabLabel(
                                tabIndex: index + 1,
                                tabCount: optionsList.length,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Signature used by [EndOfFrameCallbackWidget.errorBuilder] to build a
/// replacement widget when [EndOfFrameCallbackWidget.onEndOfFrame] throws.
typedef EndOfFrameCallbackErrorWidgetBuilder =
    Widget Function(
      BuildContext context,
      Object error,
      StackTrace? stackTrace,
    );

/// Signature for callbacks invoked by [EndOfFrameCallbackWidget] once the
/// first frame has been rendered.
typedef EndOfFrameCallback = FutureOr<void> Function(BuildContext context);

/// A widget that invokes [onEndOfFrame] once after the first frame has been
/// rendered.
class EndOfFrameCallbackWidget extends StatefulWidget {
  /// Creates a new instance of [EndOfFrameCallbackWidget].
  const EndOfFrameCallbackWidget({
    super.key,
    required this.onEndOfFrame,
    this.child,
    this.errorBuilder,
  });

  /// The widget below this widget in the tree.
  final Widget? child;

  /// Called once after the first frame has been rendered.
  final EndOfFrameCallback onEndOfFrame;

  /// Called to build a replacement widget when [onEndOfFrame] throws.
  ///
  /// If null, [child] is shown when [onEndOfFrame] throws and the error is
  /// forwarded to [FlutterError.reportError] so it remains visible in the
  /// console and to any error handlers registered by the host app (e.g.
  /// Crashlytics, Sentry).
  final EndOfFrameCallbackErrorWidgetBuilder? errorBuilder;

  @override
  State<EndOfFrameCallbackWidget> createState() => _EndOfFrameCallbackWidgetState();
}

class _EndOfFrameCallbackWidgetState extends State<EndOfFrameCallbackWidget> {
  Object? _error;
  StackTrace? _stackTrace;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.endOfFrame.then((_) async {
      if (!mounted) return;
      try {
        await widget.onEndOfFrame(context);
      } catch (error, stackTrace) {
        if (!mounted) return;
        // When no errorBuilder is provided we fall back to [child], so the
        // error is otherwise invisible. Forward it through Flutter's error
        // plumbing once so host apps (Crashlytics / Sentry / console) still
        // see it. When an errorBuilder is provided, caller owns presentation.
        if (widget.errorBuilder == null) {
          FlutterError.reportError(
            FlutterErrorDetails(
              exception: error,
              stack: stackTrace,
              library: 'stream_chat_flutter',
              context: ErrorDescription('EndOfFrameCallbackWidget.onEndOfFrame threw; falling back to child'),
            ),
          );
        }
        setState(() {
          _error = error;
          _stackTrace = stackTrace;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_error case final error?) {
      if (widget.errorBuilder case final errorBuilder?) {
        return errorBuilder(context, error, _stackTrace);
      }
    }
    return widget.child ?? const Empty();
  }
}

/// A widget that will be shown in the attachment picker.
/// It can be used to show a custom view for each attachment picker option.
class OptionDrawer extends StatelessWidget {
  /// Creates a widget that will be shown in the attachment picker.
  const OptionDrawer({
    super.key,
    required this.child,
    this.margin,
  });

  /// The widget below this widget in the tree.
  final Widget child;

  /// The margin of the options card.
  final EdgeInsetsGeometry? margin;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;
    final effectiveMargin = margin ?? .symmetric(horizontal: spacing.md, vertical: spacing.xxxl);

    return Container(
      margin: effectiveMargin,
      child: child,
    );
  }
}

/// A command was picked that cannot run with the message being written.
///
/// See also:
///
///  * [StreamMessageComposerController.validateCommand], which gives the
///    [reason].
final class CommandUnavailableError implements Exception {
  /// Creates an error for a command refused because of [reason].
  const CommandUnavailableError(this.reason);

  /// Why the command cannot run.
  final CommandBlockedReason reason;

  @override
  String toString() => 'CommandUnavailableError: $reason';
}

/// Builds a tabbed attachment picker with custom interfaces for different
/// attachment types.
///
/// Shows horizontal tabs for gallery, files, camera, video, and polls. Each
/// tab displays a specialized interface for selecting that type of
/// attachment. Tabs get enabled or disabled based on what you've already
/// selected.
///
/// What is picked is added to the composer's [controller] right away.
///
/// The [onError] callback is invoked when an error occurs during attachment
/// selection (e.g., file too large or attachment limit reached), and with a
/// [CommandUnavailableError] when a command that cannot run is picked.
/// [onPollNotSent] is called with the result of a poll that did not reach
/// the channel, while its creator stays open; without it, a failure goes to
/// [onError].
///
Widget tabbedAttachmentPickerBuilder({
  required BuildContext context,
  required StreamMessageComposerController controller,
  GalleryPickerConfig? galleryPickerConfig,
  List<AttachmentPickerType> allowedTypes = AttachmentPickerType.values,
  AttachmentPickerOptionsBuilder? optionsBuilder,
  ErrorListener? onError,
  ValueSetter<MessageComposerSendResult>? onPollNotSent,
}) {
  final defaultOptions = <TabbedAttachmentPickerOption>[
    TabbedAttachmentPickerOption(
      key: 'gallery-picker',
      icon: context.streamIcons.image,
      title: context.translations.photosAndVideosLabel,
      supportedTypes: StreamGalleryPicker.supportedTypes,
      optionViewBuilder: (context, controller) {
        final attachment = controller.value.attachments;
        final selectedIds = attachment.map((it) => it.id);
        final galleryTypes = StreamGalleryPicker.supportedTypes.where(allowedTypes.contains);

        return StreamGalleryPicker(
          config: galleryPickerConfig,
          mediaType: galleryTypes.toRequestType(),
          selectedMediaItems: selectedIds,
          onMediaItemSelected: (media) async {
            if (selectedIds.contains(media.id)) {
              return controller.removeAssetAttachment(media);
            }
            _report(await controller.addAssetAttachment(media), onError);
          },
        );
      },
    ),
    TabbedAttachmentPickerOption(
      key: 'image-picker',
      icon: context.streamIcons.camera,
      title: context.translations.photoFromCameraLabel,
      supportedTypes: [AttachmentPickerType.images],
      optionViewBuilder: (context, controller) => StreamImagePicker(
        onImagePicked: (image) async {
          _report(await _addPicked(controller, image), onError);
        },
      ),
    ),
    TabbedAttachmentPickerOption(
      key: 'video-picker',
      icon: context.streamIcons.video,
      title: context.translations.videoFromCameraLabel,
      supportedTypes: [AttachmentPickerType.videos],
      optionViewBuilder: (context, controller) => StreamVideoPicker(
        onVideoPicked: (video) async {
          _report(await _addPicked(controller, video), onError);
        },
      ),
    ),
    TabbedAttachmentPickerOption(
      key: 'file-picker',
      icon: context.streamIcons.file,
      title: context.translations.uploadAFileLabel,
      supportedTypes: [AttachmentPickerType.files],
      optionViewBuilder: (context, controller) {
        final validator = controller.resolveAttachmentValidator();
        final fileConfig = validator.fileUploadConfig;
        final extensions = _filePickerExtensions(fileConfig);
        final type = extensions == null ? FileType.any : FileType.custom;

        return StreamFilePicker(
          type: type,
          allowedExtensions: extensions,
          onFilePicked: (file) async {
            _report(await _addPicked(controller, file), onError);
          },
        );
      },
    ),
    TabbedAttachmentPickerOption(
      key: 'poll-creator',
      icon: context.streamIcons.poll,
      title: context.translations.createPollLabel(isNew: true),
      supportedTypes: [AttachmentPickerType.poll],
      optionViewBuilder: (context, controller) => StreamPollCreator(
        config: controller.config.pollConfig,
        onCreate: (poll) => _sendPoll(
          controller,
          poll,
          onError: onError,
          onNotSent: onPollNotSent,
        ),
        onPollCreated: (poll) {
          if (poll != null) Navigator.maybePop(context).ignore();
        },
      ),
    ),
    TabbedAttachmentPickerOption(
      key: 'command-picker',
      icon: context.streamIcons.command,
      title: context.translations.instantCommandsLabel,
      supportedTypes: [AttachmentPickerType.command],
      optionViewBuilder: (context, controller) => StreamCommandPicker(
        commandValidator: controller.validateCommand,
        onCommandSelected: (command) {
          if (controller.validateCommand(command) case final reason?) {
            final error = CommandUnavailableError(reason);
            return onError?.call(error, StackTrace.current);
          }

          controller.setCommand(command);
          Navigator.maybePop(context);
        },
      ),
    ),
  ];

  final allOptions = switch (optionsBuilder) {
    final builder? => builder(context, defaultOptions),
    _ => defaultOptions,
  };

  final validOptions = allOptions.whereType<TabbedAttachmentPickerOption>();

  if (validOptions.length < allOptions.length) {
    throw ArgumentError(
      'custom options must be of type TabbedAttachmentPickerOption when using '
      'the tabbed attachment picker (default on mobile).',
    );
  }

  return StreamTabbedAttachmentPicker(
    controller: controller,
    options: {
      ...validOptions.where(
        (option) => option.supportedTypes.isAllowedBy(allowedTypes),
      ),
    },
  );
}

/// Builds a system attachment picker that opens native platform dialogs.
///
/// Shows a simple list of options that immediately launch your device's
/// built-in file browser, camera app, or other native tools instead of
/// custom interfaces.
///
/// What is picked is added to the composer's [controller] right away.
///
/// The [onError] callback is invoked when an error occurs during attachment
/// selection. [onPollNotSent] is called as in [tabbedAttachmentPickerBuilder].
Widget systemAttachmentPickerBuilder({
  required BuildContext context,
  required StreamMessageComposerController controller,
  List<AttachmentPickerType> allowedTypes = AttachmentPickerType.values,
  AttachmentPickerOptionsBuilder? optionsBuilder,
  ErrorListener? onError,
  ValueSetter<MessageComposerSendResult>? onPollNotSent,
}) {
  Future<void> pickSystemFile(
    StreamMessageComposerController controller,
    FileType type, {
    List<String>? allowedExtensions,
  }) async {
    final picked = await runSafely(
      () => StreamAttachmentHandler.instance.pickFile(
        type: type,
        allowedExtensions: allowedExtensions,
      ),
    );
    final added = await picked.flatMapAsync((it) => _addPicked(controller, it));
    _report(added, onError);
  }

  final defaultOptions = <SystemAttachmentPickerOption>[
    SystemAttachmentPickerOption(
      key: 'image-picker',
      supportedTypes: [AttachmentPickerType.images],
      icon: context.streamIcons.image,
      title: context.translations.uploadAPhotoLabel,
      onTap: (context, controller) async {
        await pickSystemFile(controller, FileType.image);
      },
    ),
    SystemAttachmentPickerOption(
      key: 'video-picker',
      supportedTypes: [AttachmentPickerType.videos],
      icon: context.streamIcons.video,
      title: context.translations.uploadAVideoLabel,
      onTap: (context, controller) async {
        await pickSystemFile(controller, FileType.video);
      },
    ),
    SystemAttachmentPickerOption(
      key: 'file-picker',
      supportedTypes: [AttachmentPickerType.files],
      icon: context.streamIcons.file,
      title: context.translations.uploadAFileLabel,
      onTap: (context, controller) async {
        final validator = controller.resolveAttachmentValidator();
        final fileConfig = validator.fileUploadConfig;
        final extensions = _filePickerExtensions(fileConfig);
        final type = extensions == null ? FileType.any : FileType.custom;

        await pickSystemFile(controller, type, allowedExtensions: extensions);
      },
    ),
    SystemAttachmentPickerOption(
      key: 'poll-creator',
      supportedTypes: [AttachmentPickerType.poll],
      icon: context.streamIcons.poll,
      title: context.translations.createPollLabel(isNew: true),
      onTap: (context, controller) async {
        final poll = await showStreamPollCreatorSheet(
          context: context,
          config: controller.config.pollConfig,
          onCreate: (poll) => _sendPoll(
            controller,
            poll,
            onError: onError,
            onNotSent: onPollNotSent,
          ),
        );

        if (poll == null || !context.mounted) return;
        Navigator.maybePop(context).ignore();
      },
    ),
  ];

  final allOptions = switch (optionsBuilder) {
    final builder? => builder(context, defaultOptions),
    _ => defaultOptions,
  };

  final validOptions = allOptions.whereType<SystemAttachmentPickerOption>();

  if (validOptions.length < allOptions.length) {
    throw ArgumentError(
      'custom options must be of type SystemAttachmentPickerOption when using '
      'the system attachment picker (enabled explicitly or on web/desktop).',
    );
  }

  return StreamSystemAttachmentPicker(
    controller: controller,
    options: {
      ...validOptions.where(
        (option) => option.supportedTypes.isAllowedBy(allowedTypes),
      ),
    },
  );
}

// Sends [poll] through [controller], and says whether the poll creator
// closes: it does once the poll is in the channel. Otherwise it stays open,
// and the result goes to [onNotSent], or a failure to [onError].
Future<bool> _sendPoll(
  StreamMessageComposerController controller,
  Poll poll, {
  ErrorListener? onError,
  ValueSetter<MessageComposerSendResult>? onNotSent,
}) async {
  final result = await controller.sendPoll(poll);
  if (result case SendSucceeded() || SendFailedButQueued()) return true;
  if (onNotSent != null) {
    onNotSent(result);
  } else if (result case SendFailed(:final error, :final stackTrace)) {
    onError?.call(error, stackTrace);
  }
  return false;
}

extension _AttachmentPickerTypesX on Iterable<AttachmentPickerType> {
  // Whether these types pass the allowedTypes filter.
  //
  // An option can declare no supported type at all, in which case there is
  // nothing to gate and it always passes.
  bool isAllowedBy(List<AttachmentPickerType> allowedTypes) {
    if (isEmpty) return true;
    return any(allowedTypes.contains);
  }

  // Converts these picker types to the equivalent media RequestType.
  //
  // Types without media, such as files and polls, are ignored.
  RequestType toRequestType() {
    final mediaTypes = <RequestType>[];
    for (final type in this) {
      final mediaType = switch (type) {
        ImagesPickerType() => RequestType.image,
        VideosPickerType() => RequestType.video,
        AudiosPickerType() => RequestType.audio,
        _ => null,
      };

      if (mediaType != null) mediaTypes.add(mediaType);
    }

    return RequestType.fromTypes(mediaTypes);
  }
}

// The extensions [config] allows, in the format file pickers expect (`pdf` for
// `.pdf`), or `null` when every extension is allowed.
//
// Compound entries like `.tar.gz` are left out: validation only compares a
// file's last extension, so no file can match them.
List<String>? _filePickerExtensions(UploadConfig config) {
  final extensions = <String>[];
  for (final entry in config.allowedFileExtensions) {
    final extension = entry.startsWith('.') ? entry.substring(1) : entry;
    if (extension.isEmpty || extension.contains('.')) continue;

    extensions.add(extension.toLowerCase());
  }

  return extensions.isEmpty ? null : extensions;
}

// Adds the [attachment] a picker picked, if any. Fails with the error that
// refuses it.
Future<Result<void>> _addPicked(
  StreamMessageComposerController controller,
  Attachment? attachment,
) {
  return runSafely(() async {
    if (attachment == null) return;
    final result = await controller.addAttachment(attachment);
    if (result.rejected.firstOrNull case final rejected?) throw rejected.reason;
  });
}

// Passes the error [result] failed with, if any, to [onError].
void _report(Result<void> result, ErrorListener? onError) {
  result.onFailure((error, stackTrace) {
    onError?.call(error, stackTrace ?? StackTrace.current);
  });
}
