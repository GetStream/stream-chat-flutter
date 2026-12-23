import 'dart:async';
import 'dart:math';

import 'package:stream_chat/stream_chat.dart' hide Success;

import 'paged_value_notifier.dart';
import 'stream_channel_list_event_handler.dart';

/// The default channel page limit to load.
const defaultChannelPagedLimit = 10;

const _kDefaultBackendPaginationLimit = 30;

/// A controller for a Channel list.
///
/// This class lets you perform tasks such as:
/// * Load initial data.
/// * Use channel events handlers.
/// * Load more data using [loadMore].
/// * Replace the previously loaded channels.
/// * Return/Create a new channel and start watching it.
/// * Pause and Resume all subscriptions added to this composite.
class StreamChannelListController extends PagedValueNotifier<int, Channel> {
  /// Creates a Stream channel list controller.
  ///
  /// * `client` is the Stream chat client to use for the channels list.
  ///
  /// * `channelEventHandlers` is the channel events to use for the channels
  /// list. This class can be mixed in or extended to create custom overrides.
  /// See [StreamChannelListEventHandler] for advice.
  ///
  /// * `filter` is the query filters to use.
  ///
  /// * `sort` is the sorting used for the channels matching the filters.
  ///
  /// * `predefinedFilter` is the name of the server-defined filter. If set, it
  /// takes precedence over [filter] and [channelStateSort].
  ///
  /// `* filterValues` are the values used to interpolate placeholders in the
  /// [predefinedFilter] filter definition on the server.
  ///
  /// * `sortValues` are the values used to interpolate placeholders in the
  /// [predefinedFilter] sort definition on the server.
  ///
  /// * `presence` sets whether you'll receive user presence updates via the
  /// websocket events.
  ///
  /// * `limit` is the limit to apply to the channel list.
  ///
  /// * `messageLimit` is the number of messages to fetch in each channel.
  ///
  /// * `memberLimit` is the number of members to fetch in each channel.
  StreamChannelListController({
    required this.client,
    StreamChannelListEventHandler? eventHandler,
    this.filter,
    List<ChannelSort>? channelStateSort,
    this.predefinedFilter,
    this.filterValues,
    this.sortValues,
    this.presence = true,
    this.limit = defaultChannelPagedLimit,
    this.messageLimit,
    this.memberLimit,
    this.includeActiveMemberCount = false,
    this.includeScheduledMessages = false,
  }) : _eventHandler = eventHandler ?? StreamChannelListEventHandler(),
       channelStateSort = channelStateSort ?? ChannelSort.defaultSort,
       super(const PagedValue.loading());

  /// Creates a [StreamChannelListController] from the passed [value].
  StreamChannelListController.fromValue(
    super.value, {
    required this.client,
    StreamChannelListEventHandler? eventHandler,
    this.filter,
    List<ChannelSort>? channelStateSort,
    this.predefinedFilter,
    this.filterValues,
    this.sortValues,
    this.presence = true,
    this.limit = defaultChannelPagedLimit,
    this.messageLimit,
    this.memberLimit,
    this.includeActiveMemberCount = false,
    this.includeScheduledMessages = false,
  }) : _eventHandler = eventHandler ?? StreamChannelListEventHandler(),
       channelStateSort = channelStateSort ?? ChannelSort.defaultSort;

  /// The client to use for the channels list.
  final StreamChatClient client;

  /// The channel event handlers to use for the channels list.
  final StreamChannelListEventHandler _eventHandler;

  /// The query filters to use.
  ///
  /// You can query on any of the custom fields you've defined on the [Channel].
  ///
  /// You can also filter other built-in channel fields.
  final ChannelFilter? filter;

  /// The sorting used for the channels matching the filters.
  ///
  /// Sorting is based on field and direction, multiple sorting options
  /// can be provided.
  ///
  /// You can sort based on last_updated, last_message_at, updated_at,
  /// created_at or member_count.
  ///
  /// Direction can be ascending or descending.
  ///
  /// Defaults to [ChannelSort.defaultSort]; pass [ChannelSort.empty] to leave
  /// the ordering to the API.
  final List<ChannelSort> channelStateSort;

  /// The sort actually applied to incoming events. Seeded from
  /// [channelStateSort] and overwritten whenever a query response carries a
  /// resolved [PredefinedFilter.sort], so event-driven inserts keep matching
  /// the server-resolved order even when callers only specify
  /// [predefinedFilter].
  late List<ChannelSort> _resolvedChannelStateSort = channelStateSort;

  /// Identifier of a server-side predefined filter to query channels with.
  ///
  /// When set, the server resolves the preset and returns the materialized
  /// channels. [filterValues] and [sortValues] interpolate placeholders in
  /// the preset definition.
  final String? predefinedFilter;

  /// Values used to interpolate placeholders in the [predefinedFilter]
  /// filter definition on the server.
  final Map<String, Object?>? filterValues;

  /// Values used to interpolate placeholders in the [predefinedFilter]
  /// sort definition on the server.
  final Map<String, Object?>? sortValues;

  /// If true you’ll receive user presence updates via the websocket events
  final bool presence;

  /// The limit to apply to the channel list. The default is set to
  /// [defaultChannelPagedLimit].
  final int limit;

  /// Number of messages to fetch in each channel.
  final int? messageLimit;

  /// Number of members to fetch in each channel.
  final int? memberLimit;

  /// Whether the channels this controller loads carry their
  /// [Channel.activeMemberCount].
  ///
  /// Applies to every page and every refresh. Defaults to false.
  final bool includeActiveMemberCount;

  /// Whether the current user's scheduled messages are loaded with the
  /// channels.
  ///
  /// If true, [ClientState.scheduledMessages] lists them for every channel
  /// this controller loads, on every page and every refresh. Defaults to
  /// false.
  final bool includeScheduledMessages;

  @override
  set value(PagedValue<int, Channel> newValue) {
    super.value = newValue.maybeMap(
      orElse: () => newValue,
      (success) => success.copyWith(
        items: success.items.sortedWith(_compareByState),
      ),
    );
  }

  // A channel loses its state when it is disposed — a client disconnect or
  // logout, or a channel-removal event racing an in-flight query. It is no
  // longer a row the list can order, so it goes last rather than wherever the
  // leading field's null ordering would put it.
  int _compareByState(Channel a, Channel b) {
    final aState = a.state?.channelState;
    final bState = b.state?.channelState;

    // Handle disposed channels first, independent of sort direction.
    if (aState == null && bState == null) return 0;
    if (aState == null) return 1;
    if (bState == null) return -1;

    return _resolvedChannelStateSort.compare(aState, bState);
  }

  @override
  Future<void> doInitialLoad() async {
    final limit = min(
      this.limit * defaultInitialPagedLimitMultiplier,
      _kDefaultBackendPaginationLimit,
    );
    try {
      await for (final result in client.queryChannelsWithResult(
        filter: filter,
        channelStateSort: _resolvedChannelStateSort,
        predefinedFilter: predefinedFilter,
        filterValues: filterValues,
        sortValues: sortValues,
        memberLimit: memberLimit,
        messageLimit: messageLimit,
        presence: presence,
        includeActiveMemberCount: includeActiveMemberCount,
        includeScheduledMessages: includeScheduledMessages,
        paginationParams: PaginationParams(limit: limit),
      )) {
        _resolveSort(result);
        final channels = result.channels;
        final nextKey = channels.length < limit ? null : channels.length;
        value = PagedValue(
          items: channels,
          nextPageKey: nextKey,
        );
      }
      // start listening to events
      if (disposed) return;
      _subscribeToChannelListEvents();
    } on StreamChatException catch (error) {
      value = PagedValue.error(error);
    } catch (error) {
      final chatError = StreamClientException(message: 'Failed to load channels', cause: error);
      value = PagedValue.error(chatError);
    }
  }

  @override
  Future<void> loadMore(int nextPageKey) async {
    final previousValue = value.asSuccess;

    try {
      await for (final result in client.queryChannelsWithResult(
        filter: filter,
        channelStateSort: _resolvedChannelStateSort,
        predefinedFilter: predefinedFilter,
        filterValues: filterValues,
        sortValues: sortValues,
        memberLimit: memberLimit,
        messageLimit: messageLimit,
        presence: presence,
        includeActiveMemberCount: includeActiveMemberCount,
        includeScheduledMessages: includeScheduledMessages,
        paginationParams: PaginationParams(limit: limit, offset: nextPageKey),
      )) {
        final channels = result.channels;
        final previousItems = previousValue.items;
        final newItems = previousItems + channels;
        final nextKey = channels.length < limit ? null : newItems.length;
        value = PagedValue(
          items: newItems,
          nextPageKey: nextKey,
        );
      }
    } on StreamChatException catch (error) {
      value = previousValue.copyWith(error: error);
    } catch (error) {
      final chatError = StreamClientException(message: 'Failed to load more channels', cause: error);
      value = previousValue.copyWith(error: chatError);
    }
  }

  void _resolveSort(QueryChannelsResult result) {
    final resolved = result.predefinedFilter;
    // Update the active sort only when predefinedFilter is present,
    // otherwise use the initially set sort.
    if (resolved == null) return;
    _resolvedChannelStateSort = resolved.effectiveSort;
  }

  @override
  Future<void> refresh({bool resetValue = true}) {
    if (resetValue) _resolvedChannelStateSort = channelStateSort;
    return super.refresh(resetValue: resetValue);
  }

  /// Replaces the previously loaded channels with the passed [channels].
  set channels(List<Channel> channels) {
    if (value.isSuccess) {
      final currentValue = value.asSuccess;
      value = currentValue.copyWith(items: channels);
    } else {
      value = PagedValue(items: channels);
    }
  }

  /// Returns the channel of [type] with the id [id] and starts watching it,
  /// creating the channel first if it does not exist.
  Future<Result<Channel>> getChannel({
    required String id,
    required String type,
  }) async {
    final channel = client.channel(type, id: id);
    final result = await channel.watch();
    return result.map((_) => channel);
  }

  /// Leaves the [channel] and updates the list.
  Future<Result<UpdateChannelResponse>> leaveChannel(Channel channel) {
    final user = client.state.currentUser;
    assert(user != null, 'You must be logged in to leave a channel.');
    return channel.removeMembers([user!.id]);
  }

  /// Deletes the [channel] and updates the list.
  Future<Result<DeleteChannelResponse>> deleteChannel(Channel channel) => channel.delete();

  /// Mutes the [channel] for the current user.
  ///
  /// The mute lasts until it is removed.
  Future<Result<void>> muteChannel(Channel channel) => channel.mute();

  /// Removes the current user's mute on the [channel].
  Future<Result<void>> unmuteChannel(Channel channel) => channel.unmute();

  /// Event listener, which can be set in order to listen
  /// [client] web-socket events.
  ///
  /// Return `true` if the event is handled. Return `false` to
  /// allow the event to be handled internally.
  bool Function(Event event)? eventListener;

  StreamSubscription<Event>? _channelEventSubscription;

  // Subscribes to the channel list events.
  void _subscribeToChannelListEvents() {
    if (_channelEventSubscription != null) {
      _unsubscribeFromChannelListEvents();
    }

    _channelEventSubscription = client.on().listen((event) {
      // Only handle the event if the value is in success state.
      if (value.isNotSuccess) return;

      // Returns early if the event is already handled by the listener.
      if (eventListener?.call(event) ?? false) return;

      final eventType = event.type;
      if (eventType == EventType.channelDeleted || eventType == EventType.notificationChannelDeleted) {
        _eventHandler.onChannelDeleted(event, this);
      } else if (eventType == EventType.channelHidden) {
        _eventHandler.onChannelHidden(event, this);
      } else if (eventType == EventType.channelTruncated) {
        _eventHandler.onChannelTruncated(event, this);
      } else if (eventType == EventType.channelUpdated) {
        _eventHandler.onChannelUpdated(event, this);
      } else if (eventType == EventType.channelVisible) {
        _eventHandler.onChannelVisible(event, this);
      } else if (eventType == EventType.connectionRecovered) {
        _eventHandler.onConnectionRecovered(event, this);
      } else if (eventType == EventType.messageNew) {
        _eventHandler.onMessageNew(event, this);
      } else if (eventType == EventType.notificationAddedToChannel) {
        _eventHandler.onNotificationAddedToChannel(event, this);
      } else if (eventType == EventType.notificationMessageNew) {
        _eventHandler.onNotificationMessageNew(event, this);
      } else if (eventType == EventType.notificationRemovedFromChannel) {
        _eventHandler.onNotificationRemovedFromChannel(event, this);
      } else if (eventType == EventType.userPresenceChanged || eventType == EventType.userUpdated) {
        _eventHandler.onUserPresenceChanged(event, this);
      } else if (eventType == EventType.memberUpdated) {
        _eventHandler.onMemberUpdated(event, this);
      }
    });
  }

  // Unsubscribes from all channel list events.
  void _unsubscribeFromChannelListEvents() {
    if (_channelEventSubscription != null) {
      _channelEventSubscription!.cancel();
      _channelEventSubscription = null;
    }
  }

  /// Pauses all subscriptions added to this composite.
  void pauseEventsSubscription([Future<void>? resumeSignal]) {
    _channelEventSubscription?.pause(resumeSignal);
  }

  /// Resumes all subscriptions added to this composite.
  void resumeEventsSubscription() {
    _channelEventSubscription?.resume();
  }

  @override
  void dispose() {
    _unsubscribeFromChannelListEvents();
    super.dispose();
  }
}
