import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';

// Caps the card height so a long mention list scrolls internally
// instead of pushing the composer / header off the screen.
const _kMaxHeight = 176.0;

/// {@template user_mentions_overlay}
/// Overlay for displaying users that can be mentioned.
/// {@endtemplate}
class StreamMentionAutocompleteOptions extends StatefulWidget {
  /// Constructor for creating a [StreamMentionAutocompleteOptions].
  const StreamMentionAutocompleteOptions({
    super.key,
    required this.query,
    required this.channel,
    this.limit = 10,
    this.mentionAllAppUsers = false,
    @Deprecated('Use mentionItemBuilder instead') this.mentionsTileBuilder,
    this.mentionItemBuilder,
    this.onMentionTap,
    this.style = AutocompleteOptionsStyle.fixed,
  });

  /// Query for searching users.
  final String query;

  /// Limit applied on user search results.
  final int limit;

  /// The channel to search for users.
  final Channel channel;

  /// When enabled mentions search users across the entire app.
  ///
  /// Defaults to false.
  final bool mentionAllAppUsers;

  /// Customize the tile for user mentions in the overlay.
  ///
  /// Honoured only for user mentions, for backwards compatibility. Prefer
  /// [mentionItemBuilder] (or a globally-registered factory builder), which
  /// covers every mention kind.
  @Deprecated('Use mentionItemBuilder instead')
  final UserMentionTileBuilder? mentionsTileBuilder;

  /// Per-instance builder for the suggestion item rendered for each mention.
  ///
  /// Takes precedence over any builder registered globally for
  /// [StreamMentionItemProps] through [streamChatComponentBuilders]. When
  /// null, the global builder is consulted next, then [DefaultStreamMentionItem]
  /// is used as a fallback.
  final StreamMentionItemBuilder? mentionItemBuilder;

  /// Called with the mention picked.
  ///
  /// It is a user, role, group, `@here` or `@channel`.
  final ValueSetter<StreamMention>? onMentionTap;

  /// The visual style of the autocomplete options overlay.
  ///
  /// Defaults to [AutocompleteOptionsStyle.fixed].
  final AutocompleteOptionsStyle style;

  @override
  _StreamMentionAutocompleteOptionsState createState() => _StreamMentionAutocompleteOptionsState();
}

class _StreamMentionAutocompleteOptionsState extends State<StreamMentionAutocompleteOptions> {
  Future<List<StreamMention>>? _mentions;

  @override
  void initState() {
    super.initState();
    _mentions = _search();
  }

  @override
  void didUpdateWidget(covariant StreamMentionAutocompleteOptions oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.channel != oldWidget.channel ||
        widget.query != oldWidget.query ||
        widget.mentionAllAppUsers != oldWidget.mentionAllAppUsers ||
        widget.limit != oldWidget.limit) {
      _mentions = _search();
    }
  }

  Future<List<StreamMention>> _search() async {
    final source = StreamMentionAutocompleteSource(
      limit: widget.limit,
      includesAllAppUsers: widget.mentionAllAppUsers,
    );
    final options = await source.search(
      StreamMessageComposerAutocompleteQuery(
        text: widget.query,
        channel: widget.channel,
        value: const MessageComposerValue(),
      ),
    );
    return [for (final it in options.whereType<MentionOption>()) it.mention];
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<StreamMention>>(
      future: _mentions,
      builder: (context, snapshot) {
        final mentions = snapshot.data;
        if (mentions == null || mentions.isEmpty) return const Empty();

        final colorScheme = context.streamColorScheme;
        final (:elevation, :margin, :shape) = widget.style.resolve(colorScheme.borderDefault);

        return StreamAutocompleteOptions<StreamMention>(
          options: mentions,
          maxHeight: _kMaxHeight,
          elevation: elevation,
          margin: margin,
          shape: shape,
          optionBuilder: (context, mention) {
            final onTap = widget.onMentionTap;
            final tap = onTap == null ? null : () => onTap(mention);
            if (mention case StreamUserMention(:final user)) {
              return _buildUserTile(context, mention, user, tap);
            }
            return _buildTile(context, mention, tap);
          },
        );
      },
    );
  }

  Widget _buildTile(BuildContext context, StreamMention mention, VoidCallback? onTap) {
    final props = StreamMentionItemProps(mention: mention, onTap: onTap);
    final localBuilder = widget.mentionItemBuilder;
    if (localBuilder != null) return localBuilder(context, props);
    return StreamMentionItem.fromProps(props: props);
  }

  Widget _buildUserTile(
    BuildContext context,
    StreamUserMention mention,
    User user,
    VoidCallback? onTap,
  ) {
    // Deprecated legacy builder: honoured only for user mentions.
    // ignore: deprecated_member_use_from_same_package
    final legacy = widget.mentionsTileBuilder;
    if (legacy != null && widget.mentionItemBuilder == null) {
      return Material(
        color: context.streamColorScheme.backgroundElevation1,
        child: InkWell(
          onTap: onTap,
          child: legacy(context, user),
        ),
      );
    }
    return _buildTile(context, mention, onTap);
  }
}
