import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

import '../../../stream_chat_flutter.dart';
import '../../misc/empty_widget.dart';

/// A notice shown while the text is longer than the part that is searched for.
@internal
class UnifiedSearchQueryLimitNotice extends StatelessWidget {
  /// Creates a notice about the text of [textEditingController].
  const UnifiedSearchQueryLimitNotice({
    super.key,
    required this.textEditingController,
    this.padding = .zero,
  });

  /// The controller of the text whose length is checked.
  final TextEditingController textEditingController;

  /// The space around the notice, left out while the notice is hidden.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    const maxLength = StreamUnifiedSearchController.maxQueryLength;

    return ValueListenableBuilder(
      valueListenable: textEditingController,
      builder: (context, value, _) {
        if (value.text.trim().runes.length <= maxLength) return const Empty();

        return Padding(
          padding: padding,
          child: StreamInlineNotification(
            type: .warning,
            title: Text(context.translations.unifiedSearchQueryLimitText(maxLength)),
          ),
        );
      },
    );
  }
}
