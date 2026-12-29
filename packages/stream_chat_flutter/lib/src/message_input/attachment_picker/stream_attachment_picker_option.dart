import 'package:collection/collection.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

/// Signature for building the view of a [TabbedAttachmentPickerOption].
///
/// The view is given the composer's `controller` to read and change the
/// message being written.
typedef AttachmentPickerOptionViewBuilder = Widget Function(
  BuildContext context,
  StreamMessageComposerController controller,
);

/// Signature for the tap handler of a [SystemAttachmentPickerOption].
///
/// The handler is given the composer's `controller` to read and change the
/// message being written.
typedef OnSystemAttachmentPickerOptionTap = Future<void> Function(
  BuildContext context,
  StreamMessageComposerController controller,
);

/// The message and permissions an [AttachmentPickerOption] is enabled for.
final class AttachmentPickerOptionEnabledDetails {
  /// Creates the details an [AttachmentPickerOption.isEnabled] check reads.
  const AttachmentPickerOptionEnabledDetails({
    required this.value,
    required this.capabilities,
  });

  /// The message being written.
  final MessageComposerValue value;

  /// The current user's permissions in the channel.
  final MessageComposerCapabilities capabilities;
}

/// Base class for attachment picker options.
abstract class AttachmentPickerOption {
  /// Creates a new instance of [AttachmentPickerOption].
  const AttachmentPickerOption({
    this.key,
    required this.supportedTypes,
    required this.icon,
    this.title,
    this.isEnabled = _defaultIsEnabled,
  });

  /// A key to identify the option.
  final String? key;

  /// The icon of the option.
  final IconData icon;

  /// The title of the option.
  final String? title;

  /// The supported types of the option.
  ///
  /// An option with no supported types is always enabled, whatever [isEnabled]
  /// returns.
  final Iterable<AttachmentPickerType> supportedTypes;

  /// Whether this option is enabled for the message being written.
  ///
  /// It is given the message and the current user's permissions in the
  /// channel. By default, every option is enabled.
  final bool Function(AttachmentPickerOptionEnabledDetails details) isEnabled;
  static bool _defaultIsEnabled(AttachmentPickerOptionEnabledDetails details) => true;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! AttachmentPickerOption) return false;
    if (runtimeType != other.runtimeType) return false;

    final areSupportedTypesEqual = const UnorderedIterableEquality().equals(
      supportedTypes,
      other.supportedTypes,
    );

    return key == other.key && areSupportedTypesEqual;
  }

  @override
  int get hashCode {
    final supportedTypesHash = const UnorderedIterableEquality().hash(
      supportedTypes,
    );

    return key.hashCode ^ supportedTypesHash;
  }
}

/// An attachment picker option that shows its own view in a picker tab.
///
/// The tabbed picker is used on Android and iOS unless
/// `useSystemAttachmentPicker` is true.
///
/// The view works on the composer's controller: it adds attachments with
/// [StreamMessageComposerController.addAttachments], or stages something of
/// its own, such as a location with
/// [StreamMessageComposerController.shareLocation]. To close the picker
/// afterwards, consider `Navigator.maybePop(context)`; the composer closes
/// the picker rather than leaving the page.
///
/// ```dart
/// TabbedAttachmentPickerOption(
///   key: 'location-picker',
///   icon: Icons.location_on,
///   supportedTypes: [const LocationPickerType()],
///   optionViewBuilder: (context, controller) => LocationPicker(
///     onLocationPicked: (location) {
///       Navigator.maybePop(context);
///       controller.shareLocation(location);
///     },
///   ),
/// )
/// ```
///
/// See also:
///
///  * [SystemAttachmentPickerOption], which opens one of the platform's own
///    pickers instead.
class TabbedAttachmentPickerOption extends AttachmentPickerOption {
  /// Creates a new instance of [TabbedAttachmentPickerOption].
  const TabbedAttachmentPickerOption({
    super.key,
    required super.supportedTypes,
    required super.icon,
    required this.optionViewBuilder,
    super.title,
    super.isEnabled,
  });

  /// The option view builder for custom UI.
  final AttachmentPickerOptionViewBuilder optionViewBuilder;
}

/// Attachment picker option that uses system integration
/// (file dialogs, camera, etc.).
///
/// Use this when you want to open system pickers or perform system actions.
class SystemAttachmentPickerOption extends AttachmentPickerOption {
  /// Creates a new instance of [SystemAttachmentPickerOption].
  const SystemAttachmentPickerOption({
    super.key,
    required super.supportedTypes,
    required super.icon,
    required this.title,
    required this.onTap,
    super.isEnabled,
  });

  @override
  final String title;

  /// The callback that is called when the option is tapped.
  final OnSystemAttachmentPickerOptionTap onTap;
}

/// The attachment picker types enabled for a composer's message.
extension AttachmentPickerOptionTypeX on StreamMessageComposerController {
  /// The picker types that the enabled `options` support.
  Set<AttachmentPickerType> filterEnabledTypes({
    required Iterable<AttachmentPickerOption> options,
  }) {
    final details = AttachmentPickerOptionEnabledDetails(
      value: value,
      capabilities: capabilities.value,
    );
    final enabledTypes = <AttachmentPickerType>{};
    for (final option in options) {
      if (option.isEnabled(details)) {
        enabledTypes.addAll(option.supportedTypes);
      }
    }
    return enabledTypes;
  }
}

/// {@template streamAttachmentPickerType}
/// A sealed class that represents different types of attachment which a picker
/// option can support.
/// {@endtemplate}
sealed class AttachmentPickerType {
  const AttachmentPickerType();

  /// The option will allow to pick images.
  static const images = ImagesPickerType();

  /// The option will allow to pick videos.
  static const videos = VideosPickerType();

  /// The option will allow to pick audios.
  static const audios = AudiosPickerType();

  /// The option will allow to pick files or documents.
  static const files = FilesPickerType();

  /// The option will allow to create a poll.
  static const poll = PollPickerType();

  /// The option will allow to pick commands.
  static const command = CommandPickerType();

  /// A list of all predefined attachment picker types.
  static const values = [images, videos, audios, files, poll, command];
}

/// A predefined attachment picker type that allows picking images.
final class ImagesPickerType extends AttachmentPickerType {
  /// Creates a new images picker type.
  const ImagesPickerType();
}

/// A predefined attachment picker type that allows picking videos.
final class VideosPickerType extends AttachmentPickerType {
  /// Creates a new videos picker type.
  const VideosPickerType();
}

/// A predefined attachment picker type that allows picking audios.
final class AudiosPickerType extends AttachmentPickerType {
  /// Creates a new audios picker type.
  const AudiosPickerType();
}

/// A predefined attachment picker type that allows picking files or documents.
final class FilesPickerType extends AttachmentPickerType {
  /// Creates a new files picker type.
  const FilesPickerType();
}

/// A predefined attachment picker type that allows creating polls.
final class PollPickerType extends AttachmentPickerType {
  /// Creates a new poll picker type.
  const PollPickerType();
}

/// A predefined attachment picker type that allows picking commands.
final class CommandPickerType extends AttachmentPickerType {
  /// Creates a new command picker type.
  const CommandPickerType();
}

/// A custom picker type that can be extended to support custom types of
/// attachments. This allows developers to create their own attachment picker
/// options for specialized content types.
///
/// Example:
/// ```dart
/// class DocumentPickerType extends CustomAttachmentPickerType {
///   const DocumentPickerType();
/// }
/// ```
abstract class CustomAttachmentPickerType extends AttachmentPickerType {
  /// Creates a new custom picker type.
  const CustomAttachmentPickerType();
}
