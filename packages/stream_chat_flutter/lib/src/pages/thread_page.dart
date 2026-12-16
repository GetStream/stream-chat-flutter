import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../../stream_chat_flutter.dart';
import 'page_scheduled_messages_banner.dart';

/// A page that displays a thread of messages for a given parent message.
///
/// Wires up a [StreamThreadHeader], a [StreamMessageListView] scoped to [parent]
/// and a [StreamMessageComposer] that addresses new messages to the thread, laid
/// out floating or regular according to the ambient [StreamSurfaceStyle]. Expects a
/// [StreamChannel] ancestor.
///
/// The composer is omitted when [parent] is deleted and has no replies.
///
/// ## Customizing this page
///
/// As with [StreamChannelPage], the constructor is small because customization
/// happens through the component factory and the global configuration rather
/// than through parameters — see [StreamChannelPage] for the full rundown and an
/// example. In short:
///
///  * Components (`messageItem`, `messageComposer`, attachments, …) —
///    [streamChatComponentBuilders] on [StreamChat.componentBuilders].
///  * List behavior — [StreamChatConfigurationData.messageListViewConfiguration]
///    on [StreamChat.configData].
///  * Not reachable: [StreamMessageListViewBuilders] list-level slots and
///    [StreamThreadHeader]'s title and actions.
class StreamThreadPage extends StatefulWidget {
  /// Creates a [StreamThreadPage].
  const StreamThreadPage({
    super.key,
    required this.parent,
    this.initialScrollIndex,
    this.initialAlignment,
    this.onViewInChannelTap,
    this.automaticallyImplyLeading = true,
    this.onBackPressed,
    this.onScheduledMessagesBannerTap,
  });

  /// The parent message of the thread.
  final Message parent;

  /// Initial scroll index for the thread message list.
  final int? initialScrollIndex;

  /// Initial scroll alignment for the thread message list.
  final double? initialAlignment;

  /// Called when the user taps "View in channel".
  final void Function(Message message)? onViewInChannelTap;

  /// Whether the header shows a back button.
  ///
  /// When `false`, [onBackPressed] is never called. Defaults to `true`.
  final bool automaticallyImplyLeading;

  /// Called when the header's back button is pressed.
  ///
  /// Replaces the default action, which pops the current route. When null the
  /// default is kept.
  final VoidCallback? onBackPressed;

  /// Called when the [StreamScheduledMessagesBanner] is tapped.
  ///
  /// When null, the banner's link isn't shown. It is called with [parent].
  final StreamScheduledMessagesBannerTapCallback? onScheduledMessagesBannerTap;

  @override
  State<StreamThreadPage> createState() => _StreamThreadPageState();
}

class _StreamThreadPageState extends State<StreamThreadPage> {
  late final FocusNode _focusNode = FocusNode();
  StreamMessageComposerController get _messageComposerController => _composer!;
  StreamMessageComposerController? _composer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _bindComposer();
  }

  @override
  void didUpdateWidget(StreamThreadPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.parent.id != widget.parent.id) _bindComposer();
  }

  // Creates the composer for this channel and thread, unless it already has
  // one.
  void _bindComposer() {
    final channel = StreamChannel.of(context, listen: true).channel;
    final composer = _composer;
    final isCurrent = composer?.channel == channel && composer?.parentId == widget.parent.id;
    if (isCurrent) return;
    // Saves the old thread's draft, which disposing the controller doesn't.
    if (composer != null) unawaited(composer.updateDraft());
    composer?.dispose();
    _composer = StreamMessageComposerController(
      channel: channel,
      parentId: widget.parent.id,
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

  // The page's banner tap callback, called with the page's channel and
  // parent message.
  VoidCallback? _onScheduledMessagesBannerTap() {
    final onTap = widget.onScheduledMessagesBannerTap;
    if (onTap == null) return null;

    return () => onTap(context, StreamChannel.of(context).channel, widget.parent);
  }

  @override
  Widget build(BuildContext context) {
    final appBar = StreamThreadHeader(
      parent: widget.parent,
      automaticallyImplyLeading: widget.automaticallyImplyLeading,
      // Leaving this null keeps the header's default back button, which pops
      // the route.
      onBackPressed: widget.onBackPressed,
    );

    final canReply = !widget.parent.isDeleted || (widget.parent.replyCount ?? 0) > 0;
    final composer = canReply
        ? StreamMessageComposer(
            focusNode: _focusNode,
            controller: _messageComposerController,
            enableVoiceRecording: true,
          )
        : null;

    return StreamScaffold(
      appBar: appBar,
      bottom: composer,
      bottomAccessory: canReply
          ? PageScheduledMessagesBanner(
              controller: _messageComposerController,
              parentId: widget.parent.id,
              onTap: _onScheduledMessagesBannerTap(),
            )
          : null,
      // Resolved from the slots so the body inset matches what the chrome draws.
      // The bottom value is ignored when the composer is null.
      appBarSurfaceStyle: StreamThreadHeader.resolveSurfaceStyle(context),
      bottomSurfaceStyle: StreamMessageComposer.resolveSurfaceStyle(context),
      body: _ThreadBody(
        parent: widget.parent,
        initialScrollIndex: widget.initialScrollIndex,
        initialAlignment: widget.initialAlignment,
        onReply: _reply,
        onEditMessageTap: _editMessage,
        onViewInChannelTap: widget.onViewInChannelTap,
      ),
    );
  }
}

class _ThreadBody extends StatelessWidget {
  const _ThreadBody({
    required this.parent,
    required this.onReply,
    required this.onEditMessageTap,
    this.initialScrollIndex,
    this.initialAlignment,
    this.onViewInChannelTap,
  });

  final Message parent;
  final void Function(Message) onReply;
  final int? initialScrollIndex;
  final double? initialAlignment;
  final void Function(Message message)? onViewInChannelTap;
  final void Function(Message message)? onEditMessageTap;

  @override
  Widget build(BuildContext context) {
    return StreamMessageListView(
      parentMessage: parent,
      initialScrollIndex: initialScrollIndex,
      initialAlignment: initialAlignment,
      onReplyTap: onReply,
      onEditMessageTap: onEditMessageTap,
      onViewInChannelTap: onViewInChannelTap,
      enableSafeArea: true,
    );
  }
}
