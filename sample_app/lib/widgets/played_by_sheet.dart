import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

/// A bottom sheet listing who played a message, newest first.
class PlayedBySheet extends StatefulWidget {
  /// Creates a new [PlayedBySheet].
  const PlayedBySheet({
    super.key,
    required this.message,
    this.scrollController,
  });

  /// The message whose players to list.
  final Message message;

  /// Scroll controller forwarded by [showStreamSheet].
  final ScrollController? scrollController;

  /// Shows the played-by sheet for [message].
  static Future<void> show({
    required BuildContext context,
    required Message message,
  }) {
    return showStreamSheet<void>(
      context: context,
      isDismissible: true,
      builder: (_, scrollController) => StreamChannel.value(
        channel: StreamChannel.of(context).channel,
        child: PlayedBySheet(
          message: message,
          scrollController: scrollController,
        ),
      ),
    );
  }

  @override
  State<PlayedBySheet> createState() => _PlayedBySheetState();
}

class _PlayedBySheetState extends State<PlayedBySheet> {
  late final Future<List<MessageMark>> _marks = _queryMarks();

  Future<List<MessageMark>> _queryMarks() async {
    final channel = StreamChannel.of(context).channel;
    final query = MessageMarksQuery(
      messageId: widget.message.id,
      type: MessageMarkType.played,
      limit: 100,
    );

    final response = (await channel.queryMessageMarks(query)).getOrThrow();
    return response.marks;
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    final spacing = context.streamSpacing;

    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          StreamSheetHeader(
            title: const Text('Played by'),
            automaticallyImplyLeading: false,
          ),
          Flexible(
            child: FutureBuilder<List<MessageMark>>(
              future: _marks,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Padding(
                    padding: .all(spacing.xl),
                    child: Text(
                      "Couldn't load who played this message",
                      style: textTheme.bodyDefault.copyWith(color: colorScheme.textSecondary),
                      textAlign: TextAlign.center,
                    ),
                  );
                }

                final marks = snapshot.data;
                if (marks == null) {
                  return Padding(
                    padding: .all(spacing.xl),
                    child: CircularProgressIndicator.adaptive(
                      valueColor: AlwaysStoppedAnimation(colorScheme.accentPrimary),
                    ),
                  );
                }

                return ListView(
                  controller: widget.scrollController,
                  shrinkWrap: true,
                  padding: .symmetric(horizontal: spacing.xxs),
                  children: [
                    for (final mark in marks) _PlayedByTile(mark: mark),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// One row of the sheet: the player's avatar and name, and when they played.
class _PlayedByTile extends StatelessWidget {
  const _PlayedByTile({required this.mark});

  final MessageMark mark;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    final spacing = context.streamSpacing;

    final user = mark.user ?? User(id: mark.userId);
    final playedAt = Jiffy.parseFromDateTime(mark.createdAt.toLocal()).jm;

    return StreamListTileTheme(
      data: StreamListTileThemeData(
        minTileHeight: 48, // Matches the design's row height
        contentPadding: .symmetric(horizontal: spacing.sm),
      ),
      child: StreamListTile(
        leading: StreamUserAvatar(user: user, size: .md, showOnlineIndicator: false),
        title: Text(user.nameOrId, maxLines: 1, overflow: .ellipsis),
        trailing: Text(
          playedAt,
          style: textTheme.captionDefault.copyWith(color: colorScheme.textTertiary),
        ),
      ),
    );
  }
}
