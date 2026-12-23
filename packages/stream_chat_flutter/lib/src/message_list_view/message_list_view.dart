import 'dart:async';
import 'dart:math' as math;

import 'package:collection/collection.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_portal/flutter_portal.dart';
import 'package:material_ui/material_ui.dart';
import 'package:rxdart/rxdart.dart';

import '../../scrollable_positioned_list/scrollable_positioned_list.dart';
import '../../stream_chat_flutter.dart';
import '../misc/empty_widget.dart';
import '../misc/memoized_builder.dart';
import 'floating_date_divider.dart';
import 'message_list_loading_indicator.dart';
import 'message_list_unread_controller.dart';
import 'mlv_utils.dart';
import 'stream_message_list_empty_state.dart';
import 'stream_message_list_error_state.dart';
import 'stream_message_list_skeleton_loading.dart';
import 'thread_separator.dart';

/// Spacing Types (These are properties of a message to help inform the decision
/// of how much space / which widget to build after it)
enum SpacingType {
  /// Message is a thread
  thread,

  /// There is a >1s time diff between current and last message
  timeDiff,

  /// Next message is by a different user
  otherUser,

  /// Message is deleted
  deleted,

  /// No other conditions are valid, default spacing (This will likely be the
  /// only rule in the list provided)
  defaultSpacing,
}

/// Signature for a function that builds a message widget from its
/// [StreamMessageItemProps].
///
/// Receives the [BuildContext], the [Message] data, and the pre-configured
/// [StreamMessageItemProps] with all list-level callbacks already wired in.
///
/// Use [DefaultStreamMessageItem] to build the default UI, optionally modifying
/// the props via [StreamMessageItemProps.copyWith] first.
typedef StreamMessageItemBuilder = Widget Function(
  BuildContext context,
  Message message,
  StreamMessageItemProps defaultProps,
);

/// {@template streamMessageListView}
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_listview.png)
/// ![screenshot](https://raw.githubusercontent.com/GetStream/stream-chat-flutter/master/packages/stream_chat_flutter/screenshots/message_listview_paint.png)
///
/// Shows the list of messages in the current channel.
///
/// ```dart
/// class ChannelPage extends StatelessWidget {
///   const ChannelPage({
///     Key? key,
///   }) : super(key: key);
///
///   @override
///   Widget build(BuildContext context) {
///     return Scaffold(
///       appBar: StreamChannelHeader(),
///       body: Column(
///         children: <Widget>[
///           Expanded(
///             child: StreamMessageListView(
///               threadBuilder: (_, parentMessage) {
///                 return ThreadPage(
///                   parent: parentMessage,
///                 );
///               },
///             ),
///           ),
///           StreamMessageComposer(),
///         ],
///       ),
///     );
///   }
/// }
/// ```
///
/// A [StreamChannel] ancestor widget is required in order to provide the
/// information about the channels.
///
/// Uses a [ScrollablePositionedList] to render the list of channels.
///
/// The UI is rendered based on the first ancestor of type [StreamChatTheme].
/// Modify it to change the widget's appearance.
/// {@endtemplate}
class StreamMessageListView extends StatefulWidget {
  /// {@macro streamMessageListView}
  const StreamMessageListView({
    super.key,
    this.messageFilter,
    this.messageBuilder,
    this.parentMessage,
    this.initialScrollIndex,
    this.initialAlignment,
    this.messageListController,
    this.scrollController,
    this.itemPositionListener,
    this.threadBuilder,
    this.onThreadTap,
    this.onMessageTap,
    this.onViewInChannelTap,
    this.onEditMessageTap,
    this.onReplyTap,
    this.onUserAvatarTap,
    @Deprecated('Use onReactionTap instead. onReactionTap also reports the tapped reaction.') this.onReactionsTap,
    this.onReactionTap,
    this.onReactionLongPress,
    this.onMessageMarkTap,
    this.onQuotedMessageTap,
    this.onMessageLinkTap,
    @Deprecated('Use onMentionTap and switch on StreamUserMention instead') this.onUserMentionTap,
    this.onMentionTap,
    this.onSystemMessageTap,
    this.onEphemeralMessageTap,
    this.onModeratedMessageTap,
    this.onMessageLongPress,
    this.config,
    this.builders = const StreamMessageListViewBuilders(),
    this.enableSafeArea = false,
  });

  /// Predicate used to filter messages.
  final bool Function(Message)? messageFilter;

  /// Optional builder for per-instance message customization.
  ///
  /// When set, this builder is called for each regular message with
  /// pre-configured [StreamMessageItemProps] that have all list-level
  /// callbacks already wired in. Use [StreamMessageItemProps.copyWith]
  /// to modify properties, and [DefaultStreamMessageItem] to build the default
  /// widget.
  ///
  /// The builder is called again only when its message, the message's place in
  /// a run of consecutive messages, or the values the list passes into it
  /// change. Consider reading other changing state from an inherited widget, or
  /// listening to it with a widget such as [ValueListenableBuilder], so the
  /// message updates when that state does.
  final StreamMessageItemBuilder? messageBuilder;

  /// Parent message in case of a thread.
  final Message? parentMessage;

  /// {@macro threadBuilder}
  final ThreadBuilder? threadBuilder;

  /// {@macro threadTapCallback}
  ///
  /// By default it calls [Navigator.push] using the widget
  /// built using [threadBuilder]
  final ThreadTapCallback? onThreadTap;

  /// Called when the "View" button on the "Also sent in channel" annotation
  /// is tapped inside a thread view.
  ///
  /// Use this to navigate to the channel screen and scroll to / highlight
  /// the given [Message].
  ///
  /// When null and the thread was opened via the default [threadBuilder]
  /// navigation, the thread screen is automatically popped and the channel
  /// list scrolls to the message. Provide this callback to override that
  /// behaviour — for example when the thread is opened from a thread list
  /// or deep link where popping would not land on the channel screen.
  final void Function(Message message)? onViewInChannelTap;

  /// {@macro onEditMessageTap}
  ///
  /// If provided, the inline edit flow is used instead of the edit bottom sheet.
  final void Function(Message)? onEditMessageTap;

  /// Called when the reply action is triggered on a message.
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final void Function(Message)? onReplyTap;

  /// Called when a user avatar is tapped.
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final void Function(User)? onUserAvatarTap;

  /// Called when the message reactions are tapped.
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  ///
  /// Prefer [onReactionTap], which also reports the tapped reaction.
  @Deprecated('Use onReactionTap instead. onReactionTap also reports the tapped reaction.')
  final void Function(Message)? onReactionsTap;

  /// {@macro onReactionTap}
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final OnReactionTap? onReactionTap;

  /// {@macro onReactionLongPress}
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final OnReactionLongPress? onReactionLongPress;

  /// {@macro onMessageMarkTap}
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final OnMessageMarkTap? onMessageMarkTap;

  /// Called when a quoted message is tapped.
  ///
  /// When provided, this callback is forwarded to each
  /// [StreamMessageItem] in the list.
  ///
  /// When null (the default), tapping a quoted message scrolls to it in
  /// the list, loading it if necessary. A reply that was only sent to its
  /// thread opens that thread instead, when [threadBuilder] or [onThreadTap]
  /// is set.
  final void Function(Message quotedMessage)? onQuotedMessageTap;

  /// Called when a link is tapped in message text.
  ///
  /// Receives the [Message] containing the link and the tapped URL.
  /// Forwarded to each [StreamMessageItem] in the list.
  final void Function(Message message, String url)? onMessageLinkTap;

  /// Called when a user mention is tapped in message text.
  ///
  /// Only fires for user mentions; to handle every mention kind in a single
  /// callback, use [onMentionTap] instead. When both are set,
  /// [onMentionTap] takes precedence.
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  @Deprecated('Use onMentionTap and switch on StreamUserMention instead')
  final void Function(User user)? onUserMentionTap;

  /// Called when a mention of any kind is tapped in the message text.
  ///
  /// Receives a typed [StreamMention] subclass carrying the looked-up payload
  /// (`StreamUserMention.user`, `StreamGroupMention.userGroup`,
  /// `StreamRoleMention.role`, or no payload for `StreamChannelMention` /
  /// `StreamHereMention`). Takes precedence over
  /// [onUserMentionTap] when both are set.
  ///
  /// Forwarded to each [StreamMessageItem] in the list.
  final void Function(StreamMention mention)? onMentionTap;

  /// Index of an item to initially align within the viewport.
  final int? initialScrollIndex;

  /// Determines where the leading edge of the item at [initialScrollIndex]
  /// should be placed.
  final double? initialAlignment;

  /// Controller for jumping or scrolling to an item.
  final ItemScrollController? scrollController;

  /// Provides a listenable iterable of [itemPositions] of items that are on
  /// screen and their locations.
  final ItemPositionsListener? itemPositionListener;

  /// Called when a regular message is tapped.
  ///
  /// For system, ephemeral, and moderated messages, use [onSystemMessageTap],
  /// [onEphemeralMessageTap], and [onModeratedMessageTap] respectively.
  final OnMessageTap? onMessageTap;

  /// Called when system message is tapped.
  final OnMessageTap? onSystemMessageTap;

  /// Called when ephemeral message is tapped.
  final OnMessageTap? onEphemeralMessageTap;

  /// Called when moderated message is tapped.
  final OnMessageTap? onModeratedMessageTap;

  /// Called when a regular message is long pressed.
  final OnMessageLongPress? onMessageLongPress;

  /// A [MessageListController] allows pagination.
  ///
  /// Use [ChannelListController.paginateData] pagination.
  final MessageListController? messageListController;

  /// Behavior flags for this message list view.
  ///
  /// Controls things like [StreamMessageListViewConfiguration.swipeToReply],
  /// [StreamMessageListViewConfiguration.markReadWhenAtTheBottom], scroll
  /// physics, and other non-builder, non-theme settings.
  ///
  /// When null, falls back to
  /// [StreamChatConfigurationData.messageListViewConfiguration] from the
  /// nearest [StreamChatConfiguration] ancestor.
  final StreamMessageListViewConfiguration? config;

  /// Custom slot builders for this message list view.
  ///
  /// Use these to replace individual parts of the list UI (loading state,
  /// empty state, date dividers, scroll-to-bottom button, etc.).
  ///
  /// Defaults to [StreamMessageListViewBuilders] with no overrides.
  final StreamMessageListViewBuilders builders;

  /// Whether this list keeps its content clear of partial obstructions
  /// indicated by [MediaQuery]'s padding.
  ///
  /// Messages scroll under the top and bottom obstructions but come to rest
  /// clear of them, and stay clear of the side ones. The loading, empty and
  /// error states, including those from [builders], clear every obstruction.
  ///
  /// Defaults to false.
  final bool enableSafeArea;

  @override
  _StreamMessageListViewState createState() => _StreamMessageListViewState();
}

class _StreamMessageListViewState extends State<StreamMessageListView> {
  ItemScrollController? _scrollController;
  void Function(Message parentMessage, Message? threadMessage)? _onThreadTap;
  final ValueNotifier<bool> _showScrollToBottom = ValueNotifier(false);
  late final ItemPositionsListener _itemPositionListener;
  StreamChannelState? streamChannel;

  // Owns every piece of unread state: the unread messages divider and its
  // floating pill, the scroll-to-bottom badge count, and the auto mark-read
  // gate. Signals are forwarded to it from the listeners below; the build
  // methods render from the listenables it exposes.
  late final _unreadController = MessageListUnreadController(
    channel: () => streamChannel?.channel,
    getFirstUnreadMessage: (read) => streamChannel?.getFirstUnreadMessage(read),
    parentMessage: () => widget.parentMessage,
    messages: () => messages,
    itemPositions: () => _itemPositionListener.itemPositions.value,
    markReadWhenAtTheBottom: () => _config.markReadWhenAtTheBottom,
    scrollToMessage: (id) => _scrollToMessage(messageId: id, highlight: false),
    attachToken: () => streamChannel,
  );

  bool get _upToDate => streamChannel!.channel.state!.isUpToDate;

  bool get _isThreadConversation => widget.parentMessage != null;

  // `getInitialIndex` is computed against the channel's message list (unread
  // anchor, last-read, etc.); those indices don't apply to a thread's reply
  // list. In thread mode, start at the bottom (latest reply) unless the
  // caller passed an explicit `initialScrollIndex`.
  late final int initialIndex = () {
    if (_isThreadConversation) return widget.initialScrollIndex ?? 0;
    return getInitialIndex(widget.initialScrollIndex, streamChannel!, widget.messageFilter);
  }();

  late final double initialAlignment = () {
    final initialAlignment = widget.initialAlignment;
    if (initialAlignment != null) return initialAlignment;
    return initialIndex == 0 ? 0.0 : 0.5;
  }();

  List<Message> messages = <Message>[];

  // The thread reply to scroll to once [messages] include it.
  String? _pendingThreadMessageId;

  // `generation` bumps on each highlight call so a re-highlight of the
  // same message restarts the fade animation.
  final _highlightState = ValueNotifier<({String? id, int generation})>((id: null, generation: 0));

  late final _defaultController = MessageListController();

  MessageListController get _messageListController => widget.messageListController ?? _defaultController;

  // The effective StreamMessageListViewConfiguration for this list.
  //
  // StreamMessageListView.config when explicitly provided, otherwise
  // StreamChatConfigurationData.messageListViewConfiguration from the nearest
  // StreamChatConfiguration ancestor.
  //
  // Resolved into a field rather than read through a getter because the
  // fallback is an inherited-widget lookup, which asserts the element is active
  // and so must not run from a stream callback — _messageNewListener reads
  // this.
  late StreamMessageListViewConfiguration _config;
  StreamMessageListViewConfiguration _resolveConfig() {
    if (widget.config case final config?) return config;
    return StreamChatConfiguration.of(context).messageListViewConfiguration;
  }

  StreamSubscription<Message>? _messageNewListener;
  StreamSubscription? _userReadListener;

  @override
  void initState() {
    super.initState();

    _scrollController = widget.scrollController ?? ItemScrollController();
    _itemPositionListener = widget.itemPositionListener ?? ItemPositionsListener.create();
    _itemPositionListener.itemPositions.addListener(_handleItemPositionsChanged);

    _getOnThreadTap();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Before anything else — the branches below read `_config`.
    _config = _resolveConfig();

    final newStreamChannel = StreamChannel.of(context);

    if (newStreamChannel != streamChannel) {
      streamChannel = newStreamChannel;

      final newChannelState = newStreamChannel.channel.state;

      _showScrollToBottom.value = false;
      // Runs after `streamChannel` is reassigned (so the controller resolves
      // the new channel) and before the read-stream subscription below, whose
      // `BehaviorSubject` replays straight away — the reset seeds the state
      // that replay is checked against.
      _unreadController.attach();

      // A thread opened for one of its replies scrolls to it once the replies
      // include it. Highlighting it stays opt-in.
      _pendingThreadMessageId = _isThreadConversation ? _ThreadHighlightScope.of(context) : null;

      final highlightChannelMessage = _config.highlightInitialMessage && !_isThreadConversation;
      final highlightMessageId = highlightChannelMessage ? streamChannel?.initialMessageId : null;

      if (highlightMessageId != null) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          _scrollToMessage(messageId: highlightMessageId);
        });
      }

      final state = newChannelState;
      final newMessageStream = switch (widget.parentMessage?.id) {
        final parentId? => state?.newThreadMessageStream(parentId),
        _ => state?.newMessageStream,
      };

      _messageNewListener?.cancel();
      _messageNewListener = newMessageStream?.listen((message) {
        final currentUser = streamChannel?.channel.client.state.currentUser;
        final isAtBottom = !_showScrollToBottom.value;

        // Counted before the in-motion guard below, not after: a message
        // landing while the user happens to be mid-drag or mid-fling is
        // exactly what the badge and divider exist to report, and bailing
        // first would drop it from both counts permanently.
        _unreadController.handleMessageArrived(
          message,
          currentUser: currentUser,
          isAtBottom: isAtBottom,
        );

        // Don't fight a scroll already in motion (drag, fling, or
        // still-running animated scrollTo).
        if (_scrollController?.isScrolling == true) return;

        final details = StreamAutoScrollDetails(
          message: message,
          currentUser: currentUser,
          isAtBottom: isAtBottom,
        );

        final behavior = _config.autoScrollPolicy.resolve(details);

        // Synchronous (not post-frame) so the scroll clears SPL's anchor key
        // before the rebuild's `didUpdateWidget`; otherwise anchor
        // preservation re-pins the topmost visible message and pushes the new
        // one below the viewport.
        if (_scrollController case final controller? when controller.isAttached) {
          return switch (behavior) {
            // SPL's itemKeyBuilder anchor preservation keeps the visible
            // content pinned, so staying put doesn't shift the viewport.
            StreamAutoScrollBehavior.none => null,
            StreamAutoScrollBehavior.jump => controller.jumpTo(index: 0),
            StreamAutoScrollBehavior.animate => controller.scrollTo(index: 0),
          };
        }
      });

      _userReadListener?.cancel();
      _userReadListener = state?.currentUserReadStream.listen((_) {
        _unreadController.handleCurrentUserReadChanged();
      });
    }
  }

  @override
  void didUpdateWidget(covariant StreamMessageListView oldWidget) {
    super.didUpdateWidget(oldWidget);
    // `config` can change without dependencies changing, so re-resolve here as
    // well as in `didChangeDependencies`.
    if (widget.config != oldWidget.config) _config = _resolveConfig();
  }

  @override
  void dispose() {
    // Tear down anything that could write to the unread/badge notifiers or
    // [_showScrollToBottom] before disposing them.
    _messageNewListener?.cancel();
    _messageNewListener = null;
    _userReadListener?.cancel();
    _userReadListener = null;
    _itemPositionListener.itemPositions.removeListener(_handleItemPositionsChanged);
    _unreadController.dispose();
    _showScrollToBottom.dispose();
    _highlightState.dispose();
    super.dispose();
  }

  // The highlight pulses on the target message after a jump: it stays at full
  // color for [_kHighlightHoldDuration], then fades to transparent over
  // [_kHighlightFadeDuration]. Tuned to feel like Slack's permalink jump —
  // a clearly visible hold so the user can confirm "this is the message",
  // followed by a graceful fade.
  static const _kHighlightHoldDuration = Duration(seconds: 1);
  static const _kHighlightFadeDuration = Duration(seconds: 1);

  void _highlightMessage(String messageId) {
    _highlightState.value = (id: messageId, generation: _highlightState.value.generation + 1);
  }

  // Returns whether the list actually scrolled to `messageId` — `false` for
  // any of the bail-out paths below (target not found even after
  // pagination, widget unmounted mid-pagination, or the SPL not attached).
  Future<bool> _scrollToMessage({
    required String messageId,
    double alignment = 0.5, // center the message in the viewport by default
    bool highlight = true,
  }) async {
    // In a thread the parent message lives outside the `messages` list and
    // is rendered as the very last item, so search for it explicitly when a
    // thread reply quotes it.
    final isThreadParent = _isThreadConversation && messageId == widget.parentMessage?.id;
    var index = isThreadParent ? messages.length + 2 : messages.indexWhere((m) => m.id == messageId);

    if (index < 0) {
      // No around-reply pagination in thread mode yet — bail rather than
      // clobber the parent channel's loaded window.
      if (_isThreadConversation) return false;

      // Target isn't in the loaded channel window. Paginate around it, wait
      // one frame for the BetterStreamBuilder rebuild to flush `messages`,
      // then re-scan against the fresh list — `messages` is reassigned in
      // `_buildListView` on each emission, so an index captured before the
      // await would be stale.
      if (await streamChannel!.loadChannelAtMessage(messageId) case Failure()) return false;
      if (!mounted) return false;
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return false;
      index = messages.indexWhere((m) => m.id == messageId);
      if (index < 0) return false;
    }

    // Bail when the SPL isn't attached — `scrollTo` would throw, and
    // highlighting an off-screen message is meaningless.
    final controller = _scrollController;
    if (controller == null || !controller.isAttached) return false;

    // Wait for the scroll to settle before flagging the message as
    // highlighted; otherwise the highlight tween fires while the list is
    // still animating (or before the target item is even mounted) and the
    // user only sees the tail end of the fade.
    await controller.scrollTo(
      index: index + 2, // +2 to account for loader and footer
      alignment: alignment,
    );

    if (highlight && mounted) _highlightMessage(messageId);
    return true;
  }

  // Wraps [child] in the highlight pulse if [message] is the currently
  // highlighted message. Holds at full color for [_kHighlightHoldDuration],
  // then fades to transparent over [_kHighlightFadeDuration].
  Widget _maybeWrapWithHighlight({required Message message, required Widget child}) {
    return ValueListenableBuilder<({String? id, int generation})>(
      valueListenable: _highlightState,
      builder: (context, state, child) {
        if (state.id != message.id) return child!;

        final theme = StreamMessageListViewTheme.of(context);
        final highlightColor = theme.messageHighlightColor ?? context.streamColorScheme.backgroundHighlight;

        // Drive the whole sequence (hold + fade) with a single tween whose curve is
        // clamped to the trailing fade window — this gives us the hold for free.
        final totalMs = _kHighlightHoldDuration.inMilliseconds + _kHighlightFadeDuration.inMilliseconds;
        final fadeStart = _kHighlightHoldDuration.inMilliseconds / totalMs;

        return TweenAnimationBuilder<Color?>(
          key: ValueKey('highlight-${state.generation}'),
          tween: ColorTween(begin: highlightColor, end: highlightColor.withValues(alpha: 0)),
          duration: Duration(milliseconds: totalMs),
          curve: Interval(fadeStart, 1, curve: Curves.easeOut),
          onEnd: () {
            if (_highlightState.value.id == message.id) {
              _highlightState.value = (id: null, generation: state.generation);
            }
          },
          builder: (_, color, child) => ColoredBox(color: color!, child: child),
          child: child,
        );
      },
      child: child,
    );
  }

  // The top and bottom insets, applied as scroll padding. [_safeArea] handles the sides.
  EdgeInsets get _scaffoldInsets {
    if (!widget.enableSafeArea) return .zero;
    return MediaQuery.paddingOf(context).copyWith(left: 0, right: 0);
  }

  Widget _safeArea({bool top = true, bool bottom = true, required Widget child}) {
    if (!widget.enableSafeArea) return child;
    return StreamSafeArea(top: top, bottom: bottom, child: child);
  }

  @override
  Widget build(BuildContext context) {
    Widget defaultLoadingBuilder(BuildContext context) {
      if (widget.builders.loading case final builder?) return _safeArea(child: builder(context));
      return _safeArea(child: const StreamMessageListSkeletonLoading());
    }

    Widget defaultEmptyBuilder(BuildContext context) {
      if (widget.builders.empty case final builder?) return _safeArea(child: builder(context));
      return _safeArea(child: const StreamMessageListEmptyState());
    }

    Widget defaultErrorBuilder(BuildContext context, Object error) {
      if (widget.builders.error case final builder?) return _safeArea(child: builder(context, error));

      final errorState = StreamMessageListErrorState(
        error: error,
        onRetryPressed: () => streamChannel?.reloadChannel(),
      );

      return _safeArea(child: errorState);
    }

    Widget defaultMessageListBuilder(BuildContext context, List<Message> list) {
      if (widget.builders.content case final builder?) return builder(context, list);
      return _buildListView(list);
    }

    // TODO: Revisit this nested Portal setup during desktop reactions refactor
    // and remove the extra layer if a dedicated message-list portal label is
    // no longer required.
    return Portal(
      labels: const [kPortalMessageListViewLabel],
      child: Portal(
        child: ScaffoldMessenger(
          child: NotificationListener<UserScrollNotification>(
            onNotification: _onUserScroll,
            child: MessageListCore(
              paginationLimit: _config.paginationLimit,
              maximumMessageLimit: _config.maximumMessageLimit,
              retentionTrimBuffer: _config.retentionTrimBuffer,
              messageFilter: widget.messageFilter,
              loadingBuilder: defaultLoadingBuilder,
              emptyBuilder: defaultEmptyBuilder,
              messageListBuilder: defaultMessageListBuilder,
              messageListController: _messageListController,
              parentMessage: widget.parentMessage,
              errorBuilder: defaultErrorBuilder,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListView(List<Message> data) {
    messages = data;

    if (_pendingThreadMessageId case final messageId? when messages.any((it) => it.id == messageId)) {
      _pendingThreadMessageId = null;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        _scrollToMessage(messageId: messageId, highlight: _config.highlightInitialMessage);
      });
    }

    // Top pagination may not have finished loading the unread boundary when
    // the baseline was first captured; retry once this frame's layout
    // settles. Deferred (not synchronous) since mutating a [ValueNotifier]
    // read by a [ValueListenableBuilder] further down this same build would
    // notify a listener that hasn't rebuilt yet this frame.
    if (_unreadController.needsAnchorResolution) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _unreadController.resolveDividerAnchor();
      });
    }

    final itemCount =
        messages.length + // total messages
        2 + // top + bottom loading indicator
        2 + // header + footer
        1; // parent message

    final child = Stack(
      alignment: Alignment.center,
      children: [
        StreamConnectionStatusBuilder(
          statusBuilder: (context, status) {
            var statusString = '';
            var showStatus = true;
            switch (status) {
              case ConnectionStatus.connected:
                statusString = context.translations.connectedLabel;
                showStatus = false;
                break;
              case ConnectionStatus.connecting:
                statusString = context.translations.reconnectingLabel;
                break;
              case ConnectionStatus.disconnected:
                statusString = context.translations.disconnectedLabel;
                break;
            }

            return StreamInfoTile(
              showMessage: _config.showConnectionStateTile && showStatus,
              tileAnchor: Alignment.topCenter,
              childAnchor: Alignment.topCenter,
              message: statusString,
              child: LazyLoadScrollView(
                onStartOfPage: () async {
                  if (_upToDate) return;
                  return _paginateData(.bottom);
                },
                onEndOfPage: () async {
                  return _paginateData(.top);
                },
                child: ScrollablePositionedList.separated(
                  key: Key('mlv-${streamChannel?.channel.cid}-${widget.parentMessage?.id}'),
                  padding: _scaffoldInsets + .symmetric(vertical: context.streamSpacing.sm),
                  keyboardDismissBehavior: _config.keyboardDismissBehavior,
                  itemPositionsListener: _itemPositionListener,
                  initialScrollIndex: initialIndex,
                  initialAlignment: initialAlignment,
                  physics: _config.scrollPhysics,
                  itemScrollController: _scrollController,
                  reverse: _config.reverse,
                  shrinkWrap: _config.shrinkWrap,
                  itemCount: itemCount,
                  itemKeyBuilder: (index) => _messageAtItem(index)?.id,

                  // Item Count -> 8 (1 parent, 2 header+footer, 2 top+bottom, 3 messages)
                  // eg:     |Type|         rev(|Index(item)|)     rev(|Index(separator)|)    |Index(item)|    |Index(separator)|
                  //     ParentMessage  ->        7                                             (count-1)
                  //        Separator(ThreadSeparator)          ->           6                                      (count-2)
                  //     Header         ->        6                                             (count-2)
                  //        Separator(Header -> 8??T -> 0||52)  ->           5                                      (count-3)
                  //     TopLoader      ->        5                                             (count-3)
                  //        Separator(0)                        ->           4                                      (count-4)
                  //     Message        ->        4                                             (count-4)
                  //        Separator(2||8)                     ->           3                                      (count-5)
                  //     Message        ->        3                                             (count-5)
                  //        Separator(2||8)                     ->           2                                      (count-6)
                  //     Message        ->        2                                             (count-6)
                  //        Separator(0)                        ->           1                                      (count-7)
                  //     BottomLoader   ->        1                                             (count-7)
                  //        Separator(Footer -> 8??30)          ->           0                                      (count-8)
                  //     Footer         ->        0                                             (count-8)
                  separatorBuilder: (context, i) {
                    if (i == itemCount - 2) {
                      if (widget.parentMessage == null) {
                        return const Empty();
                      }

                      if (widget.builders.threadSeparator != null) {
                        return widget.builders.threadSeparator!(context, widget.parentMessage!);
                      }

                      return ThreadSeparator(parentMessage: widget.parentMessage!);
                    }
                    if (i == itemCount - 3) {
                      if (_config.reverse ? widget.builders.header == null : widget.builders.footer == null) {
                        if (messages.isNotEmpty) {
                          final message = messages.last;
                          return _maybeBuildWithUnreadMessagesSeparator(
                            message: message,
                            separator: _buildDateDivider(message),
                          );
                        }

                        return const Empty();
                      }
                      return const SizedBox(height: 8);
                    }
                    if (i == 0) {
                      if (_config.reverse ? widget.builders.footer == null : widget.builders.header == null) {
                        return const Empty();
                      }
                      return const SizedBox(height: 8);
                    }

                    if (i == 1 || i == itemCount - 4) return const Empty();

                    late final Message message, nextMessage;
                    if (_config.reverse) {
                      message = messages[i - 1];
                      nextMessage = messages[i - 2];
                    } else {
                      message = messages[i - 2];
                      nextMessage = messages[i - 1];
                    }

                    Widget separator;

                    final spacingRules = _resolveSpacingRules(
                      message: message,
                      nextMessage: nextMessage,
                    );

                    if (spacingRules == null) {
                      separator = _buildDateDivider(nextMessage);
                    } else {
                      separator =
                          widget.builders.spacing?.call(context, spacingRules) ??
                          _defaultSpacingWidget(context, spacingRules);
                    }

                    return _maybeBuildWithUnreadMessagesSeparator(
                      message: nextMessage,
                      separator: separator,
                    );
                  },
                  itemBuilder: (context, i) {
                    if (i == itemCount - 1) {
                      if (widget.parentMessage == null) {
                        return const Empty();
                      }
                      return buildParentMessage(widget.parentMessage!);
                    }

                    if (i == itemCount - 2) {
                      if (_config.reverse) {
                        return widget.builders.header?.call(context) ?? const Empty();
                      } else {
                        return widget.builders.footer?.call(context) ?? const Empty();
                      }
                    }

                    if (i == itemCount - 3) {
                      return _buildPaginationLoadingIndicator(
                        context: context,
                        direction: QueryDirection.top,
                      );
                    }

                    if (i == 1) {
                      final loader = _buildPaginationLoadingIndicator(
                        context: context,
                        direction: QueryDirection.bottom,
                      );
                      if (!_config.showTypingIndicator) return loader;
                      return _buildTypingIndicator(context, otherwise: loader);
                    }

                    if (i == 0) {
                      if (_config.reverse) {
                        return widget.builders.footer?.call(context) ?? const Empty();
                      } else {
                        return widget.builders.header?.call(context) ?? const Empty();
                      }
                    }

                    // Offset the index to account for two extra items
                    // (loader and footer) at the bottom of the ListView.
                    final messageIndex = i - 2;
                    final message = messages[messageIndex];

                    return buildMessage(message, messages, messageIndex);
                  },
                ),
              ),
            );
          },
        ),
        if (_config.showFloatingDateDivider)
          Positioned(
            top: math.max(_scaffoldInsets.top, context.streamSpacing.sm),
            child: FloatingDateDivider(
              reverse: _config.reverse,
              fadeNearInlineDivider: _config.fadeFloatingDateDividerNearInline,
              itemPositionListener: _itemPositionListener.itemPositions,
              messageAt: _messageAtItem,
              dateDividerBuilder: switch (widget.builders.floatingDateDivider) {
                final builder? => builder,
                _ => widget.builders.dateDivider,
              },
            ),
          ),
        if (_config.showScrollToBottom)
          if (_isThreadConversation)
            ValueListenableBuilder<bool>(
              valueListenable: _showScrollToBottom,
              child: _buildScrollToBottom(),
              builder: (context, value, child) {
                if (value) return child!;
                return const Empty();
              },
            )
          else
            BetterStreamBuilder<bool>(
              stream: streamChannel!.channel.state!.isUpToDateStream,
              initialData: streamChannel!.channel.state!.isUpToDate,
              builder: (context, snapshot) => ValueListenableBuilder<bool>(
                valueListenable: _showScrollToBottom,
                child: _buildScrollToBottom(),
                builder: (context, value, child) {
                  if (!snapshot || value) return child!;
                  return const Empty();
                },
              ),
            ),
        if (_config.showUnreadIndicator && !_isThreadConversation)
          Positioned(
            top: math.max(_scaffoldInsets.top, context.streamSpacing.sm),
            child: ValueListenableBuilder(
              valueListenable: _unreadController.unreadDivider,
              builder: (context, unread, _) {
                // Gated on the frozen count, not the anchor: the count is
                // known immediately from the baseline `Read`, while the
                // anchor can take a while longer to resolve if top
                // pagination hasn't loaded that far back yet. Waiting for
                // the anchor would mean the pill — the whole point of
                // which is to point at unread content the user hasn't
                // scrolled to — only appeared once they'd already
                // scrolled most of the way there themselves.
                if (unread.count <= 0) return const Empty();
                return ValueListenableBuilder<bool>(
                  valueListenable: _unreadController.hasLaidOut,
                  builder: (context, laidOut, ___) {
                    // Item positions decide whether the boundary is already
                    // on screen, and they only arrive after the first frame
                    // is laid out. Painting before then would flash the pill
                    // for a frame on every channel opened at its first
                    // unread message — which is the default.
                    if (!laidOut) return const Empty();
                    return ValueListenableBuilder<bool>(
                      valueListenable: _unreadController.hasSeenFirstUnread,
                      builder: (context, seen, __) {
                        if (seen) return const Empty();
                        return UnreadIndicatorButton(
                          unreadCount: unread.count,
                          onJumpTap: (_) => _unreadController.onPillJumpTapped(),
                          onDismissTap: _unreadController.onPillDismissTapped,
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
      ],
    );

    final content = _safeArea(top: false, bottom: false, child: child);

    final backgroundColor = StreamMessageListViewTheme.of(context).backgroundColor;
    final backgroundImage = StreamMessageListViewTheme.of(context).backgroundImage;

    if (backgroundColor != null || backgroundImage != null) {
      return DecoratedBox(
        decoration: BoxDecoration(
          color: backgroundColor,
          image: backgroundImage,
        ),
        child: content,
      );
    }

    return content;
  }

  // Default spacing widget between adjacent messages — mirrors the old
  // _defaultSpacingWidgetBuilder static method.
  Widget _defaultSpacingWidget(BuildContext context, List<SpacingType> spacingTypes) {
    final spacing = context.streamSpacing;
    if (spacingTypes.contains(SpacingType.otherUser)) return SizedBox(height: spacing.md);
    if (spacingTypes.contains(SpacingType.timeDiff)) return SizedBox(height: spacing.xs);
    return SizedBox(height: spacing.xxs);
  }

  Widget _buildPaginationLoadingIndicator({
    required BuildContext context,
    required QueryDirection direction,
  }) {
    return MessageListLoadingIndicator(
      direction: direction,
      onRetryPressed: () => _paginateData(direction),
      indicatorBuilder: widget.builders.paginationLoadingIndicator,
    );
  }

  // Shows [otherwise] while nobody is typing, or until the newest messages
  // are loaded.
  Widget _buildTypingIndicator(
    BuildContext context, {
    required Widget otherwise,
  }) {
    return StreamTypingUsersBuilder(
      channel: streamChannel!.channel,
      parentId: widget.parentMessage?.id,
      builder: (context, users) {
        if (users.isEmpty) return otherwise;
        if (!_isThreadConversation && !_upToDate) return otherwise;

        final gap = context.streamSpacing.md;
        return Padding(
          padding: _config.reverse ? .only(top: gap) : .only(bottom: gap),
          child: switch (widget.builders.typingIndicator) {
            final builder? => builder(context, users),
            _ => StreamMessageListTypingIndicator(users: users),
          },
        );
      },
    );
  }

  Widget _buildUnreadMessagesSeparator(int unreadCount) {
    if (widget.builders.unreadMessagesSeparator case final builder?) {
      return builder(context, unreadCount);
    }
    return UnreadMessagesSeparator(unreadCount: unreadCount);
  }

  // Wraps an already-built [separator] with the unread-messages line if
  // [message] happens to be the unread divider's anchor. Defined as a method
  // (rather than a closure inside [separatorBuilder]) so a fresh inner closure
  // isn't allocated for every visible separator on every rebuild.
  Widget _maybeBuildWithUnreadMessagesSeparator({
    required Message message,
    required Widget separator,
  }) {
    if (_isThreadConversation) return separator;
    return ValueListenableBuilder(
      valueListenable: _unreadController.unreadDivider,
      builder: (context, unread, _) {
        if (unread.anchorId != message.id) return separator;
        return ValueListenableBuilder<int>(
          valueListenable: _unreadController.unreadDividerGrowth,
          builder: (context, growth, __) => Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [separator, _buildUnreadMessagesSeparator(unread.count + growth)],
          ),
        );
      },
    );
  }

  Future<void> _paginateData(QueryDirection direction) {
    return _messageListController.paginateData!(direction: direction);
  }

  Future<void> scrollToBottomDefaultTapAction(int unreadCount) async {
    // If the channel is not up to date, reload it before scrolling so the
    // latest messages are in the rendered list, then wait one frame for
    // the BetterStreamBuilder rebuild to flush.
    if (!_upToDate) {
      await streamChannel!.reloadChannel();
      if (!mounted) return;
      await WidgetsBinding.instance.endOfFrame;
      if (!mounted) return;
    }

    if (_scrollController case final controller? when controller.isAttached) {
      return controller.scrollTo(index: 0);
    }
  }

  // Determines the applicable [SpacingType]s between two adjacent messages.
  //
  // Returns `null` when the messages fall on different days, indicating a
  // date divider should be shown instead of spacing.
  //
  // Otherwise, evaluates multiple conditions and returns the list of spacing
  // rules that apply. If no specific rule matches, [SpacingType.defaultSpacing]
  // is returned.
  //
  // The rules are evaluated in the following order:
  // - [SpacingType.timeDiff] — messages are more than a minute apart.
  // - [SpacingType.otherUser] — messages belong to different groups. A group
  //   boundary is forced when either message is a system or moderated message,
  //   or when only one of them failed.
  // - [SpacingType.thread] — the current message is part of a thread.
  // - [SpacingType.deleted] — the current message has been deleted.
  List<SpacingType>? _resolveSpacingRules({
    required Message message,
    required Message nextMessage,
  }) {
    final createdAt = message.createdAt.toLocal();
    final nextCreatedAt = nextMessage.createdAt.toLocal();

    // Different days — a date divider is needed instead of spacing.
    if (!createdAt.isSame(nextCreatedAt, unit: .day)) return null;

    // Time-based: messages are more than a minute apart.
    final hasTimeDiff = !createdAt.isSame(nextCreatedAt, unit: .minute);

    // System messages always form their own group.
    final isSystem = message.isSystem || nextMessage.isSystem;
    // Moderated (non-bounced error) messages always form their own group.
    final isModerated = (message.isError && !message.isBounced) || (nextMessage.isError && !nextMessage.isBounced);

    // A failed message never groups with one that did not fail.
    final onlyOneFailed = message.state.isFailed != nextMessage.state.isFailed;

    // Two messages are from the same user group only if they share the same
    // sender and none of the checks above separates them.
    final isSameSender = message.user!.id == nextMessage.user?.id;
    final isNextUserSame = isSameSender && !isSystem && !isModerated && !onlyOneFailed;

    // Thread messages shown in channel are part of a thread.
    final isPartOfThread = message.replyCount! > 0 || message.showInChannel == true;

    final rules = [
      if (hasTimeDiff) SpacingType.timeDiff,
      if (!isNextUserSame) SpacingType.otherUser,
      if (isPartOfThread) SpacingType.thread,
      if (message.isDeleted) SpacingType.deleted,
    ];

    return rules.isEmpty ? [SpacingType.defaultSpacing] : rules;
  }

  // The message shown by the list item at [index], or null for a fixed slot.
  Message? _messageAtItem(int index) {
    // Layout (see the comment block in [_buildListView]): indices 0/1 and the
    // top 3 indices are fixed slots (footer, loaders, header, parent message).
    // Anything in between is a message at `messages[index - 2]`.
    final messageIndex = index - 2;
    if (messageIndex < 0) return null;
    if (messageIndex >= messages.length) return null;
    return messages[messageIndex];
  }

  Widget _buildDateDivider(Message message) {
    final createdAt = message.createdAt.toLocal();
    return switch (widget.builders.dateDivider) {
      final builder? => builder(createdAt),
      _ => StreamDateDivider(dateTime: createdAt),
    };
  }

  Widget buildParentMessage(Message message) {
    final props = StreamMessageItemProps(
      message: message,
      swipeToReply: _config.swipeToReply,
      onThreadTap: _onThreadTap,
      onMessageTap: widget.onMessageTap,
      onMessageLongPress: widget.onMessageLongPress,
      onEditMessageTap: widget.onEditMessageTap,
      onReplyTap: widget.onReplyTap,
      onUserAvatarTap: widget.onUserAvatarTap,
      onReactionsTap: widget.onReactionsTap,
      onReactionTap: widget.onReactionTap,
      onReactionLongPress: widget.onReactionLongPress,
      onMessageMarkTap: widget.onMessageMarkTap,
      onQuotedMessageTap: widget.onQuotedMessageTap,
      onMessageLinkTap: widget.onMessageLinkTap,
      onUserMentionTap: widget.onUserMentionTap,
      onMentionTap: widget.onMentionTap,
    );

    final userId = StreamChat.of(context).currentUser!.id;

    final layout = StreamMessageLayoutData(
      stackPosition: .single,
      alignment: message.user?.id == userId ? .end : .start,
      listKind: _isThreadConversation ? .thread : .channel,
    );

    return MemoizedBuilder(
      dependencies: (props, layout, widget.builders.parentMessage),
      builder: (context) => _maybeWrapWithHighlight(
        message: message,
        child: StreamMessageLayout(
          data: layout.copyWith(contentKind: resolveContentKind(message)),
          child: Builder(
            builder: (context) => switch (widget.builders.parentMessage) {
              final builder? => builder.call(context, message, props),
              _ => StreamMessageItem.fromProps(props: props),
            },
          ),
        ),
      ),
    );
  }

  Widget _buildScrollToBottom() {
    return ValueListenableBuilder<int>(
      valueListenable: _unreadController.scrollToBottomBadge,
      builder: (_, badgeCount, __) {
        if (widget.builders.scrollToBottomButton case final builder?) {
          return builder(badgeCount, scrollToBottomDefaultTapAction);
        }

        final showUnreadCount = badgeCount > 0;

        Widget button = StreamButton.icon(
          style: .secondary,
          type: .outline,
          size: .medium,
          isFloating: true,
          icon: switch (_config.reverse) {
            true => Icon(context.streamIcons.arrowDown),
            false => Icon(context.streamIcons.arrowUp),
          },
          onPressed: () => scrollToBottomDefaultTapAction(badgeCount),
        );

        if (showUnreadCount && _config.showUnreadCountOnScrollToBottom) {
          button = StreamBadgeNotification(
            label: '${badgeCount > 99 ? '99+' : badgeCount}',
            child: button,
          );
        }

        return PositionedDirectional(
          bottom: math.max(_scaffoldInsets.bottom, context.streamSpacing.md),
          end: context.streamSpacing.md,
          child: button,
        );
      },
    );
  }

  Widget buildSystemMessage(Message message) {
    if (widget.builders.systemMessage case final builder?) {
      return builder(context, message);
    }
    return StreamSystemMessage(
      message: message,
      onMessageTap: widget.onSystemMessageTap,
    );
  }

  Widget buildModeratedMessage(Message message) {
    if (widget.builders.moderatedMessage case final builder?) {
      return builder(context, message);
    }
    return StreamModeratedMessage(
      message: message,
      onMessageTap: widget.onModeratedMessageTap,
    );
  }

  Widget buildEphemeralMessage(Message message) {
    if (widget.builders.ephemeralMessage case final builder?) {
      return builder(context, message);
    }
    return StreamEphemeralMessage(
      message: message,
      onMessageTap: widget.onEphemeralMessageTap,
    );
  }

  Widget buildMessage(Message message, List<Message> messages, int index) {
    if (message.isSystem) {
      return buildSystemMessage(message);
    }

    if (message.isEphemeral) {
      return buildEphemeralMessage(message);
    }

    if (message.isError && !message.isBounced) {
      return buildModeratedMessage(message);
    }

    final nextMessage = index - 1 >= 0 ? messages[index - 1] : null;
    final prevMessage = index + 1 < messages.length ? messages[index + 1] : null;
    final userId = StreamChat.of(context).currentUser!.id;

    final props = StreamMessageItemProps(
      message: message,
      swipeToReply: _config.swipeToReply,
      onThreadTap: _onThreadTap,
      onViewInChannelTap: _isThreadConversation ? widget.onViewInChannelTap ?? _popToMessage : null,
      onMessageTap: widget.onMessageTap,
      onMessageLongPress: widget.onMessageLongPress,
      onEditMessageTap: widget.onEditMessageTap,
      onReplyTap: widget.onReplyTap,
      onUserAvatarTap: widget.onUserAvatarTap,
      onReactionsTap: widget.onReactionsTap,
      onReactionTap: widget.onReactionTap,
      onReactionLongPress: widget.onReactionLongPress,
      onMessageMarkTap: widget.onMessageMarkTap,
      onMessageLinkTap: widget.onMessageLinkTap,
      onUserMentionTap: widget.onUserMentionTap,
      onMentionTap: widget.onMentionTap,
      onQuotedMessageTap: widget.onQuotedMessageTap ?? _onQuotedMessageTap,
    );

    // The content kind follows from the message in [props], so it is resolved
    // only when the row rebuilds.
    final layout = StreamMessageLayoutData(
      stackPosition: computeStackPosition(message: message, previous: prevMessage, next: nextMessage),
      alignment: message.user?.id == userId ? .end : .start,
      listKind: _isThreadConversation ? .thread : .channel,
    );

    return MemoizedBuilder(
      dependencies: (props, layout, widget.messageBuilder),
      builder: (context) => _maybeWrapWithHighlight(
        message: message,
        child: StreamMessageLayout(
          data: layout.copyWith(contentKind: resolveContentKind(message)),
          child: Builder(
            builder: (context) => switch (widget.messageBuilder) {
              final builder? => builder.call(context, message, props),
              // Keyed by message id so per-message local state (e.g. in the
              // content/attachments/leading widgets) stays attached to the
              // correct message when pagination prepends older messages and
              // shifts every already-rendered item's index, rather than leaking
              // onto whatever message next occupies the same position.
              _ => StreamMessageItem.fromProps(key: ValueKey(message.id), props: props),
            },
          ),
        ),
      ),
    );
  }

  // Methods rather than closures, so rows built from them compare equal.
  void _popToMessage(Message message) => Navigator.of(context).pop(message.id);
  void _onQuotedMessageTap(Message quoted) => _openQuotedMessage(quoted).ignore();

  // A reply that lives only in its thread isn't in the channel list, so open
  // the thread instead of scrolling.
  Future<void> _openQuotedMessage(Message quoted) async {
    final onThreadTap = _onThreadTap;
    final parentId = quoted.parentId;
    final isThreadOnlyReply = parentId != null && quoted.showInChannel != true;
    if (onThreadTap != null && isThreadOnlyReply && !_isThreadConversation) {
      final result = await streamChannel!.getMessage(parentId);
      if (!mounted) return;
      result.fold(
        onSuccess: (parent) => onThreadTap(parent, quoted),
        onFailure: (error, stackTrace) => debugPrint('Error while fetching message: $error, $stackTrace'),
      );
      return;
    }

    await _scrollToMessage(messageId: quoted.id);
  }

  // A user scroll cancels the jump to a thread reply that hasn't loaded yet.
  bool _onUserScroll(UserScrollNotification notification) {
    final isListScroll = notification.depth == 0;
    final isUserScroll = notification.direction != ScrollDirection.idle;
    if (isListScroll && isUserScroll) _pendingThreadMessageId = null;
    return false;
  }

  void _handleItemPositionsChanged() {
    if (!mounted) return;

    final itemPositions = _itemPositionListener.itemPositions.value;
    if (itemPositions.isEmpty) return;

    // Index of the last item in the list view is 2 as 1 is the progress
    // indicator and 0 is the footer.
    const lastItemIndex = 2;
    final lastItemPosition = itemPositions.firstWhereOrNull(
      (position) => position.index == lastItemIndex,
    );

    var isLastItemFullyVisible = false;
    if (lastItemPosition != null) {
      // Fully visible = its leading edge (reversed) sits within the visible
      // content (>= 0), not merely within the raw viewport — so an item behind
      // the floating composer counts as hidden and the scroll-to-bottom shows.
      isLastItemFullyVisible = (lastItemPosition.contentLeadingEdge ?? lastItemPosition.itemLeadingEdge) >= 0;
    }

    _showScrollToBottom.value = !isLastItemFullyVisible;
    _unreadController.handleItemPositionsChanged(
      itemPositions,
      isAtBottom: isLastItemFullyVisible,
    );
  }

  void _getOnThreadTap() {
    _onThreadTap = switch ((widget.onThreadTap, widget.threadBuilder)) {
      // Case 1: widget.onThreadTap is provided.
      // The created callback will use widget.onThreadTap, passing the result
      // of widget.threadBuilder (if provided) as the second argument.
      (final onThreadTap?, final threadBuilder) => (Message parentMessage, Message? threadMessage) {
        var threadPage = threadBuilder?.call(context, parentMessage);
        if (threadPage != null && threadMessage != null) {
          threadPage = _ThreadHighlightScope(messageId: threadMessage.id, child: threadPage);
        }

        onThreadTap(parentMessage, threadPage);
      },
      // Case 2: widget.onThreadTap is null, but widget.threadBuilder is provided.
      // The created callback will perform the default navigation action,
      // using widget.threadBuilder to build the thread page.
      (null, final threadBuilder?) => (Message parentMessage, Message? threadMessage) async {
        Widget threadPage = StreamChatConfiguration(
          // This is needed to provide the nearest reaction icons to the
          // ReactionDetailSheet.
          data: StreamChatConfiguration.of(context),
          child: StreamChannel.value(
            channel: streamChannel!.channel,
            child: BetterStreamBuilder<Message>(
              initialData: parentMessage,
              stream: streamChannel!.channel.state?.messagesStream.mapNotNull(
                (it) => it.firstWhereOrNull((m) => m.id == parentMessage.id),
              ),
              builder: (_, data) => threadBuilder(context, data),
            ),
          ),
        );

        if (threadMessage != null) {
          threadPage = _ThreadHighlightScope(
            messageId: threadMessage.id,
            child: threadPage,
          );
        }

        final result = await Navigator.of(context).push<String>(
          MaterialPageRoute(builder: (_) => threadPage),
        );

        if (result != null && mounted) {
          _scrollToMessage(messageId: result);
        }
      },
      _ => null,
    };
  }
}

// Inherits the message id that an opening thread page should highlight on first render.
class _ThreadHighlightScope extends InheritedWidget {
  const _ThreadHighlightScope({
    required this.messageId,
    required super.child,
  });

  final String messageId;

  static String? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_ThreadHighlightScope>()?.messageId;
  }

  @override
  bool updateShouldNotify(_ThreadHighlightScope oldWidget) => messageId != oldWidget.messageId;
}
