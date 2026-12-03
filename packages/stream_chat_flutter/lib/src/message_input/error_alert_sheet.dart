import 'package:flutter/material.dart';
import '../../stream_chat_flutter.dart';

/// {@template errorAlertSheet}
/// A bottom sheet that displays when an error occurs.
///
/// Should only be used on mobile platforms.
/// {@endtemplate}
class ErrorAlertSheet extends StatelessWidget {
  /// {@macro errorAlertSheet}
  const ErrorAlertSheet({
    super.key,
    this.errorDescription,
  });

  /// The description of the error, if any, shown under the title.
  final String? errorDescription;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(
          height: 26,
        ),
        Icon(
          context.streamIcons.exclamationCircleFill,
          color: colorScheme.accentError,
          size: 24,
        ),
        const SizedBox(
          height: 26,
        ),
        Text(
          context.translations.somethingWentWrongError,
          style: textTheme.headingMd,
        ),
        const SizedBox(
          height: 7,
        ),
        if (errorDescription case final description?)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              description,
              textAlign: TextAlign.center,
            ),
          ),
        const SizedBox(
          height: 36,
        ),
        Container(
          // ignore: deprecated_member_use
          color: colorScheme.textPrimary.withOpacity(0.08),
          height: 1,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: Text(
                context.translations.okLabel,
                style: textTheme.bodyEmphasis.copyWith(
                  color: colorScheme.accentPrimary,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
