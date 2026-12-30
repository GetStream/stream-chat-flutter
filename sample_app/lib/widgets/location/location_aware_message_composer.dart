import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../../config/sample_app_config.dart';
import 'location_picker_option.dart';

/// Builds the composer, adding the location picker when location sharing is
/// available on the surrounding channel.
///
/// Registered as the `messageComposer` component builder rather than passed to a
/// composer directly, because [StreamChannelPage] and [StreamThreadPage] own
/// their composers and expose no parameters for them. Going through the
/// component factory reaches them anyway.
Widget locationAwareMessageComposer(BuildContext context, StreamMessageComposerProps props) {
  // Null when a composer is built outside a channel; the factory is global, so
  // this builder must tolerate that rather than assume a channel ancestor.
  final channel = StreamChannel.maybeOf(context)?.channel;

  final locationEnabled =
      channel != null &&
      channel.state != null &&
      context.sampleAppConfig.enableLocationSharing &&
      channel.config?.sharedLocations == true &&
      channel.canShareLocation;

  if (!locationEnabled) return DefaultStreamMessageComposer(props: props);

  return DefaultStreamMessageComposer(
    props: props.copyWith(
      // Appended to what the caller already allowed rather than replacing it,
      // so an upstream narrowing of the picker types still holds. The filter
      // keeps the list free of duplicates if location was already allowed.
      allowedAttachmentPickerTypes: [
        ...props.allowedAttachmentPickerTypes.where((it) => it != const LocationPickerType()),
        const LocationPickerType(),
      ],
      attachmentPickerOptionsBuilder: (context, defaultOptions) => [
        // The caller's builder runs first so its options survive too.
        ...(props.attachmentPickerOptionsBuilder?.call(context, defaultOptions) ?? defaultOptions),
        TabbedAttachmentPickerOption(
          key: 'location-picker',
          title: 'Location',
          icon: context.streamIcons.location,
          supportedTypes: [const LocationPickerType()],
          optionViewBuilder: (context, controller) => LocationPicker(
            onLocationPicked: (locationResult) {
              if (locationResult == null) return;

              // Closes the picker; the composer keeps the page.
              Navigator.maybePop(context);
              controller.shareLocation(locationResult.coordinates, until: locationResult.endSharingAt);
            },
          ),
        ),
      ],
    ),
  );
}
