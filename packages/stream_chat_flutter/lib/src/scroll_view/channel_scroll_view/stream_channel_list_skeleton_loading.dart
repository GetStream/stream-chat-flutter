import 'package:flutter/material.dart';
import 'package:stream_core_flutter/chat.dart';

/// A shimmer loading placeholder for the channel list view.
///
/// Displays a skeleton UI with shimmer animation using
/// [StreamSkeletonLoading] and [StreamSkeletonBox] from the core package.
class StreamChannelListSkeletonLoading extends StatelessWidget {
  /// Creates a new instance of [StreamChannelListSkeletonLoading].
  const StreamChannelListSkeletonLoading({
    super.key,
    this.itemCount = 7,
    this.padding,
  });

  /// The number of skeleton items to display.
  final int itemCount;

  /// Padding around the skeleton list.
  ///
  /// When null, the list auto-insets from `MediaQuery.padding` — matching the
  /// real [StreamChannelListView] so the layout doesn't shift once it loads.
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return StreamSkeletonLoading(
      child: ListView.separated(
        padding: padding,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: itemCount,
        separatorBuilder: (context, index) => const SizedBox(height: 1),
        itemBuilder: (context, index) => const StreamChannelListItemSkeleton(),
      ),
    );
  }
}

/// A placeholder for one row of a channel list while it loads.
///
/// Shows a shimmer only inside a [StreamSkeletonLoading].
class StreamChannelListItemSkeleton extends StatelessWidget {
  /// Creates a placeholder for one row of a channel list.
  const StreamChannelListItemSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final spacing = context.streamSpacing;

    return StreamSafeArea(
      top: false,
      bottom: false,
      minimum: .all(spacing.md),
      child: Row(
        crossAxisAlignment: .center,
        spacing: spacing.md,
        children: [
          const StreamSkeletonBox.circular(radius: 24),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              spacing: spacing.xs,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: StreamSkeletonBox(
                        width: double.infinity,
                        height: 16,
                        borderRadius: BorderRadius.all(context.streamRadius.max),
                      ),
                    ),
                    SizedBox(width: spacing.md),
                    StreamSkeletonBox(
                      width: 48,
                      height: 16,
                      borderRadius: BorderRadius.all(context.streamRadius.max),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: StreamSkeletonBox(
                        width: double.infinity,
                        height: 16,
                        borderRadius: BorderRadius.all(context.streamRadius.max),
                      ),
                    ),
                    const Spacer(
                      flex: 2,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
