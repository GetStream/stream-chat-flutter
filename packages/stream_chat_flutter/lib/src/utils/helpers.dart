import 'dart:async';

import 'package:flutter_portal/flutter_portal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:synchronized/synchronized.dart';

import '../../stream_chat_flutter.dart';
import 'stream_link_handler.dart';

final _permissionRequestLock = Lock();

/// Executes [computation] when [_permissionRequestLock] is available.
///
/// Only one asynchronous block can run while the [_permissionRequestLock]
/// is retained.
Future<T> runInPermissionRequestLock<T>(
  FutureOr<T> Function() computation, {
  Duration? timeout,
}) {
  return _permissionRequestLock.synchronized(
    computation,
    timeout: timeout,
  );
}

/// Opens [url] with the configured [StreamChatConfigurationData.linkHandler].
///
/// Shows a snack bar if [url] is not opened.
@Deprecated('Use StreamChatConfigurationData.linkHandler instead.')
Future<void> launchURL(BuildContext context, String url) => openLink(context, url);

/// Get centerTitle considering a default and platform specific behaviour
bool getEffectiveCenterTitle(
  ThemeData theme, {
  bool? centerTitle,
  List<Widget>? actions,
}) {
  if (centerTitle != null) return centerTitle;
  if (theme.appBarTheme.centerTitle != null) {
    return theme.appBarTheme.centerTitle!;
  }
  switch (theme.platform) {
    case TargetPlatform.android:
    case TargetPlatform.fuchsia:
    case TargetPlatform.linux:
    case TargetPlatform.windows:
      return false;
    case TargetPlatform.iOS:
    case TargetPlatform.macOS:
      return actions == null || actions.length < 2;
  }
}

/// Shows confirmation bottom sheet
Future<bool?> showConfirmationBottomSheet(
  BuildContext context, {
  required String title,
  required String okText,
  Widget? icon,
  String? question,
  String? cancelText,
}) {
  final colorScheme = context.streamColorScheme;
  final textTheme = context.streamTextTheme;
  return showModalBottomSheet(
    backgroundColor: colorScheme.backgroundElevation1,
    barrierColor: colorScheme.backgroundScrim,
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16),
        topRight: Radius.circular(16),
      ),
    ),
    builder: (context) {
      return SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const SizedBox(height: 26),
            if (icon != null) icon,
            const SizedBox(height: 26),
            Text(
              title,
              style: textTheme.headingMd,
            ),
            const SizedBox(height: 7),
            if (question != null)
              Text(
                question,
                textAlign: TextAlign.center,
              ),
            const SizedBox(height: 36),
            Container(
              color: colorScheme.borderSubtle,
              height: 1,
            ),
            Row(
              children: [
                if (cancelText != null)
                  Flexible(
                    child: Container(
                      alignment: Alignment.center,
                      child: TextButton(
                        onPressed: () => Navigator.of(context).pop(false),
                        style: TextButton.styleFrom(
                          textStyle: textTheme.bodyEmphasis,
                          foregroundColor: colorScheme.textPrimary
                              // ignore: deprecated_member_use
                              .withOpacity(0.5),
                        ),
                        child: Text(cancelText),
                      ),
                    ),
                  ),
                Flexible(
                  child: Container(
                    alignment: Alignment.center,
                    child: TextButton(
                      onPressed: () => Navigator.of(context).pop(true),
                      style: TextButton.styleFrom(
                        textStyle: textTheme.bodyEmphasis,
                        foregroundColor: colorScheme.accentError,
                      ),
                      child: Text(okText),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    },
  );
}

/// Get random png with initials
String getRandomPicUrl(User user) => 'https://getstream.io/random_png/?id=${user.id}&name=${user.nameOrId}';

/// Get websiteName from [hostName]
String? getWebsiteName(String hostName) {
  switch (hostName) {
    case 'reddit':
      return 'Reddit';
    case 'youtube':
      return 'Youtube';
    case 'wikipedia':
      return 'Wikipedia';
    case 'twitter':
      return 'Twitter';
    case 'facebook':
      return 'Facebook';
    case 'amazon':
      return 'Amazon';
    case 'yelp':
      return 'Yelp';
    case 'imdb':
      return 'IMDB';
    case 'pinterest':
      return 'Pinterest';
    case 'tripadvisor':
      return 'TripAdvisor';
    case 'instagram':
      return 'Instagram';
    case 'walmart':
      return 'Walmart';
    case 'craigslist':
      return 'Craigslist';
    case 'ebay':
      return 'eBay';
    case 'linkedin':
      return 'LinkedIn';
    case 'google':
      return 'Google';
    case 'apple':
      return 'Apple';
    default:
      return null;
  }
}

/// A method returns a human readable string representing a file _size
String fileSize(dynamic size, [int round = 2]) {
  if (size == null) return 'Size N/A';

  /**
   * [size] can be passed as number or as string
   *
   * the optional parameter [round] specifies the number
   * of digits after comma/point (default is 2)
   */
  const divider = 1024;
  int _size;
  try {
    _size = int.parse(size.toString());
  } catch (e) {
    throw ArgumentError('Can not parse the size parameter: $e');
  }

  if (_size < divider) {
    return '$_size B';
  }

  const units = ['KB', 'MB', 'GB', 'TB', 'PB'];
  var value = _size / divider;
  var unit = 0;
  while (value >= divider && unit < units.length - 1) {
    value /= divider;
    unit++;
  }

  final digits = value % 1 == 0 ? 0 : round;
  return '${value.toStringAsFixed(digits)} ${units[unit]}';
}

/// Wraps attachment widget with custom shape
class WrapAttachmentWidget extends StatelessWidget {
  /// Builds a [WrapAttachmentWidget].
  const WrapAttachmentWidget({
    super.key,
    required this.attachmentWidget,
    this.attachmentShape,
  });

  /// The widget to wrap
  final Widget attachmentWidget;

  /// The shape of the wrapper
  final ShapeBorder? attachmentShape;

  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: Clip.hardEdge,
      shape: attachmentShape,
      type: MaterialType.transparency,
      child: attachmentWidget,
    );
  }
}

/// PortalLabel that refers to [StreamMessageListView]
const kPortalMessageListViewLabel = _PortalMessageListViewLabel();

class _PortalMessageListViewLabel extends PortalLabel<void> {
  const _PortalMessageListViewLabel() : super(null);

  @override
  String toString() => 'PortalLabel.MessageWidget';
}
