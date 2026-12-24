import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

class SearchTextField extends StatelessWidget {
  const SearchTextField({
    super.key,
    required this.controller,
    this.onChanged,
    this.onTap,
    this.hintText,
  });

  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final String? hintText;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return Padding(
      padding: .directional(
        start: spacing.md,
        end: spacing.md,
        top: spacing.md,
        bottom: spacing.xs,
      ),
      child: StreamSearchInput(
        controller: controller,
        hintText: hintText,
        onChanged: onChanged,
        onTap: onTap,
      ),
    );
  }
}
