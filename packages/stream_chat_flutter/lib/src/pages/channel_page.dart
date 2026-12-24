import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';
import 'page_scheduled_messages_banner.dart';

/// Signature for a tap on a page's [StreamScheduledMessagesBanner].
///
/// [parent] is the parent message of the thread whose banner was tapped, or
/// null for the channel's own banner.
typedef StreamScheduledMessagesBannerTapCallback = void Function(
  BuildContext context,
  Channel channel,
  Message? parent,
);

/// A channel page with optional floating composer support.
///
/// Wires up a [StreamChannelHeader], a [StreamMessageListView] and a
/// [StreamMessageComposer], laid out floating or regular according to the ambient
/// [StreamSurfaceStyle]. Expects a [StreamChannel] ancestor.
///
/// ## Customizing this page
///
/// The constructor is deliberately small — most customization happens through
/// the component factory and the global configuration, both of which reach
/// inside this page because the components resolve them themselves.
///
/// Swap out components with [streamChatComponentBuilders], passed to
/// [StreamChat.componentBuilders]:
///
/// ```dart
/// StreamChat(
///   client: client,
///   componentBuilders: StreamComponentBuilders(
///     extensions: streamChatComponentBuilders(
///       // Applies to the messages this page's list renders.
///       messageItem: (context, props) => DefaultStreamMessageItem(
///         props: props.copyWith(maxWidth: 320),
///       ),
///       // Applies to this page's composer.
///       messageComposer: (context, props) => DefaultStreamMessageComposer(
///         props: props.copyWith(enableAttachments: false),
///       ),
///     ),
///   ),
///   child: child,
/// )
/// ```
///
/// `messageItem`, `messageComposer`, `quotedMessage`, `mentionItem`, the
/// attachment builders, `mediaGallery` and `videoPlayer` all apply here.
///
/// Change list behavior — `swipeToReply`, `highlightInitialMessage`,
/// `autoScrollPolicy` and the rest — through
/// [StreamChatConfigurationData.messageListViewConfiguration] on
/// [StreamChat.configData].
///
/// Not reachable from here: the list-level slots on
/// [StreamMessageListViewBuilders] (`header`, `footer`, `dateDivider`,
/// `floatingDateDivider`, `threadSeparator`, `scrollToBottomButton`, `empty`,
/// `loading`, `error`) and [StreamChannelHeader]'s title, subtitle and actions.
/// Those have no component-factory entry, so customizing them means composing
/// [StreamMessageListView] and [StreamChannelHeader] directly instead of using
/// this page.
///
/// See also:
///
///  * [StreamThreadPage], the equivalent page for a single thread.
class StreamChannelPage extends StatefulWidget {
  /// Creates a [StreamChannelPage].
  const StreamChannelPage({
    super.key,
    this.initialScrollIndex,
    this.initialAlignment,
    this.automaticallyImplyLeading = true,
    this.onBackPressed,
    this.onChannelAvatarPressed,
    this.onScheduledMessagesBannerTap,
  });

  /// Initial scroll index for the message list.
  final int? initialScrollIndex;

  /// Initial scroll alignment for the message list.
  final double? initialAlignment;

  /// Whether the header shows a back button.
  ///
  /// When `false`, [onBackPressed] is never called. Defaults to `true`.
  final bool automaticallyImplyLeading;

  /// Called when the header's back button is pressed.
  ///
  /// Replaces the default action, which pops the current route. When null the
  /// default is kept.
  final VoidCallback? onBackPressed;

  /// Called when the default channel-avatar in the trailing slot is pressed.
  final void Function(BuildContext context, Channel channel)? onChannelAvatarPressed;

  /// Called when the [StreamScheduledMessagesBanner] is tapped.
  ///
  /// When null, the banner's link isn't shown. The thread pages it opens call
  /// it too, with their parent message.
  final StreamScheduledMessagesBannerTapCallback? onScheduledMessagesBannerTap;

  @override
  State<StreamChannelPage> createState() => _StreamChannelPageState();
}

class _StreamChannelPageState extends State<StreamChannelPage> {
  late final FocusNode _focusNode = FocusNode();
  StreamMessageComposerController get _messageComposerController => _composer!;
  StreamMessageComposerController? _composer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final channel = StreamChannel.of(context, listen: true).channel;
    if (_composer?.channel == channel) return;
    // Saves the old channel's draft, which disposing the controller doesn't.
    if (_composer case final old?) unawaited(old.updateDraft());
    _composer?.dispose();
    _composer = StreamMessageComposerController(
      channel: channel,
      config: StreamChatConfiguration.of(context).messageComposer,
    );
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _composer?.dispose();
    super.dispose();
  }

  void _reply(Message message) {
    _messageComposerController.quote(message);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _focusNode.requestFocus();
    });
  }

  void _editMessage(Message message) {
    _messageComposerController.edit(message);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _focusNode.requestFocus();
    });
  }

  // The page's banner tap callback, called with the page's channel.
  VoidCallback? _onScheduledMessagesBannerTap() {
    final onTap = widget.onScheduledMessagesBannerTap;
    if (onTap == null) return null;

    return () => onTap(context, StreamChannel.of(context).channel, null);
  }

  @override
  Widget build(BuildContext context) {
    final appBar = StreamChannelHeader(
      automaticallyImplyLeading: widget.automaticallyImplyLeading,
      // Leaving this null keeps the header's default back button, which pops
      // the route.
      onBackPressed: widget.onBackPressed,
      onChannelAvatarPressed: (channel) => widget.onChannelAvatarPressed?.call(context, channel),
    );

    final composer = StreamMessageComposer(
      focusNode: _focusNode,
      controller: _messageComposerController,
      enableVoiceRecording: true,
    );

    return StreamScaffold(
      appBar: appBar,
      bottom: composer,
      bottomAccessory: PageScheduledMessagesBanner(
        controller: _messageComposerController,
        onTap: _onScheduledMessagesBannerTap(),
      ),
      // Resolved from the slots so the body inset matches what the chrome draws.
      appBarSurfaceStyle: StreamChannelHeader.resolveSurfaceStyle(context),
      bottomSurfaceStyle: StreamMessageComposer.resolveSurfaceStyle(context),
      body: _ChannelPageBody(
        initialScrollIndex: widget.initialScrollIndex,
        initialAlignment: widget.initialAlignment,
        onReply: _reply,
        onEditMessage: _editMessage,
        onScheduledMessagesBannerTap: widget.onScheduledMessagesBannerTap,
      ),
    );
  }
}

// The body of a channel page.
class _ChannelPageBody extends StatelessWidget {
  const _ChannelPageBody({
    required this.onReply,
    required this.onEditMessage,
    this.initialScrollIndex,
    this.initialAlignment,
    this.onScheduledMessagesBannerTap,
  });

  final void Function(Message) onReply;
  final void Function(Message) onEditMessage;
  final int? initialScrollIndex;
  final double? initialAlignment;
  // Passed on to the thread pages opened from the channel.
  final StreamScheduledMessagesBannerTapCallback? onScheduledMessagesBannerTap;

  @override
  Widget build(BuildContext context) {
    return StreamMessageListView(
      initialScrollIndex: initialScrollIndex,
      initialAlignment: initialAlignment,
      onEditMessageTap: onEditMessage,
      onReplyTap: onReply,
      threadBuilder: (_, parentMessage) {
        return StreamThreadPage(
          parent: parentMessage!,
          onScheduledMessagesBannerTap: onScheduledMessagesBannerTap,
        );
      },
      enableSafeArea: true,
    );
  }
}
