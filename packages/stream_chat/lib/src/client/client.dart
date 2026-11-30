/// @docImport '../core/models/channel_config.dart';
/// @docImport '../core/models/channel_model.dart';
/// @docImport '../core/models/predefined_filter.dart';
library;

import 'dart:async';

import 'package:collection/collection.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:rxdart/rxdart.dart';
import 'package:stream_core/stream_core.dart'
    show
        ApiErrorInterceptor,
        ApiKeyInterceptor,
        AuthInterceptor,
        ConnectionIdInterceptor,
        CurrentPlatform,
        Failure,
        HeadersInterceptor,
        InFlightCache,
        LocationCoordinate,
        LoggingInterceptor,
        MutableEventEmitter,
        PatternMatching,
        Result,
        SortedListExtensions,
        Standard,
        StreamClientException,
        StreamCoreHttpClient,
        StreamException,
        StreamLogConfig,
        StreamLogger,
        Success,
        SystemEnvironment,
        SystemEnvironmentManager,
        TokenManager,
        TokenProvider,
        UploadedFile,
        UserToken,
        WebSocketProvider,
        WsEvent,
        runSafely;
import 'package:synchronized/synchronized.dart';

import '../../open_api/api.dart' show DefaultApi, WSEvent;
import '../../version.dart';
import '../core/api/attachment_file_uploader.dart';
import '../core/api/requests.dart';
import '../core/api/responses.dart';
import '../core/api/stream_chat_api.dart';
import '../core/error/stream_chat_exception.dart';
import '../core/http/interceptor/additional_headers_interceptor.dart';
import '../core/http/stream_http_client.dart';
import '../core/models/app_settings.dart';
import '../core/models/attachment_file.dart';
import '../core/models/banned_user.dart';
import '../core/models/channel_state.dart';
import '../core/models/draft.dart';
import '../core/models/draft_message.dart';
import '../core/models/events/channel_events.dart';
import '../core/models/events/chat_event.dart';
import '../core/models/events/connection_events.dart';
import '../core/models/events/location_events.dart';
import '../core/models/events/member_events.dart';
import '../core/models/events/notification_events.dart';
import '../core/models/events/push_preference_events.dart';
import '../core/models/events/user_events.dart';
import '../core/models/location.dart';
import '../core/models/member.dart';
import '../core/models/message.dart';
import '../core/models/message_delete_scope.dart';
import '../core/models/message_reminder.dart';
import '../core/models/own_user.dart';
import '../core/models/poll.dart';
import '../core/models/poll_option.dart';
import '../core/models/poll_vote.dart';
import '../core/models/push_preference.dart';
import '../core/models/push_provider.dart';
import '../core/models/reaction.dart';
import '../core/models/request/channel_member_data.dart';
import '../core/models/request/create_channel_data.dart';
import '../core/models/request/message_delivery.dart';
import '../core/models/request/thread_options.dart';
import '../core/models/request/update_channel_data.dart';
import '../core/models/request/update_user_partial_request.dart';
import '../core/models/response/add_user_group_members_response.dart';
import '../core/models/response/app_settings_response.dart';
import '../core/models/response/block_user_response.dart';
import '../core/models/response/channel_state_response.dart';
import '../core/models/response/create_draft_response.dart';
import '../core/models/response/create_reminder_response.dart';
import '../core/models/response/create_user_group_response.dart';
import '../core/models/response/delete_channel_response.dart';
import '../core/models/response/delete_message_response.dart';
import '../core/models/response/delete_reaction_response.dart';
import '../core/models/response/delete_reminder_response.dart';
import '../core/models/response/event_response.dart';
import '../core/models/response/get_blocked_users_response.dart';
import '../core/models/response/get_draft_response.dart';
import '../core/models/response/get_many_messages_response.dart';
import '../core/models/response/get_message_response.dart';
import '../core/models/response/get_reactions_response.dart';
import '../core/models/response/get_replies_response.dart';
import '../core/models/response/get_thread_response.dart';
import '../core/models/response/get_unread_count_response.dart';
import '../core/models/response/get_user_group_response.dart';
import '../core/models/response/hide_channel_response.dart';
import '../core/models/response/list_devices_response.dart';
import '../core/models/response/list_user_groups_response.dart';
import '../core/models/response/mark_delivered_response.dart';
import '../core/models/response/mark_read_response.dart';
import '../core/models/response/og_attachment_response.dart';
import '../core/models/response/poll_option_response.dart';
import '../core/models/response/poll_response.dart';
import '../core/models/response/poll_vote_response.dart';
import '../core/models/response/query_channels_response.dart';
import '../core/models/response/query_drafts_response.dart';
import '../core/models/response/query_members_response.dart';
import '../core/models/response/query_poll_votes_response.dart';
import '../core/models/response/query_polls_response.dart';
import '../core/models/response/query_reactions_response.dart';
import '../core/models/response/query_reminders_response.dart';
import '../core/models/response/query_threads_response.dart';
import '../core/models/response/query_users_response.dart';
import '../core/models/response/remove_user_group_members_response.dart';
import '../core/models/response/search_messages_response.dart';
import '../core/models/response/search_roles_response.dart';
import '../core/models/response/search_user_groups_response.dart';
import '../core/models/response/send_action_response.dart';
import '../core/models/response/send_message_response.dart';
import '../core/models/response/send_reaction_response.dart';
import '../core/models/response/shared_location_response.dart';
import '../core/models/response/shared_locations_response.dart';
import '../core/models/response/show_channel_response.dart';
import '../core/models/response/translate_message_response.dart';
import '../core/models/response/truncate_channel_response.dart';
import '../core/models/response/unblock_user_response.dart';
import '../core/models/response/update_channel_partial_response.dart';
import '../core/models/response/update_channel_response.dart';
import '../core/models/response/update_member_partial_response.dart';
import '../core/models/response/update_message_partial_response.dart';
import '../core/models/response/update_message_response.dart';
import '../core/models/response/update_reminder_response.dart';
import '../core/models/response/update_thread_partial_response.dart';
import '../core/models/response/update_user_group_response.dart';
import '../core/models/response/update_users_response.dart';
import '../core/models/role_type.dart';
import '../core/models/scheduled_message.dart';
import '../core/models/thread.dart';
import '../core/models/translation_language.dart';
import '../core/models/user.dart';
import '../core/models/user_block.dart';
import '../core/util/extension.dart';
import '../core/util/immutable_collection_subjects.dart';
import '../core/util/utils.dart';
import '../db/chat_persistence_client.dart';
import '../event_type.dart';
import '../repository/app_settings_repository.dart';
import '../repository/channels_repository.dart';
import '../repository/devices_repository.dart';
import '../repository/general_repository.dart';
import '../repository/mapper/events_mapper.dart';
import '../repository/messages_repository.dart';
import '../repository/moderation_repository.dart';
import '../repository/polls_repository.dart';
import '../repository/reminders_repository.dart';
import '../repository/roles_repository.dart';
import '../repository/threads_repository.dart';
import '../repository/user_groups_repository.dart';
import '../repository/users_repository.dart';
import '../ws/connect_request.dart';
import '../ws/connection_manager.dart';
import '../ws/connection_status.dart';
import '../ws/events/event_resolvers.dart' as event_resolvers;
import '../ws/events/events.dart';
import 'app_settings_manager.dart';
import 'channel/channel.dart';
import 'channel_delivery_reporter.dart';
import 'live_location_expiration_scheduler.dart';
import 'moderation_client.dart';
import 'query_channels_result.dart';
import 'retry_policy.dart';
import 'scheduled_messages/scheduled_message_list_state.dart';
import 'scheduled_messages/scheduled_message_manager.dart';
import 'scheduled_messages/scheduled_messages_query.dart';
import 'sync_manager.dart';

/// The official Dart client for Stream Chat,
/// a service for building chat applications.
/// This library can be used on any Dart project and on both mobile and web apps
/// with Flutter.
///
/// You can sign up for a Stream account at https://getstream.io/chat/
///
/// The Chat client will manage API call, event handling and manage the
/// WebSocket connection to Stream Chat.
///
/// ```dart
/// final client = StreamChatClient("stream-chat-api-key");
/// ```
class StreamChatClient {
  /// Create a client instance with default options.
  /// You should only create the client once and re-use it across your
  /// application.
  StreamChatClient(
    String apiKey, {
    this.logConfig = const StreamLogConfig(),
    RetryPolicy? retryPolicy,
    String? baseURL,
    String? baseWsUrl,
    Duration connectTimeout = kDefaultConnectTimeout,
    Duration receiveTimeout = kDefaultReceiveTimeout,
    StreamChatApi? chatApi,
    @internal DefaultApi? defaultApi,
    @visibleForTesting WebSocketProvider? wsProvider,
    AttachmentFileUploaderProvider attachmentFileUploaderProvider = StreamAttachmentFileUploader.new,
    Iterable<Interceptor>? chatApiInterceptors,
    HttpClientAdapter? httpClientAdapter,
    this.recoverStateOnReconnect = true,
    this.isLocalUnreadCountEnabled = false,
  }) {
    StreamLogger.configure(logConfig);

    logger.i(() => 'Initiating new StreamChatClient');

    final options = StreamHttpClientOptions(
      baseUrl: baseURL,
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
    );

    _chatApi =
        chatApi ??
        StreamChatApi(
          apiKey,
          options: options,
          tokenManager: _tokenManager,
          connectionId: () => _connection.connectionId,
          systemEnvironmentManager: _systemEnvironmentManager,
          interceptors: chatApiInterceptors,
          httpClientAdapter: httpClientAdapter,
        );

    // Interceptors are added after construction because `AuthInterceptor`
    // replays requests through the client it is given.
    httpClient =
        StreamCoreHttpClient(
          options: BaseOptions(
            baseUrl: options.baseUrl,
            connectTimeout: options.connectTimeout,
            receiveTimeout: options.receiveTimeout,
            queryParameters: options.queryParameters,
            headers: options.headers,
          ),
          httpClientAdapter: httpClientAdapter,
        ).apply(
          (client) => client.interceptors.addAll([
            ApiKeyInterceptor(apiKey),
            const AdditionalHeadersInterceptor(),
            HeadersInterceptor(_systemEnvironmentManager),
            AuthInterceptor(client, _tokenManager, tag: 'SCh:HttpAuth'),
            ConnectionIdInterceptor(() => _connection.connectionId),
            const ApiErrorInterceptor(),
            ...chatApiInterceptors ?? [LoggingInterceptor(requestHeader: true, tag: 'SCh:Http')],
          ]),
        );

    final api = defaultApi ?? DefaultApi(httpClient);
    _fileUploader = attachmentFileUploaderProvider(httpClient);

    _rolesRepository = RolesRepository(api);
    _devicesRepository = DevicesRepository(api);
    _userGroupsRepository = UserGroupsRepository(api);
    _usersRepository = UsersRepository(api);
    _pollsRepository = PollsRepository(api);
    _remindersRepository = RemindersRepository(api);
    _threadsRepository = ThreadsRepository(api);
    _messagesRepository = MessagesRepository(api);
    _generalRepository = GeneralRepository(api);
    _moderationRepository = ModerationRepository(api);
    _channelsRepository = ChannelsRepository(api);
    _appSettingsManager = AppSettingsManager(AppSettingsRepository(api));

    moderation = ModerationClient(_moderationRepository);

    _connection = ConnectionManager(
      request: ConnectRequest.forApi(
        apiKey: apiKey,
        baseWsUrl ?? options.baseUrl,
        environment: _systemEnvironmentManager,
      ),
      tokenManager: _tokenManager,
      wsProvider: wsProvider,
    );

    _wsEventSubscription = _connection.events.listen((it) {
      if (it case final HealthCheckFrame frame) return _handleHealthCheckFrame(frame);
      if (it case final ConnectionErrorFrame frame) {
        return handleEvent(ConnectionErrorEvent(error: frame.error, isLocal: false));
      }
      if (it case final WSEvent event) handleEvent(event.toModel());
    });

    _retryPolicy =
        retryPolicy ??
        RetryPolicy(
          shouldRetry: (_, __, error) => error?.isRetriable ?? false,
        );

    _connectionStatusSubscription = connectionStatusStream.pairwise().listen(
      (statusPair) {
        final [prevStatus, currStatus] = statusPair;
        return _onConnectionStatusChanged(prevStatus, currStatus);
      },
    );

    _scheduledMessageManager = ScheduledMessageManager(this);

    state = ClientState(this);
  }

  late final StreamChatApi _chatApi;
  late final AttachmentFileUploader _fileUploader;

  late final RolesRepository _rolesRepository;
  late final DevicesRepository _devicesRepository;
  late final UserGroupsRepository _userGroupsRepository;
  late final UsersRepository _usersRepository;
  late final PollsRepository _pollsRepository;
  late final RemindersRepository _remindersRepository;
  late final ThreadsRepository _threadsRepository;
  late final MessagesRepository _messagesRepository;
  late final GeneralRepository _generalRepository;
  late final ModerationRepository _moderationRepository;
  late final ChannelsRepository _channelsRepository;
  late final AppSettingsManager _appSettingsManager;

  /// Muting, banning and flagging, for the connected user.
  late final ModerationClient moderation;

  late final ConnectionManager _connection;
  StreamSubscription<WsEvent>? _wsEventSubscription;

  // Whether the open connection has an id to name on the requests that need one.
  bool get _hasConnectionId => _connection.connectionId != null;

  /// The [Dio] the generated api client runs on, separate from the one
  /// [StreamChatApi] holds for the hand-written wrappers.
  @visibleForTesting
  late final StreamCoreHttpClient httpClient;

  /// The API this client requests through.
  @internal
  StreamChatApi get chatApi => _chatApi;

  /// This client state
  late ClientState state;

  final _tokenManager = TokenManager.unconfigured();
  static final _systemEnvironmentManager = SystemEnvironmentManager(
    environment: SystemEnvironment(
      sdkName: 'stream-chat',
      sdkIdentifier: 'dart',
      sdkVersion: PACKAGE_VERSION,
      osName: CurrentPlatform.operatingSystem,
    ),
  );

  /// Updates the system environment information used by the client.
  ///
  /// The passed [environment] is sanitized before being applied:
  ///
  /// Overridable fields (passed through as-is):
  /// - [SystemEnvironment.appName]
  /// - [SystemEnvironment.appVersion]
  /// - [SystemEnvironment.osVersion]
  /// - [SystemEnvironment.deviceModel]
  ///
  /// Immutable fields (custom values are ignored, internal defaults are
  /// preserved):
  /// - [SystemEnvironment.sdkName]
  /// - [SystemEnvironment.sdkIdentifier]
  /// - [SystemEnvironment.sdkVersion]
  /// - [SystemEnvironment.osName]
  ///
  /// Example:
  /// ```dart
  /// client.updateSystemEnvironment(
  ///   SystemEnvironment(
  ///     appName: 'my_app',
  ///     appVersion: '1.0.0',
  ///   ),
  /// );
  /// ```
  void updateSystemEnvironment(SystemEnvironment environment) {
    _systemEnvironmentManager.updateEnvironment(environment);
  }

  /// Default user agent for all requests
  static String defaultUserAgent = _systemEnvironmentManager.userAgent;

  /// Additional headers for all requests
  static Map<String, Object?> additionalHeaders = {};

  /// The cached [AppSettings] for this client.
  ///
  /// Returns a default instance until the background load initiated by
  /// [connectUser] completes. Call [getAppSettings] to force a re-fetch.
  AppSettings get appSettings => _appSettingsManager.appSettings;

  /// The current package version
  static const packageVersion = PACKAGE_VERSION;

  /// Chat persistence client
  ChatPersistenceClient? chatPersistenceClient;

  /// Whether the SDK should track unread counts locally, on-device, for
  /// channels that have read events disabled (e.g. livestream channel
  /// types).
  ///
  /// Channels with read events disabled never receive `message.read` /
  /// `notification.mark_*` events, and marking them read fails, so their
  /// unread count is always `0` by default.
  ///
  /// When this is `true`, [Channel.unreadCount] is instead incremented
  /// locally as new messages arrive and reset locally (with no network
  /// request) when [Channel.markRead] is called, for those channels only.
  /// Channels with read events enabled are unaffected.
  final bool isLocalUnreadCountEnabled;

  /// Returns `True` if the [chatPersistenceClient] is available and connected.
  /// Otherwise, returns `False`.
  bool get persistenceEnabled {
    final client = chatPersistenceClient;
    return client != null && client.isConnected;
  }

  late final RetryPolicy _retryPolicy;

  /// The retry policy options getter
  RetryPolicy get retryPolicy => _retryPolicy;

  /// Whether the client should automatically refresh local state when the
  /// WebSocket connection recovers.
  ///
  /// When `true` (default), the client re-queries the channels that were
  /// active before the connection was lost.
  ///
  /// Setting this to `false` disables that client-level recovery. Consumers
  /// that opt out are responsible for refreshing their own state when the
  /// [EventType.connectionRecovered] event fires — for example, by re-running
  /// their channel list query.
  ///
  /// Replaying the events missed while offline is not affected either way: it
  /// runs whenever a persistence client is connected, and the channels it
  /// cannot replay are refreshed regardless of this flag.
  bool recoverStateOnReconnect;

  /// How the whole SDK logs.
  ///
  /// By default records of `warning` priority and above go to the console.
  /// Raise the priority during development, or supply a
  /// [StreamLogHandler] to route records into your own facility — an error
  /// tracker, say — instead of printing them:
  ///
  /// ```dart
  /// final client = StreamChatClient(
  ///   'stream-chat-api-key',
  ///   logConfig: StreamLogConfig(
  ///     priority: StreamLogPriority.info,
  ///     handler: MyCrashReporterHandler(),
  ///   ),
  /// );
  /// ```
  ///
  /// Logging is configured process-wide, so the last Stream client constructed
  /// decides this for every Stream SDK in the app. Records from this one are
  /// tagged `SCh:`.
  final StreamLogConfig logConfig;

  /// Client specific logger instance.
  final StreamLogger logger = const StreamLogger('SCh:Client');

  StreamSubscription<List<ConnectionStatus>>? _connectionStatusSubscription;

  /// The current user's scheduled messages and their requests.
  @internal
  ScheduledMessageManager get scheduledMessageManager => _scheduledMessageManager;
  late final ScheduledMessageManager _scheduledMessageManager;

  /// Manages delivery receipt reporting for channel messages.
  ///
  /// Collects and batches delivery receipts to acknowledge message delivery
  /// to senders across multiple channels.
  late final channelDeliveryReporter = ChannelDeliveryReporter(
    onMarkChannelsDelivered: markChannelsDelivered,
  );

  /// Every [ChatEvent] the client receives, whichever connection carried it.
  ///
  /// To receive only some events, consider [on].
  Stream<ChatEvent> get eventStream => _eventController;
  late final _eventController = MutableEventEmitter<ChatEvent>(
    resolvers: [
      event_resolvers.pollAnswerCastedResolver,
      event_resolvers.pollAnswerRemovedResolver,
      event_resolvers.locationSharedResolver,
      event_resolvers.locationUpdatedResolver,
      event_resolvers.locationExpiredResolver,
    ],
  );

  /// The connection this client works over.
  ConnectionStatus get connectionStatus => _connection.status;

  /// [connectionStatus] on listen, and again on each change.
  Stream<ConnectionStatus> get connectionStatusStream => _connection.statusStream;

  /// Connects the current user, this triggers a connection to the API.
  /// It returns a [Future] that resolves when the connection is setup.
  /// Pass [connectWebSocket]: false, if you want to connect to websocket
  /// at a later stage or use the client in connection-less mode
  Future<OwnUser> connectUser(
    User user,
    String token, {
    bool connectWebSocket = true,
  }) => _connectUser(
    user,
    tokenProvider: .static(UserToken(token)),
    connectWebSocket: connectWebSocket,
  );

  /// Connects the current user using the [tokenProvider] to fetch the token.
  /// It returns a [Future] that resolves when the connection is setup.
  Future<OwnUser> connectUserWithProvider(
    User user,
    TokenProvider tokenProvider, {
    bool connectWebSocket = true,
  }) => _connectUser(
    user,
    tokenProvider: tokenProvider,
    connectWebSocket: connectWebSocket,
  );

  /// Connects the current user with an anonymous id, this triggers a connection
  /// to the API. It returns a [Future] that resolves when the connection is
  /// setup.
  Future<OwnUser> connectAnonymousUser({
    bool connectWebSocket = true,
  }) async {
    final token = UserToken.anonymous();
    final user = OwnUser(id: token.userId);
    return _connectUser(
      user,
      tokenProvider: .static(token),
      connectWebSocket: connectWebSocket,
    );
  }

  /// Signs in a new guest created from [user] and returns it.
  ///
  /// The guest gets an id of its own and the guest role, so the returned user is not [user]. If [connectWebSocket]
  /// is false, the guest is signed in without opening a connection.
  ///
  /// Throws a [StateError] if a user is already signed in; call [disconnectUser] first.
  ///
  /// Throws a [StreamException] if the guest cannot be created or the connection fails.
  Future<OwnUser> connectGuestUser(
    User user, {
    bool connectWebSocket = true,
  }) async {
    // A guest is always given an id of its own, so whoever is signed in is another user, and the
    // exchange below would authenticate in their place.
    if (state.currentUser case final signedIn?) {
      throw StateError(
        'Cannot connect guest ${user.id} while ${signedIn.id} is signed in. '
        'Call `disconnectUser` before connecting a different user.',
      );
    }

    // The exchange itself is authenticated anonymously: the guest has no token
    // yet, and the server assigns the identity it answers with.
    final anonymousToken = UserToken.anonymous();
    _tokenManager.setTokenProvider(
      anonymousToken.userId,
      tokenProvider: .static(anonymousToken),
    );

    final result = await _generalRepository.createGuest(user);

    // A failed sign-in throws, like the other connect methods.
    final guestUser = result.getOrElse((error, stackTrace) {
      final exception =
          StreamException.tryFrom(error) ??
          StreamClientException(message: 'Failed to create a guest user', cause: error);
      Error.throwWithStackTrace(exception, stackTrace ?? StackTrace.current);
    });

    // resetting tokenManager after successful request
    _tokenManager.reset();

    final guestUserToken = UserToken(guestUser.accessToken);
    return _connectUser(
      guestUser.user,
      tokenProvider: .static(guestUserToken),
      connectWebSocket: connectWebSocket,
    );
  }

  // The sign-in each caller of [_connectUser] waits on, while one is under way.
  final _connecting = InFlightCache<String, OwnUser>();

  Future<OwnUser> _connectUser(
    User user, {
    required TokenProvider tokenProvider,
    bool connectWebSocket = true,
  }) async {
    // Signing another in over them leaves everything built for them behind, including a connection
    // nothing would close. Signing the same one in again is left to the connection.
    if (state.currentUser case final signedIn? when signedIn.id != user.id) {
      throw StateError(
        'Cannot connect ${user.id} while ${signedIn.id} is signed in. '
        'Call `disconnectUser` before connecting a different user.',
      );
    }

    return _connecting.run(
      user.id,
      () async {
        logger.i(() => 'Setting user: ${user.id}');

        _tokenManager.setTokenProvider(
          user.id,
          tokenProvider: tokenProvider,
        );

        final ownUser = OwnUser.fromUser(user);
        final signedIn = state.currentUser;
        state.currentUser = ownUser;

        try {
          // Connect to persistence client if its set.
          if (chatPersistenceClient != null) {
            await openPersistenceConnection(ownUser);
          }

          // Connect to websocket if [connectWebSocket] is true.
          //
          // This is useful when you want to connect to websocket
          // at a later stage or use the client in connection-less mode.
          if (connectWebSocket) {
            final connectedUser = await openConnection(
              includeUserDetailsInConnectCall: true,
            );
            state.currentUser = connectedUser;
          }

          // Start loading app settings in the background, we don't need to await
          // for this to complete to consider the user connected.
          unawaited(_appSettingsManager.loadAppSettings());

          return state.currentUser!;
        } catch (e, stk) {
          if (e is StreamChatException && e.isRetriable) {
            final storedUser = await chatPersistenceClient?.getConnectionInfo();
            if (storedUser != null) return ownUser.merge(storedUser);
          }
          // Whoever was signed in before this, so a user who never signed in does not have the
          // next connect refused on their behalf.
          state.currentUser = signedIn;

          logger.e(() => 'error connecting user : ${ownUser.id}', error: e, stackTrace: stk);
          rethrow;
        }
      },
    );
  }

  /// Connects the [chatPersistenceClient] to the given [user].
  Future<void> openPersistenceConnection(User user) async {
    final client = chatPersistenceClient;
    if (client == null) {
      throw StateError('No chat persistence client is set on this client.');
    }

    if (client.isConnected) {
      // If the persistence client is already connected to the userId,
      // we don't need to connect again.
      if (client.userId == user.id) return;

      throw StateError(
        'The chat persistence client is connected to a different user. '
        'Close that connection before opening a new one.',
      );
    }

    // Connect the persistence client to the userId.
    await client.connect(user.id);
    // No request can be running before the user is connected, so a stored
    // message still in progress belongs to one that never finished. Failing to
    // settle them must not block the user from connecting.
    try {
      await client.settleInterruptedRequests();
    } catch (e, stk) {
      logger.w(() => 'Error settling interrupted requests', error: e, stackTrace: stk);
    }
  }

  /// Disconnects the [chatPersistenceClient] from the current user.
  Future<void> closePersistenceConnection({bool flush = false}) async {
    final client = chatPersistenceClient;
    // If the persistence client is never connected, we don't need to close it.
    if (client == null || !client.isConnected) {
      logger.d(() => 'Chat persistence client is not connected');
      return;
    }

    // Disconnect the persistence client.
    return client.disconnect(flush: flush);
  }

  /// Creates a new WebSocket connection with the current user.
  /// If [includeUserDetailsInConnectCall] is true it will include the current
  /// user details in the connect call.
  Future<OwnUser> openConnection({
    bool includeUserDetailsInConnectCall = false,
  }) async {
    assert(
      state.currentUser != null,
      'User is not set on client, '
      'use `connectUser` or `connectAnonymousUser` instead',
    );

    final user = state.currentUser!;

    logger.i(() => 'Opening web-socket connection for ${user.id}');

    final healthCheck = await _connection.connect(
      user,
      includeUserDetails: includeUserDetailsInConnectCall,
    );

    // Start listening to events
    state.subscribeToEvents();

    return user.merge(healthCheck.me);
  }

  /// Closes the connection, without removing the user set on client.
  ///
  /// Completes once it is closed. A connection closed this way is not reopened
  /// on its own; call [openConnection] to open another.
  Future<void> closeConnection() {
    logger.i(() => 'Closing web-socket connection for ${state.currentUser?.id}');

    // Stop listening to events
    state.cancelEventSubscription();

    return _connection.disconnect();
  }

  /// Suspends the WebSocket's automatic reconnection without tearing down the
  /// user session.
  ///
  /// While paused, unexpected socket closures (for example when the OS closes
  /// the connection after the app is backgrounded) will not trigger retries.
  /// Call [resumeReconnect] before re-establishing the connection.
  void pauseReconnect() => _connection.pauseReconnect();

  /// Re-enables the WebSocket's automatic reconnection after a previous
  /// [pauseReconnect].
  void resumeReconnect() => _connection.resumeReconnect();

  // Applies the frame a connection opens with, which names the current user.
  //
  // A frame naming no user changes nothing.
  void _handleHealthCheckFrame(HealthCheckFrame frame) {
    if (_eventController.isClosed) return;

    final me = frame.me;
    if (me == null) return;

    state.currentUser = me;
    chatPersistenceClient?.updateConnectionInfo(
      HealthCheckEvent(connectionId: frame.connectionId, me: me, createdAt: frame.createdAt, isLocal: false),
    );
  }

  /// Delivers [event] to the client's listeners, as if it had been received.
  ///
  /// The client applies the event to its own state first, such as the user the
  /// event carries. The user of a local event is not stored, as it is never
  /// newer than the one the client already holds.
  void handleEvent(ChatEvent event) {
    // Ignore events that arrive after the client has been disposed.
    if (_eventController.isClosed) return;

    if (event case HasUser(:final user?) when !event.isLocal) state.updateUser(user);
    _eventController.tryEmit(event);
  }

  late final _syncManager = SyncManager(
    client: this,
    fetchMissedEvents: _generalRepository.sync,
  );

  void _onConnectionStatusChanged(
    ConnectionStatus prevStatus,
    ConnectionStatus currStatus,
  ) async {
    // If the status hasn't changed, we don't need to do anything.
    if (prevStatus == currStatus) return;

    final wasConnected = prevStatus == ConnectionStatus.connected;
    final isConnected = currStatus == ConnectionStatus.connected;

    // Notify the connection status change event
    handleEvent(ConnectionChangedEvent(online: isConnected));

    final connectionRecovered = !wasConnected && isConnected;
    if (!connectionRecovered) return;

    await _syncManager.recoverState();
    handleEvent(ConnectionRecoveredEvent());
  }

  /// Every event the client receives that is a [T] and, when types are
  /// named, of one of those types.
  ///
  /// The type argument narrows the events to one class, so its data needs no
  /// cast:
  ///
  /// ```dart
  /// client.on<MessageNewEvent>().listen((event) => print(event.message.text));
  /// ```
  ///
  /// Naming up to four types, such as [EventType.messageNew], keeps only the
  /// events of those types; [EventType.any] or none keeps every type. Both can
  /// be combined.
  Stream<T> on<T extends ChatEvent>([
    String? eventType,
    String? eventType2,
    String? eventType3,
    String? eventType4,
  ]) {
    if (eventType == null || eventType == EventType.any) return eventStream.whereType<T>();

    return eventStream
        .where(
          (event) =>
              event.type == eventType ||
              event.type == eventType2 ||
              event.type == eventType3 ||
              event.type == eventType4,
        )
        .whereType<T>();
  }

  /// Replays the events missed while offline, applying them to client state and
  /// to the offline storage.
  ///
  /// [cids] and [lastSyncAt] both fall back to the values held by the
  /// persistence client when omitted.
  ///
  /// Events that cannot be replayed — because too many were missed, or because
  /// they are no longer available — are given up on, and the channels they
  /// covered are re-queried instead.
  ///
  /// Never throws: a failed catch-up is logged and left for the next one.
  Future<void> sync({List<String>? cids, DateTime? lastSyncAt}) {
    return _syncManager.sync(cids: cids, lastSyncAt: lastSyncAt);
  }

  final _queryChannelsCache = InFlightCache<String, Result<QueryChannelsResult>>();

  /// Requests channels with a given query.
  ///
  /// Either an inline [filter]/[channelStateSort] pair or a [predefinedFilter]
  /// identifier (optionally interpolated with [filterValues] and [sortValues])
  /// can be supplied.
  ///
  /// Use [queryChannelsWithResult] if you also need the resolved
  /// [PredefinedFilter].
  ///
  /// If [includeScheduledMessages] is true, the current user's scheduled
  /// messages in each channel loaded online are loaded too.
  /// [ClientState.scheduledMessages] then lists each such channel's current
  /// ones, thread replies included.
  ///
  /// If [includeActiveMemberCount] is true, each channel loaded online has its
  /// [ChannelModel.activeMemberCount] set. A channel from the offline cache has
  /// the count it was stored with.
  Stream<List<Channel>> queryChannels({
    ChannelFilter? filter,
    List<ChannelSort>? channelStateSort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    bool state = true,
    bool watch = true,
    bool presence = false,
    bool includeScheduledMessages = false,
    bool includeActiveMemberCount = false,
    int? memberLimit,
    int? messageLimit,
    PaginationParams paginationParams = const PaginationParams(),
    bool waitForConnect = true,
  }) => queryChannelsWithResult(
    filter: filter,
    channelStateSort: channelStateSort,
    predefinedFilter: predefinedFilter,
    filterValues: filterValues,
    sortValues: sortValues,
    state: state,
    watch: watch,
    presence: presence,
    includeScheduledMessages: includeScheduledMessages,
    includeActiveMemberCount: includeActiveMemberCount,
    memberLimit: memberLimit,
    messageLimit: messageLimit,
    paginationParams: paginationParams,
    waitForConnect: waitForConnect,
  ).map((result) => result.channels);

  /// Requests channels with a given query, as a [QueryChannelsResult].
  ///
  /// The result has the live channel list and, when the query uses a predefined
  /// filter, the [PredefinedFilter] spec that filter stands for.
  ///
  /// Yields the offline-cached result first (when available), followed by
  /// the online result. Concurrent identical online queries share a single
  /// request.
  ///
  /// If [includeScheduledMessages] is true, the current user's scheduled
  /// messages in each channel loaded online are loaded too.
  /// [ClientState.scheduledMessages] then lists each such channel's current
  /// ones, thread replies included.
  ///
  /// If [includeActiveMemberCount] is true, each channel loaded online has its
  /// [ChannelModel.activeMemberCount] set. A channel from the offline cache has
  /// the count it was stored with.
  Stream<QueryChannelsResult> queryChannelsWithResult({
    ChannelFilter? filter,
    List<ChannelSort>? channelStateSort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    bool state = true,
    bool watch = true,
    bool presence = false,
    bool includeScheduledMessages = false,
    bool includeActiveMemberCount = false,
    int? memberLimit,
    int? messageLimit,
    PaginationParams paginationParams = const PaginationParams(),
    bool waitForConnect = true,
  }) async* {
    final hash = generateHash([
      filter,
      channelStateSort,
      predefinedFilter,
      filterValues,
      sortValues,
      state,
      watch,
      presence,
      includeScheduledMessages,
      includeActiveMemberCount,
      memberLimit,
      messageLimit,
      paginationParams,
    ]);

    // Per-caller offline emit — local persistence, not coalesced.
    QueryChannelsResult? offlineResult;
    try {
      offlineResult = await _queryChannelsOfflineImpl(
        filter: filter,
        predefinedFilter: predefinedFilter,
        filterValues: filterValues,
        sortValues: sortValues,
        channelStateSort: channelStateSort,
        messageLimit: messageLimit,
        paginationParams: paginationParams,
      );

      if (offlineResult.channels.isNotEmpty) yield offlineResult;
    } catch (e, stk) {
      logger.w(() => 'Error querying channels offline', error: e, stackTrace: stk);
      // Continue to online query even if offline fails
    }

    // Coalesce concurrent identical online queries — concurrent callers
    // share both success and failure outcomes. See [InFlightCache] for
    // the lifecycle details.
    final cached = await runSafely(
      () => _queryChannelsCache.run(
        hash,
        () => _queryChannelsOnlineImpl(
          filter: filter,
          sort: channelStateSort,
          predefinedFilter: predefinedFilter,
          filterValues: filterValues,
          sortValues: sortValues,
          state: state,
          watch: watch,
          presence: presence,
          includeScheduledMessages: includeScheduledMessages,
          includeActiveMemberCount: includeActiveMemberCount,
          memberLimit: memberLimit,
          messageLimit: messageLimit,
          paginationParams: paginationParams,
          waitForConnect: waitForConnect,
        ).timeout(const Duration(seconds: 30)),
      ),
    );

    switch (cached.flatten<QueryChannelsResult>()) {
      case Success(:final data):
        yield data;
      case Failure(:final error, :final stackTrace):
        logger.e(() => 'Error querying channels online', error: error, stackTrace: stackTrace);
        // Only report the error if we have no channels to show the user.
        if (offlineResult == null || offlineResult.channels.isEmpty) {
          Error.throwWithStackTrace(error, stackTrace ?? StackTrace.current);
        }
    }
  }

  /// Fetches the channels matching [filter] from the API.
  ///
  /// If [includeScheduledMessages] is true, the current user's scheduled
  /// messages in each returned channel are loaded too.
  /// [ClientState.scheduledMessages] then lists each such channel's current
  /// ones, thread replies included.
  ///
  /// If [includeActiveMemberCount] is true, each returned channel has its
  /// [ChannelModel.activeMemberCount] set.
  ///
  /// Throws a [StateError] when [waitForConnect] is true and no connection
  /// opens.
  Future<Result<List<Channel>>> queryChannelsOnline({
    ChannelFilter? filter,
    List<ChannelSort>? sort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    bool state = true,
    bool watch = true,
    bool presence = false,
    bool includeScheduledMessages = false,
    bool includeActiveMemberCount = false,
    int? memberLimit,
    int? messageLimit,
    bool waitForConnect = true,
    PaginationParams paginationParams = const PaginationParams(),
  }) async {
    final result = await _queryChannelsOnlineImpl(
      filter: filter,
      sort: sort,
      predefinedFilter: predefinedFilter,
      filterValues: filterValues,
      sortValues: sortValues,
      state: state,
      watch: watch,
      presence: presence,
      includeScheduledMessages: includeScheduledMessages,
      includeActiveMemberCount: includeActiveMemberCount,
      memberLimit: memberLimit,
      messageLimit: messageLimit,
      waitForConnect: waitForConnect,
      paginationParams: paginationParams,
    );
    return result.map((it) => it.channels);
  }

  // Requires a connection for [operation], waiting first for one that is still being opened.
  //
  // The wait ends on the attempt settling either way, so one that fails raises here rather than
  // leaving the caller waiting on a connection nothing is opening any more.
  Future<void> _requireConnection(String operation) async {
    await _connection.settled;
    if (connectionStatus == ConnectionStatus.connected) return;

    throw StateError('$operation needs an active connection. Call `connectUser` first.');
  }

  Future<Result<QueryChannelsResult>> _queryChannelsOnlineImpl({
    ChannelFilter? filter,
    List<ChannelSort>? sort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    bool state = true,
    bool watch = true,
    bool presence = false,
    bool includeScheduledMessages = false,
    bool includeActiveMemberCount = false,
    int? memberLimit,
    int? messageLimit,
    bool waitForConnect = true,
    PaginationParams paginationParams = const PaginationParams(),
  }) async {
    logger.d(() => 'Querying channels from api');

    if (waitForConnect) await _requireConnection('queryChannels');

    final result = await _channelsRepository.queryChannels(
      filter: filter,
      sort: sort,
      predefinedFilter: predefinedFilter,
      filterValues: filterValues,
      sortValues: sortValues,
      state: state,
      watch: _hasConnectionId && watch,
      presence: presence,
      includeScheduledMessages: includeScheduledMessages,
      includeActiveMemberCount: includeActiveMemberCount,
      memberLimit: memberLimit,
      paginationParams: paginationParams,
      messageLimit: switch ((messageLimit, persistenceEnabled)) {
        (final messageLimit?, _) => messageLimit,
        // Channels read back from persistence use the default limit, so the
        // online query pins the same limit to keep both results consistent.
        (_, true) => ChatPersistenceClient.defaultMessageLimit,
        _ => null,
      },
    );

    return result.mapAsync(
      (data) => _applyQueriedChannels(
        data,
        filter: filter,
        sort: sort,
        predefinedFilter: predefinedFilter,
        filterValues: filterValues,
        sortValues: sortValues,
        paginationParams: paginationParams,
      ),
    );
  }

  // Registers the channels of a query response with the client state, the
  // delivery reporter and the offline storage, and returns them.
  Future<QueryChannelsResult> _applyQueriedChannels(
    QueryChannelsResponse res, {
    required PaginationParams paginationParams,
    ChannelFilter? filter,
    List<ChannelSort>? sort,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
  }) async {
    if (res.channels.isEmpty && paginationParams.offset == 0) {
      logger.w(
        () => '''
        We could not find any channel for this query.
        Please make sure to take a look at the Flutter tutorial: https://getstream.io/chat/flutter/tutorial
        If your application already has users and channels, you might need to adjust your query channel as explained in the docs https://getstream.io/chat/docs/query_channels/?language=dart
        ''',
      );
      return QueryChannelsResult(
        channels: const [],
        predefinedFilter: res.predefinedFilter,
      );
    }

    final channels = res.channels;
    _scheduledMessageManager.onChannelsQueried(channels);

    final users = channels.expand((it) => it.members ?? <Member>[]).map((it) => it.user).toList(growable: false);

    state.updateUsers(users);

    logger.d(() => 'Got ${res.channels.length} channels from api');

    final updateData = _mapChannelStateToChannel(channels);
    // Submit delivery report for the channels fetched in this query.
    await channelDeliveryReporter.submitForDelivery(updateData.value);

    final cachedCids = channels.map((c) => c.channel!.cid).toList();
    // Clear the query cache if we are refreshing.
    final clearQueryCache = (paginationParams.offset ?? 0) == 0;

    ChannelFilter? resolvedFilter;
    List<ChannelSort>? resolvedSort;
    if (res.predefinedFilter case final resolvedPredefinedFilter?) {
      resolvedFilter = resolvedPredefinedFilter.filter;
      resolvedSort = resolvedPredefinedFilter.effectiveSort;
    }

    await chatPersistenceClient?.saveChannelQueries(
      cids: cachedCids,
      filter: filter,
      sort: sort,
      predefinedFilter: predefinedFilter,
      resolvedFilter: resolvedFilter,
      resolvedSort: resolvedSort,
      filterValues: filterValues,
      sortValues: sortValues,
      clearQueryCache: clearQueryCache,
    );

    state.addChannels(updateData.key);
    return QueryChannelsResult(
      channels: updateData.value,
      predefinedFilter: res.predefinedFilter,
    );
  }

  /// Requests channels with a given query from the Persistence client.
  Future<List<Channel>> queryChannelsOffline({
    ChannelFilter? filter,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    List<ChannelSort>? channelStateSort,
    int? messageLimit,
    PaginationParams paginationParams = const PaginationParams(),
  }) async {
    final result = await _queryChannelsOfflineImpl(
      filter: filter,
      predefinedFilter: predefinedFilter,
      filterValues: filterValues,
      sortValues: sortValues,
      channelStateSort: channelStateSort,
      messageLimit: messageLimit,
      paginationParams: paginationParams,
    );
    return result.channels;
  }

  Future<QueryChannelsResult> _queryChannelsOfflineImpl({
    ChannelFilter? filter,
    String? predefinedFilter,
    Map<String, Object?>? filterValues,
    Map<String, Object?>? sortValues,
    List<ChannelSort>? channelStateSort,
    int? messageLimit,
    PaginationParams paginationParams = const PaginationParams(),
  }) async {
    final res =
        await chatPersistenceClient?.queryChannelStates(
          filter: filter,
          sort: channelStateSort,
          predefinedFilter: predefinedFilter,
          filterValues: filterValues,
          sortValues: sortValues,
          messageLimit: messageLimit ?? ChatPersistenceClient.defaultMessageLimit,
          paginationParams: paginationParams,
        ) ??
        const QueryChannelsResponse(duration: '0ms', channels: []);

    if (res.channels.isEmpty) {
      logger.d(() => 'No channels found in offline storage for the given query');
      return QueryChannelsResult(
        channels: const [],
        predefinedFilter: res.predefinedFilter,
      );
    }

    final updateData = _mapChannelStateToChannel(res.channels);
    logger.d(() => 'Got ${res.channels.length} channels from offline storage');

    state.addChannels(updateData.key);
    return QueryChannelsResult(
      channels: updateData.value,
      predefinedFilter: res.predefinedFilter,
    );
  }

  MapEntry<Map<String, Channel>, List<Channel>> _mapChannelStateToChannel(
    List<ChannelState> channelStates,
  ) {
    final channels = {...state.channels};
    final newChannels = <Channel>[];
    for (final channelState in channelStates) {
      final channel = channels[channelState.channel!.cid];
      if (channel != null) {
        channel.state?.updateChannelStateFromServer(channelState);
        newChannels.add(channel);
      } else {
        final newChannel = Channel.fromState(this, channelState);
        if (newChannel.cid != null) {
          channels[newChannel.cid!] = newChannel;
        }
        newChannels.add(newChannel);
      }
    }
    return MapEntry(channels, newChannels);
  }

  /// Fetches the users that match [filter].
  ///
  /// The users are ordered by [sort] and paged by [pagination].
  Future<Result<QueryUsersResponse>> queryUsers({
    bool? presence,
    UserFilter? filter,
    List<UserSort>? sort,
    PaginationParams? pagination,
  }) async {
    final result = await _usersRepository.queryUsers(
      presence: presence ?? _hasConnectionId,
      filter: filter,
      sort: sort,
      pagination: pagination,
    );

    return result.onSuccess((response) => state.updateUsers(response.users));
  }

  /// Query banned users.
  Future<QueryBannedUsersResponse> queryBannedUsers({
    required BannedUserFilter filter,
    List<BannedUserSort>? sort,
    PaginationParams? pagination,
  }) => _chatApi.moderation.queryBannedUsers(
    filter: filter,
    sort: sort,
    pagination: pagination,
  );

  /// Searches the messages of the channels that match [filter].
  ///
  /// It looks for the messages that contain the text [query], or for those that
  /// match [messageFilters]. Exactly one of the two must be given.
  ///
  /// The results are ordered by [sort]. A page holds up to [limit] results, and
  /// never more than 100.
  ///
  /// The next page is fetched by passing a response's
  /// [SearchMessagesResponse.next] as [next], or by skipping the first [offset]
  /// results. A non-zero [offset] cannot be combined with [sort] or [next].
  Future<Result<SearchMessagesResponse>> search(
    ChannelFilter filter, {
    String? query,
    List<MessageSearchSort>? sort,
    MessageSearchFilter? messageFilters,
    int? limit,
    int? offset,
    String? next,
  }) => _messagesRepository.search(
    filter,
    query: query,
    messageFilters: messageFilters,
    sort: sort,
    limit: limit,
    offset: offset,
    next: next,
  );

  /// Uploads [file] to the channel [channelId] of type [channelType].
  ///
  /// Progress is reported to [onSendProgress], and a [cancelToken] cancels the upload.
  Future<Result<UploadedFile>> sendFile(
    AttachmentFile file,
    String channelId,
    String channelType, {
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
    Map<String, Object?>? extraData,
  }) => _fileUploader.sendFile(
    file,
    channelId,
    channelType,
    onSendProgress: onSendProgress,
    cancelToken: cancelToken,
    extraData: extraData,
  );

  /// Uploads [image] to the channel [channelId] of type [channelType].
  ///
  /// Progress is reported to [onSendProgress], and a [cancelToken] cancels the upload.
  Future<Result<UploadedFile>> sendImage(
    AttachmentFile image,
    String channelId,
    String channelType, {
    ProgressCallback? onSendProgress,
    CancelToken? cancelToken,
    Map<String, Object?>? extraData,
  }) => _fileUploader.sendImage(
    image,
    channelId,
    channelType,
    onSendProgress: onSendProgress,
    cancelToken: cancelToken,
    extraData: extraData,
  );

  /// Deletes the file at [url] from the channel [channelId] of type [channelType].
  Future<Result<void>> deleteFile(
    String url,
    String channelId,
    String channelType, {
    CancelToken? cancelToken,
    Map<String, Object?>? extraData,
  }) => _fileUploader.deleteFile(
    url,
    channelId,
    channelType,
    cancelToken: cancelToken,
    extraData: extraData,
  );

  /// Deletes the image at [url] from the channel [channelId] of type [channelType].
  Future<Result<void>> deleteImage(
    String url,
    String channelId,
    String channelType, {
    CancelToken? cancelToken,
    Map<String, Object?>? extraData,
  }) => _fileUploader.deleteImage(
    url,
    channelId,
    channelType,
    cancelToken: cancelToken,
    extraData: extraData,
  );

  /// Uploads [image] outside of any channel.
  ///
  /// Progress is reported to [onUploadProgress], and a [cancelToken] cancels the upload.
  Future<Result<UploadedFile>> uploadImage(
    AttachmentFile image, {
    ProgressCallback? onUploadProgress,
    CancelToken? cancelToken,
  }) => _fileUploader.uploadImage(
    image,
    onSendProgress: onUploadProgress,
    cancelToken: cancelToken,
  );

  /// Uploads [file] outside of any channel.
  ///
  /// Progress is reported to [onUploadProgress], and a [cancelToken] cancels the upload.
  Future<Result<UploadedFile>> uploadFile(
    AttachmentFile file, {
    ProgressCallback? onUploadProgress,
    CancelToken? cancelToken,
  }) => _fileUploader.uploadFile(
    file,
    onSendProgress: onUploadProgress,
    cancelToken: cancelToken,
  );

  /// Deletes the image at [url], uploaded outside of any channel.
  Future<Result<void>> removeImage(
    String url, {
    CancelToken? cancelToken,
  }) => _fileUploader.removeImage(
    url,
    cancelToken: cancelToken,
  );

  /// Deletes the file at [url], uploaded outside of any channel.
  Future<Result<void>> removeFile(
    String url, {
    CancelToken? cancelToken,
  }) => _fileUploader.removeFile(
    url,
    cancelToken: cancelToken,
  );

  /// Replaces all of a channel's data with [data].
  ///
  /// A [message] is sent to the channel as a system message.
  ///
  /// See also:
  ///
  ///  * [updateChannelPartial], which changes only some fields.
  Future<Result<UpdateChannelResponse>> updateChannel(
    String channelId,
    String channelType,
    UpdateChannelData data, {
    Message? message,
  }) => _channelsRepository.updateChannel(channelId, channelType, data, message: message);

  /// Partially updates a channel.
  ///
  /// Sets the fields in [set] and removes the custom fields named in [unset],
  /// leaving every other field as it is.
  ///
  /// At least one of [set] and [unset] is required.
  ///
  /// To replace every field, consider [updateChannel].
  Future<Result<UpdateChannelPartialResponse>> updateChannelPartial(
    String channelId,
    String channelType, {
    Map<String, Object?>? set,
    List<String>? unset,
  }) {
    assert(set != null || unset != null, 'Set or unset must be provided.');

    return _channelsRepository.updateChannelPartial(
      channelId,
      channelType,
      set: set,
      unset: unset,
    );
  }

  /// Registers a device to receive push notifications.
  ///
  /// [id] is the token the push provider issued for this device.
  ///
  /// [pushProviderName] names which of the app's configurations for
  /// [pushProvider] to use, for apps that have more than one.
  Future<Result<void>> addDevice(
    String id,
    PushProvider pushProvider, {
    String? pushProviderName,
  }) => _devicesRepository.addDevice(
    id,
    pushProvider,
    pushProviderName: pushProviderName,
  );

  /// Lists the devices registered for the current user.
  Future<Result<ListDevicesResponse>> getDevices() => _devicesRepository.getDevices();

  /// Removes a registered device, stopping push notifications to it.
  Future<Result<void>> removeDevice(String id) => _devicesRepository.removeDevice(id);

  /// Set push preferences for the current user.
  ///
  /// This method allows you to configure push notification settings
  /// at both global and channel-specific levels.
  ///
  /// [preferences] - List of push preferences to apply
  ///
  /// Returns [UpsertPushPreferencesResponse] with the updated preferences.
  ///
  /// Example:
  /// ```dart
  /// // Set global push preferences
  /// await client.setPushPreferences([
  ///   const PushPreferenceInput(
  ///     chatLevel: ChatLevelPushPreference.mentions,
  ///     callLevel: CallLevelPushPreference.all,
  ///   ),
  /// ]);
  ///
  /// // Set channel-specific preferences
  /// await client.setPushPreferences([
  ///   const PushPreferenceInput.channel(
  ///     channelCid: 'messaging:general',
  ///     chatLevel: ChatLevelPushPreference.none,
  ///   ),
  ///   const PushPreferenceInput.channel(
  ///     channelCid: 'messaging:support',
  ///     chatLevel: ChatLevelPushPreference.mentions,
  ///   ),
  /// ]);
  ///
  /// // Mix global and channel-specific preferences
  /// await client.setPushPreferences([
  ///   const PushPreferenceInput(
  ///     chatLevel: ChatLevelPushPreference.all,
  ///   ), // Global default
  ///   const PushPreferenceInput.channel(
  ///     channelCid: 'messaging:spam',
  ///     chatLevel: ChatLevelPushPreference.none,
  ///   ),
  /// ]);
  /// ```
  Future<UpsertPushPreferencesResponse> setPushPreferences(
    List<PushPreferenceInput> preferences,
  ) async {
    final res = await _chatApi.pushPreferences.setPushPreferences(preferences);

    final currentUser = state.currentUser;
    final currentUserId = currentUser?.id;
    if (currentUserId == null) return res;

    // Emit events for updated preferences
    final updatedPushPreference = res.userPreferences[currentUserId];
    if (updatedPushPreference != null) {
      final pushPreferenceUpdatedEvent = PushPreferenceUpdatedEvent(
        pushPreference: updatedPushPreference,
      );

      handleEvent(pushPreferenceUpdatedEvent);
    }

    // Emit events for updated channel-specific preferences
    final channelPushPreferences = res.userChannelPreferences[currentUserId];
    if (channelPushPreferences != null) {
      for (final MapEntry(:key, :value) in channelPushPreferences.entries) {
        final pushPreferenceUpdatedEvent = ChannelPushPreferenceUpdatedEvent(
          cid: key,
          channelPushPreference: value,
        );

        handleEvent(pushPreferenceUpdatedEvent);
      }
    }

    return res;
  }

  /// Returns a channel client of [type] with the id [id].
  ///
  /// A channel that does not exist yet is created with [data] when it is
  /// first queried. Without an [id], the channel is the one the members in
  /// [data] identify.
  Channel channel(
    String type, {
    String? id,
    CreateChannelData? data,
  }) {
    if (id != null && state.channels.containsKey('$type:$id')) {
      return state.channels['$type:$id']!;
    }
    return Channel(this, type, id, data: data);
  }

  /// Creates a channel without fetching its messages, members or watchers.
  Future<Result<ChannelStateResponse>> createChannel(
    String channelType, {
    String? channelId,
    CreateChannelData? channelData,
  }) => queryChannel(
    channelType,
    channelId: channelId,
    state: false,
    channelData: channelData,
  );

  /// Fetches the state of a channel and starts watching it, creating the
  /// channel first if it does not exist.
  Future<Result<ChannelStateResponse>> watchChannel(
    String channelType, {
    String? channelId,
    CreateChannelData? channelData,
  }) => queryChannel(
    channelType,
    channelId: channelId,
    watch: true,
    channelData: channelData,
  );

  /// Fetches the state of a channel, creating the channel first if it does
  /// not exist.
  ///
  /// Without a [channelId], the channel is the one the members in
  /// [channelData] identify.
  ///
  /// If [includeScheduledMessages] is true, the current user's scheduled
  /// messages in the channel are loaded too. [ClientState.scheduledMessages]
  /// then lists the channel's current ones, thread replies included.
  Future<Result<ChannelStateResponse>> queryChannel(
    String channelType, {
    bool state = true,
    bool watch = false,
    bool presence = false,
    String? channelId,
    CreateChannelData? channelData,
    PaginationParams? messagesPagination,
    PaginationParams? membersPagination,
    PaginationParams? watchersPagination,
    bool includeScheduledMessages = false,
  }) async {
    final result = await _channelsRepository.getOrCreateChannel(
      channelType,
      channelId: channelId,
      channelData: channelData,
      state: state,
      watch: watch,
      presence: presence,
      messagesPagination: messagesPagination,
      membersPagination: membersPagination,
      watchersPagination: watchersPagination,
      includeScheduledMessages: includeScheduledMessages,
    );

    if (result case Success(data: final response)) {
      _scheduledMessageManager.onChannelsQueried([response.channelState]);
    }
    return result;
  }

  /// Fetches the members of a channel that match [filter], ordered by [sort].
  ///
  /// Without a [channelId], the channel is the one whose members are
  /// [members].
  Future<Result<QueryMembersResponse>> queryMembers(
    String channelType, {
    MemberFilter? filter,
    String? channelId,
    List<Member>? members,
    List<MemberSort>? sort,
    PaginationParams? pagination,
  }) => _channelsRepository.queryMembers(
    channelType,
    channelId: channelId,
    filter: filter,
    members: members,
    sort: sort,
    pagination: pagination,
  );

  /// Hides a channel for the current user.
  ///
  /// It stays out of the current user's channel list until a new message is
  /// added to it.
  ///
  /// Hiding also marks it read for the current user.
  ///
  /// If [clearHistory] is true, the channel's messages are also cleared
  /// for the current user.
  Future<Result<HideChannelResponse>> hideChannel(
    String channelId,
    String channelType, {
    bool clearHistory = false,
  }) => _channelsRepository.hideChannel(
    channelId,
    channelType,
    clearHistory: clearHistory,
  );

  /// Shows a channel the current user hid.
  Future<Result<ShowChannelResponse>> showChannel(
    String channelId,
    String channelType,
  ) => _channelsRepository.showChannel(
    channelId,
    channelType,
  );

  /// Deletes a channel and its messages.
  Future<Result<DeleteChannelResponse>> deleteChannel(
    String channelId,
    String channelType,
  ) => _channelsRepository.deleteChannel(
    channelId,
    channelType,
  );

  /// Removes the messages of a channel.
  ///
  /// The messages up to [truncatedAt] are removed, or all of them when it is
  /// null. A [message] is sent to the channel as a system message, and
  /// [skipPush] sends it without a push notification.
  Future<Result<TruncateChannelResponse>> truncateChannel(
    String channelId,
    String channelType, {
    Message? message,
    bool? skipPush,
    DateTime? truncatedAt,
  }) => _channelsRepository.truncateChannel(
    channelId,
    channelType,
    message: message,
    skipPush: skipPush,
    truncatedAt: truncatedAt,
  );

  /// Accepts the current user's invite to a channel.
  ///
  /// A [message] is sent to the channel as a system message.
  Future<Result<UpdateChannelResponse>> acceptChannelInvite(
    String channelId,
    String channelType, {
    Message? message,
  }) => _channelsRepository.acceptInvite(channelId, channelType, message: message);

  /// Rejects the current user's invite to a channel.
  ///
  /// A [message] is sent to the channel as a system message.
  Future<Result<UpdateChannelResponse>> rejectChannelInvite(
    String channelId,
    String channelType, {
    Message? message,
  }) => _channelsRepository.rejectInvite(channelId, channelType, message: message);

  /// Adds [members] to a channel.
  ///
  /// A [message] is sent to the channel as a system message.
  ///
  /// The new members do not see the messages sent before [hideHistoryBefore],
  /// or any earlier message when [hideHistory] is true. A [hideHistoryBefore]
  /// takes precedence over [hideHistory].
  Future<Result<UpdateChannelResponse>> addChannelMembers(
    String channelId,
    String channelType,
    List<ChannelMemberData> members, {
    Message? message,
    bool hideHistory = false,
    DateTime? hideHistoryBefore,
  }) => _channelsRepository.addMembers(
    channelId,
    channelType,
    members,
    message: message,
    hideHistory: hideHistory,
    hideHistoryBefore: hideHistoryBefore,
  );

  /// Removes the users with the ids [memberIds] from a channel.
  ///
  /// A [message] is sent to the channel as a system message.
  Future<Result<UpdateChannelResponse>> removeChannelMembers(
    String channelId,
    String channelType,
    List<String> memberIds, {
    Message? message,
  }) => _channelsRepository.removeMembers(channelId, channelType, memberIds, message: message);

  /// Invites [members] into a channel.
  ///
  /// A [message] is sent to the channel as a system message.
  Future<Result<UpdateChannelResponse>> inviteChannelMembers(
    String channelId,
    String channelType,
    List<ChannelMemberData> members, {
    Message? message,
  }) => _channelsRepository.inviteMembers(channelId, channelType, members, message: message);

  /// Stop watching the channel
  Future<EmptyResponse> stopChannelWatching(
    String channelId,
    String channelType,
  ) => _chatApi.channel.stopWatching(
    channelId,
    channelType,
  );

  /// Runs the action [formData] describes on the message with the id
  /// [messageId], such as sending, shuffling or canceling a Giphy command.
  Future<Result<SendActionResponse>> sendAction(String messageId, Map<String, String> formData) =>
      _messagesRepository.sendAction(messageId, formData);

  /// Marks a channel as read for the current user.
  ///
  /// Messages up to and including the one with [messageId] are marked as read,
  /// or all of them when [messageId] is null.
  Future<Result<MarkReadResponse>> markChannelRead(
    String channelId,
    String channelType, {
    String? messageId,
  }) => _channelsRepository.markRead(
    channelId,
    channelType,
    messageId: messageId,
  );

  /// Marks a channel unread from [messageId] for the current user.
  ///
  /// The message with [messageId] and every later one are marked as unread.
  ///
  /// The message must be one of the channel's latest 100 messages; an older one
  /// returns a failure.
  Future<Result<void>> markChannelUnread(
    String channelId,
    String channelType,
    String messageId,
  ) => _channelsRepository.markUnread(
    channelId,
    channelType,
    messageId: messageId,
  );

  /// Marks a channel unread after [timestamp] for the current user.
  ///
  /// The first message after [timestamp] must exist and be one of the
  /// channel's latest 100 messages; otherwise this returns a failure.
  Future<Result<void>> markChannelUnreadByTimestamp(
    String channelId,
    String channelType,
    DateTime timestamp,
  ) => _channelsRepository.markUnread(
    channelId,
    channelType,
    messageTimestamp: timestamp,
  );

  /// Marks the thread of [threadId] as read for the current user.
  ///
  /// The [threadId] is the id of the thread's parent message.
  Future<Result<MarkReadResponse>> markThreadRead(
    String channelId,
    String channelType,
    String threadId,
  ) => _channelsRepository.markRead(
    channelId,
    channelType,
    threadId: threadId,
  );

  /// Marks the thread of [threadId] as unread for the current user.
  ///
  /// The [threadId] is the id of the thread's parent message.
  Future<Result<void>> markThreadUnread(
    String channelId,
    String channelType,
    String threadId,
  ) => _channelsRepository.markUnread(
    channelId,
    channelType,
    threadId: threadId,
  );

  /// Creates [poll] with its settings and options.
  ///
  /// Any ids already set on the options are ignored; every option gets a new
  /// one, which the returned poll carries.
  ///
  /// A poll is shown to the members of a channel once it is sent in a message;
  /// [Channel.sendPoll] does both.
  Future<Result<PollResponse>> createPoll(Poll poll) => _pollsRepository.createPoll(poll);

  /// Fetches the poll with the id [pollId].
  Future<Result<PollResponse>> getPoll(String pollId) => _pollsRepository.getPoll(pollId);

  /// Updates [poll] to match the settings and options it carries.
  ///
  /// [Poll.options] becomes the poll's full list of options, each matched by
  /// its id, so an existing option missing from it is deleted. New options are
  /// added through [createPollOption].
  ///
  /// [Poll.enforceUniqueVote] is left as the poll was created.
  Future<Result<PollResponse>> updatePoll(Poll poll) => _pollsRepository.updatePoll(poll);

  /// Changes some of the settings of the poll with the id [pollId], leaving the
  /// others as they are.
  ///
  /// Only [Poll.name], [Poll.description], [Poll.votingVisibility],
  /// [Poll.maxVotesAllowed], [Poll.allowAnswers] and [Poll.isClosed] can be
  /// changed through [set]. Any other key, including those of the other
  /// settings, is stored in the poll's custom data.
  ///
  /// The keys named in [unset] are removed from the custom data only. To remove
  /// the vote limit, set it to null instead.
  Future<Result<PollResponse>> partialUpdatePoll(
    String pollId, {
    Map<String, Object?>? set,
    List<String>? unset,
  }) => _pollsRepository.partialUpdatePoll(pollId, set: set, unset: unset);

  /// Deletes the poll with the id [pollId].
  Future<Result<void>> deletePoll(String pollId) => _pollsRepository.deletePoll(pollId);

  /// Closes the poll with the id [pollId], so it accepts no more votes or
  /// answers.
  Future<Result<PollResponse>> closePoll(String pollId) => partialUpdatePoll(pollId, set: {'is_closed': true});

  /// Adds [option] to the poll with the id [pollId].
  ///
  /// The option gets a new id, which the returned option carries.
  Future<Result<PollOptionResponse>> createPollOption(
    String pollId,
    PollOption option,
  ) => _pollsRepository.createPollOption(pollId, option);

  /// Fetches an option of a poll, identified by [optionId] and [pollId].
  Future<Result<PollOptionResponse>> getPollOption(
    String pollId,
    String optionId,
  ) => _pollsRepository.getPollOption(pollId, optionId);

  /// Replaces the text and custom data of [option], an existing option of the
  /// poll with the id [pollId].
  ///
  /// The [option] is found by its id.
  Future<Result<PollOptionResponse>> updatePollOption(
    String pollId,
    PollOption option,
  ) => _pollsRepository.updatePollOption(pollId, option);

  /// Removes an option from a poll, identified by [optionId] and [pollId].
  Future<Result<void>> deletePollOption(
    String pollId,
    String optionId,
  ) => _pollsRepository.deletePollOption(pollId, optionId);

  /// Votes for an option of a poll sent in a message, identified by [optionId],
  /// [pollId] and [messageId].
  ///
  /// If the poll allows only one vote per user, the vote replaces the previous
  /// one.
  Future<Result<PollVoteResponse>> castPollVote(
    String messageId,
    String pollId, {
    required String optionId,
  }) => _pollsRepository.castPollVote(messageId, pollId, optionId: optionId);

  /// Adds [answerText] as an answer to a poll sent in a message, identified by
  /// [pollId] and [messageId].
  ///
  /// Each user has one answer per poll; a new one replaces the previous one.
  Future<Result<PollVoteResponse>> addPollAnswer(
    String messageId,
    String pollId, {
    required String answerText,
  }) => _pollsRepository.addPollAnswer(messageId, pollId, answerText: answerText);

  /// Removes a vote or answer from a poll sent in a message, identified by
  /// [voteId], [pollId] and [messageId].
  Future<Result<PollVoteResponse>> removePollVote(
    String messageId,
    String pollId,
    String voteId,
  ) => _pollsRepository.removePollVote(messageId, pollId, voteId);

  /// Fetches one page of the polls matching [filter], ordered by [sort].
  ///
  /// Up to [limit] polls are returned. The next page is fetched by passing a
  /// response's [QueryPollsResponse.next] as [next], and the previous page by
  /// passing its [QueryPollsResponse.prev] as [prev]. At most one of [next] and
  /// [prev] may be given.
  Future<Result<QueryPollsResponse>> queryPolls({
    PollFilter? filter,
    List<PollSort>? sort,
    int limit = 10,
    String? next,
    String? prev,
  }) => _pollsRepository.queryPolls(filter: filter, sort: sort, limit: limit, next: next, prev: prev);

  /// Fetches one page of the votes and answers matching [filter] on the poll
  /// with the id [pollId], ordered by [sort].
  ///
  /// Up to [limit] votes are returned. The next page is fetched by passing a
  /// response's [QueryPollVotesResponse.next] as [next], and the previous page
  /// by passing its [QueryPollVotesResponse.prev] as [prev]. At most one of
  /// [next] and [prev] may be given.
  Future<Result<QueryPollVotesResponse>> queryPollVotes(
    String pollId, {
    PollVoteFilter? filter,
    List<PollVoteSort>? sort,
    int limit = 10,
    String? next,
    String? prev,
  }) => _pollsRepository.queryPollVotes(pollId, filter: filter, sort: sort, limit: limit, next: next, prev: prev);

  /// Creates [user], or replaces the existing user with the same id.
  ///
  /// This cannot change the user's role, teams or team roles. To change only
  /// some fields, consider [updateUserPartial].
  Future<Result<UpdateUsersResponse>> updateUser(User user) => updateUsers([user]);

  /// Creates or replaces each of [users], as [updateUser] does for one.
  Future<Result<UpdateUsersResponse>> updateUsers(List<User> users) => _usersRepository.updateUsers(users);

  /// Partially updates the user with [id].
  ///
  /// Sets the fields in [set] and removes the fields named in [unset], leaving
  /// every other field as it is.
  Future<Result<UpdateUsersResponse>> updateUserPartial(
    String id, {
    Map<String, Object?>? set,
    List<String>? unset,
  }) => updateUsersPartial([UpdateUserPartialRequest(id: id, set: set, unset: unset)]);

  /// Partially updates several users at once.
  ///
  /// Each of [updates] applies to the user it names.
  Future<Result<UpdateUsersResponse>> updateUsersPartial(List<UpdateUserPartialRequest> updates) =>
      _usersRepository.updateUsersPartial(updates);

  final _userBlockLock = Lock();

  /// Blocks [userId] for the current user.
  ///
  /// On success, the blocked user's id is added to [OwnUser.blockedUserIds] on
  /// [ClientState.currentUser]. A failure leaves it unchanged.
  Future<Result<BlockUserResponse>> blockUser(String userId) async {
    final result = await _userBlockLock.synchronized(() => _usersRepository.blockUser(userId));
    return result
        .onSuccess((response) => _addBlockedUserId(response.blockedUserId))
        .onFailure((e, stk) => logger.e(() => 'Error blocking user', error: e, stackTrace: stk));
  }

  void _addBlockedUserId(String userId) {
    final blockedUserIds = [...?state.currentUser?.blockedUserIds];
    if (blockedUserIds.contains(userId)) return;
    state.blockedUserIds = [...blockedUserIds, userId];
  }

  /// Unblocks [userId] for the current user.
  ///
  /// On success, [userId] is removed from [OwnUser.blockedUserIds] on
  /// [ClientState.currentUser]. A failure leaves it unchanged.
  Future<Result<UnblockUserResponse>> unblockUser(String userId) async {
    final result = await _userBlockLock.synchronized(() => _usersRepository.unblockUser(userId));
    return result
        .onSuccess((_) => _removeBlockedUserId(userId))
        .onFailure((e, stk) => logger.e(() => 'Error unblocking user', error: e, stackTrace: stk));
  }

  void _removeBlockedUserId(String userId) {
    final blockedUserIds = [...?state.currentUser?.blockedUserIds];
    if (!blockedUserIds.remove(userId)) return;
    state.blockedUserIds = blockedUserIds;
  }

  /// Gets the users the current user has blocked.
  ///
  /// On success, [OwnUser.blockedUserIds] on [ClientState.currentUser] is
  /// replaced with the ids of the returned users. A failure leaves it
  /// unchanged.
  Future<Result<GetBlockedUsersResponse>> getBlockedUsers() async {
    final result = await _userBlockLock.synchronized(_usersRepository.getBlockedUsers);
    return result
        .onSuccess((response) => _replaceBlockedUserIds(response.blocks))
        .onFailure((e, stk) => logger.e(() => 'Error getting blocked users', error: e, stackTrace: stk));
  }

  void _replaceBlockedUserIds(List<UserBlock> blocks) {
    state.blockedUserIds = [for (final block in blocks) block.blockedUserId];
  }

  /// Gets how many unread messages and threads the current user has.
  ///
  /// While a user is connected, a success also updates
  /// [ClientState.totalUnreadCount], [ClientState.unreadChannels] and
  /// [ClientState.unreadThreads]; a failure leaves them unchanged.
  Future<Result<GetUnreadCountResponse>> getUnreadCount() async {
    final result = await _usersRepository.getUnreadCount();
    return result.onSuccess(
      (response) => state.currentUser = state.currentUser?.copyWith(
        totalUnreadCount: response.totalUnreadCount,
        unreadChannels: response.channels.length,
        unreadThreads: response.threads.length,
      ),
    );
  }

  /// Marks all of the current user's channels as read.
  Future<Result<MarkReadResponse>> markAllRead() => _channelsRepository.markAllRead();

  /// Sends delivery receipts for the latest messages in multiple channels.
  ///
  /// Useful when receiving messages through push notifications where only
  /// channel IDs and message IDs are available, without full channel/message
  /// objects. For in-app message delivery, consider [channelDeliveryReporter],
  /// which handles this automatically.
  ///
  /// ```dart
  /// // From notification payload
  /// final receipt = MessageDelivery(
  ///   channelCid: notificationData['cid'],
  ///   messageId: notificationData['message_id'],
  /// );
  /// await client.markChannelsDelivered([receipt]);
  /// ```
  ///
  /// Takes between 1 and 100 receipts per call; any other number returns a
  /// failure.
  Future<Result<MarkDeliveredResponse>> markChannelsDelivered(
    Iterable<MessageDelivery> deliveries,
  ) => _channelsRepository.markChannelsDelivered(deliveries);

  /// Sends an event of the given [type] to a channel's watchers.
  ///
  /// The [type] names the event, such as [EventType.typingStart] or a custom
  /// event's name.
  ///
  /// A [parentId] ties the event to the thread of that message, and the
  /// [custom] data reaches the watchers alongside the event.
  Future<Result<EventResponse>> sendEvent(
    String channelId,
    String channelType, {
    required String type,
    String? parentId,
    Map<String, Object?>? custom,
  }) => _channelsRepository.sendEvent(
    channelId,
    channelType,
    type: type,
    parentId: parentId,
    custom: custom,
  );

  /// Sends [reaction] to the message with the id [messageId].
  ///
  /// If [enforceUnique] is true, it replaces the current user's other reactions
  /// on the message.
  ///
  /// If [skipPush] is true, no push notification is sent.
  Future<Result<SendReactionResponse>> sendReaction(
    String messageId,
    Reaction reaction, {
    bool skipPush = false,
    bool enforceUnique = false,
  }) => _messagesRepository.sendReaction(messageId, reaction, skipPush: skipPush, enforceUnique: enforceUnique);

  /// Removes the current user's reaction of type [reactionType] from the
  /// message with the id [messageId].
  Future<Result<DeleteReactionResponse>> deleteReaction(String messageId, String reactionType) =>
      _messagesRepository.deleteReaction(messageId, reactionType);

  /// Sends [message] to the channel with the id [channelId] and type
  /// [channelType].
  ///
  /// If [skipPush] is true, no push notification is sent.
  ///
  /// If [skipEnrichUrl] is true, the links in the text get no preview.
  Future<Result<SendMessageResponse>> sendMessage(
    Message message,
    String channelId,
    String channelType, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) => _messagesRepository.sendMessage(
    channelId,
    channelType,
    message,
    skipPush: skipPush,
    skipEnrichUrl: skipEnrichUrl,
  );

  /// Fetches one page of the replies to the message with the id [parentId].
  ///
  /// Up to [limit] replies are returned, oldest first, and never more than 300.
  /// The [limit] must be positive for the reply ids below to take effect.
  ///
  /// The reply ids [idLt] and [idLte] bound the page to the replies before that
  /// reply, [idGt] and [idGte] to the replies after it, and [idAround] to the
  /// replies around it. [idLte] and [idGte] include the reply itself.
  Future<Result<GetRepliesResponse>> getReplies(
    String parentId, {
    required int limit,
    String? idLt,
    String? idLte,
    String? idGt,
    String? idGte,
    String? idAround,
  }) => _messagesRepository.getReplies(
    parentId,
    limit: limit,
    idLt: idLt,
    idLte: idLte,
    idGt: idGt,
    idGte: idGte,
    idAround: idAround,
  );

  /// Fetches one page of the reactions on the message with the id [messageId].
  ///
  /// Up to [limit] reactions are returned, after skipping the first [offset].
  Future<Result<GetReactionsResponse>> getReactions(String messageId, {int? limit, int? offset}) =>
      _messagesRepository.getReactions(messageId, limit: limit, offset: offset);

  /// Fetches one page of the reactions on the message with the id [messageId]
  /// that match [filter], ordered by [sort].
  ///
  /// Up to [limit] reactions are returned. The next page is fetched by passing
  /// a response's [QueryReactionsResponse.next] as [next], and the previous
  /// page by passing its [QueryReactionsResponse.prev] as [prev]. At most one
  /// of [next] and [prev] may be given.
  Future<Result<QueryReactionsResponse>> queryReactions(
    String messageId, {
    ReactionFilter? filter,
    List<ReactionSort>? sort,
    int? limit,
    String? next,
    String? prev,
  }) => _messagesRepository.queryReactions(
    messageId,
    filter: filter,
    sort: sort,
    limit: limit,
    next: next,
    prev: prev,
  );

  /// Updates the message that has [message]'s id to [message].
  ///
  /// If [skipPush] is true, no push notification is sent.
  ///
  /// If [skipEnrichUrl] is true, the links in the text get no preview.
  Future<Result<UpdateMessageResponse>> updateMessage(
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) => _messagesRepository.updateMessage(
    message,
    skipPush: skipPush,
    skipEnrichUrl: skipEnrichUrl,
  );

  /// Sets the fields in [set] and removes the fields named in [unset] on the
  /// message with the id [messageId], leaving every other field as it is.
  ///
  /// If [skipEnrichUrl] is true, the links in the text get no preview.
  Future<Result<UpdateMessagePartialResponse>> updateMessagePartial(
    String messageId, {
    Map<String, Object?>? set,
    List<String>? unset,
    bool skipEnrichUrl = false,
  }) => _messagesRepository.updateMessagePartial(
    messageId,
    set: set,
    unset: unset,
    skipEnrichUrl: skipEnrichUrl,
  );

  /// Deletes the message with the id [messageId] for everyone.
  ///
  /// If [hard] is true, the message is permanently deleted and cannot be
  /// recovered.
  Future<Result<DeleteMessageResponse>> deleteMessage(
    String messageId, {
    bool hard = false,
  }) => _messagesRepository.deleteMessage(messageId, MessageDeleteScope.deleteForAll(hard: hard));

  /// Deletes the message with the id [messageId] for the current user only.
  ///
  /// The other members of the channel still see the message.
  Future<Result<DeleteMessageResponse>> deleteMessageForMe(String messageId) =>
      _messagesRepository.deleteMessage(messageId, const MessageDeleteScope.deleteForMe());

  /// Fetches the message with the id [messageId].
  ///
  /// The response carries the channel the message belongs to as well.
  Future<Result<GetMessageResponse>> getMessage(String messageId) => _messagesRepository.getMessage(messageId);

  /// Fetches messages of the channel with the id [channelId] and type
  /// [channelType] by their ids.
  ///
  /// It takes up to 50 [messageIds]; more return a failure. A message that does
  /// not exist or cannot be shown is left out of the response.
  Future<Result<GetManyMessagesResponse>> getManyMessages(
    String channelId,
    String channelType,
    List<String> messageIds,
  ) => _messagesRepository.getManyMessages(channelId, channelType, messageIds);

  /// Translates the message with the id [messageId] into [language].
  ///
  /// The response's message carries the translation in its [Message.i18n]. The
  /// translation is kept on the message, so it reaches the channel's other
  /// members as well.
  Future<Result<TranslateMessageResponse>> translateMessage(String messageId, TranslationLanguage language) =>
      _messagesRepository.translateMessage(messageId, language);

  /// Saves [draft] as the current user's draft in the channel with the id
  /// [channelId] and type [channelType].
  ///
  /// It replaces the draft the user already has there, or in the thread of the
  /// message [DraftMessage.parentId] names.
  Future<Result<CreateDraftResponse>> createDraft(
    DraftMessage draft,
    String channelId,
    String channelType,
  ) => _messagesRepository.createDraft(channelId, channelType, draft);

  /// Fetches the current user's draft in the channel with the id [channelId]
  /// and type [channelType].
  ///
  /// With a [parentId], it fetches the draft in the thread of that message
  /// instead. A channel or thread without a draft comes back as a failure.
  Future<Result<GetDraftResponse>> getDraft(
    String channelId,
    String channelType, {
    String? parentId,
  }) => _messagesRepository.getDraft(channelId, channelType, parentId: parentId);

  /// Deletes the current user's draft in the channel with the id [channelId]
  /// and type [channelType].
  ///
  /// With a [parentId], it deletes the draft in the thread of that message
  /// instead. A channel or thread without a draft comes back as a failure.
  Future<Result<void>> deleteDraft(
    String channelId,
    String channelType, {
    String? parentId,
  }) => _messagesRepository.deleteDraft(channelId, channelType, parentId: parentId);

  /// Fetches one page of the current user's drafts matching [filter], ordered
  /// by [sort].
  ///
  /// Up to [limit] drafts are returned. The next page is fetched by passing a
  /// response's [QueryDraftsResponse.next] as [next], and the previous page by
  /// passing its [QueryDraftsResponse.prev] as [prev]. At most one of [next]
  /// and [prev] may be given.
  Future<Result<QueryDraftsResponse>> queryDrafts({
    DraftFilter? filter,
    List<DraftSort>? sort,
    int? limit,
    String? next,
    String? prev,
  }) => _messagesRepository.queryDrafts(filter: filter, sort: sort, limit: limit, next: next, prev: prev);

  /// Fetches the current user's live locations that are still being shared.
  ///
  /// The returned locations are also stored in [state].
  Future<Result<SharedLocationsResponse>> getUserLiveLocations() async {
    final result = await _usersRepository.getUserLiveLocations();

    return result.onSuccess((response) => state.activeLiveLocations = response.activeLiveLocations);
  }

  /// Updates the live location shared in the message with the id [messageId].
  ///
  /// The location moves to [location], and its sharing ends at [endAt]. A value
  /// that is omitted is left as it is.
  Future<Result<SharedLocationResponse>> updateLiveLocation({
    required String messageId,
    LocationCoordinate? location,
    DateTime? endAt,
  }) => _usersRepository.updateLiveLocation(messageId: messageId, location: location, endAt: endAt);

  /// Stops sharing the live location in the message with the id [messageId].
  Future<Result<SharedLocationResponse>> stopLiveLocation({required String messageId}) =>
      updateLiveLocation(messageId: messageId, endAt: DateTime.timestamp());

  /// Enables slow mode on a channel.
  ///
  /// Members then wait [cooldown] seconds between messages.
  ///
  /// The [cooldown] must be between 1 and 100.
  Future<Result<UpdateChannelPartialResponse>> enableSlowMode(
    String channelId,
    String channelType,
    int cooldown,
  ) => _channelsRepository.updateChannelPartial(
    channelId,
    channelType,
    set: {'cooldown': cooldown},
  );

  /// Disables slow mode on a channel.
  Future<Result<UpdateChannelPartialResponse>> disableSlowMode(
    String channelId,
    String channelType,
  ) => _channelsRepository.updateChannelPartial(
    channelId,
    channelType,
    set: const {'cooldown': 0},
  );

  /// Pins the message with the id [messageId].
  ///
  /// The pin expires at [timeoutOrExpirationDate], a [DateTime] or a number of
  /// seconds from now. Without it, the pin lasts until the message is unpinned.
  Future<Result<UpdateMessagePartialResponse>> pinMessage(
    String messageId, {
    Object? /*num|DateTime*/ timeoutOrExpirationDate,
  }) {
    assert(() {
      if (timeoutOrExpirationDate is! DateTime && timeoutOrExpirationDate != null && timeoutOrExpirationDate is! num) {
        throw ArgumentError('Invalid timeout or Expiration date');
      }
      return true;
    }(), 'Check for invalid timeout or expiration date');

    DateTime? pinExpires;
    if (timeoutOrExpirationDate is DateTime) {
      pinExpires = timeoutOrExpirationDate;
    } else if (timeoutOrExpirationDate is num) {
      pinExpires = DateTime.now().add(
        Duration(seconds: timeoutOrExpirationDate.toInt()),
      );
    }
    return updateMessagePartial(
      messageId,
      set: {
        'pinned': true,
        'pin_expires': pinExpires?.toUtc().toIso8601String(),
      },
    );
  }

  /// Unpins the message with the id [messageId].
  Future<Result<UpdateMessagePartialResponse>> unpinMessage(String messageId) => updateMessagePartial(
    messageId,
    set: {
      'pinned': false,
    },
  );

  /// Scrapes `url` for the OpenGraph metadata a link preview is built from.
  ///
  /// The server fetches the page itself, so a URL it cannot scrape comes back
  /// as a failure.
  Future<Result<OGAttachmentResponse>> enrichUrl(String url) => _generalRepository.enrichUrl(url);

  /// Re-fetches the [AppSettings].
  ///
  /// [appSettings] is replaced on success and left as it was on failure.
  ///
  /// [connectUser] populates the cache automatically, so calling this is
  /// only needed to pick up changes made during an active session.
  Future<Result<AppSettingsResponse>> getAppSettings() => _appSettingsManager.refresh();

  /// Fetches one page of the current user's threads matching [filter], ordered
  /// by [sort].
  ///
  /// Up to [limit] threads are returned, and [options] decides how much of each
  /// thread they carry and whether the current user starts watching them. The
  /// next page is fetched by passing a response's [QueryThreadsResponse.next]
  /// as [next], and the previous page by passing its
  /// [QueryThreadsResponse.prev] as [prev]. At most one of [next] and [prev]
  /// may be given.
  Future<Result<QueryThreadsResponse>> queryThreads({
    ThreadFilter? filter,
    List<ThreadSort>? sort,
    ThreadOptions options = const ThreadOptions(),
    int limit = 10,
    String? next,
    String? prev,
  }) => _threadsRepository.queryThreads(
    filter: filter,
    sort: sort,
    options: options,
    limit: limit,
    next: next,
    prev: prev,
  );

  /// Fetches the thread of the message with the id [messageId].
  ///
  /// [options] decides how much of the thread it carries and whether the
  /// current user starts watching it.
  Future<Result<GetThreadResponse>> getThread(
    String messageId, {
    ThreadOptions options = const ThreadOptions(),
  }) => _threadsRepository.getThread(messageId, options: options);

  /// Partially updates the thread of the message with the id [messageId].
  ///
  /// Sets the fields in [set] and removes the fields named in [unset], leaving
  /// every other field as it is.
  Future<Result<UpdateThreadPartialResponse>> updateThreadPartial(
    String messageId, {
    Map<String, Object?>? set,
    List<String>? unset,
  }) => _threadsRepository.updateThreadPartial(messageId, set: set, unset: unset);

  /// Pins the channel for the current user.
  Future<Result<UpdateMemberPartialResponse>> pinChannel({
    required String channelId,
    required String channelType,
  }) {
    return updateMemberPartial(
      channelId: channelId,
      channelType: channelType,
      set: const {'pinned': true},
    );
  }

  /// Unpins the channel for the current user.
  Future<Result<UpdateMemberPartialResponse>> unpinChannel({
    required String channelId,
    required String channelType,
  }) {
    return updateMemberPartial(
      channelId: channelId,
      channelType: channelType,
      unset: const ['pinned'],
    );
  }

  /// Archives the channel for the current user.
  Future<Result<UpdateMemberPartialResponse>> archiveChannel({
    required String channelId,
    required String channelType,
  }) {
    return updateMemberPartial(
      channelId: channelId,
      channelType: channelType,
      set: const {'archived': true},
    );
  }

  /// Unarchives the channel for the current user.
  Future<Result<UpdateMemberPartialResponse>> unarchiveChannel({
    required String channelId,
    required String channelType,
  }) {
    return updateMemberPartial(
      channelId: channelId,
      channelType: channelType,
      unset: const ['archived'],
    );
  }

  /// Partially updates the current user's membership of a channel.
  ///
  /// Sets the fields in [set] and removes the fields named in [unset], leaving
  /// every other field as it is.
  ///
  /// At least one of [set] and [unset] is required.
  Future<Result<UpdateMemberPartialResponse>> updateMemberPartial({
    required String channelId,
    required String channelType,
    Map<String, Object?>? set,
    List<String>? unset,
  }) {
    assert(set != null || unset != null, 'Set or unset must be provided.');

    return _channelsRepository.updateMemberPartial(
      channelId,
      channelType,
      set: set,
      unset: unset,
    );
  }

  /// Fetches one page of the current user's reminders matching [filter],
  /// ordered by [sort].
  ///
  /// Up to [limit] reminders are returned. The next page is fetched by passing
  /// a response's [QueryRemindersResponse.next] as [next], and the previous
  /// page by passing its [QueryRemindersResponse.prev] as [prev]. At most one
  /// of [next] and [prev] may be given.
  Future<Result<QueryRemindersResponse>> queryReminders({
    MessageReminderFilter? filter,
    List<MessageReminderSort>? sort,
    int limit = 10,
    String? next,
    String? prev,
  }) => _remindersRepository.queryReminders(filter: filter, sort: sort, limit: limit, next: next, prev: prev);

  /// Creates a reminder on the message with the id [messageId].
  ///
  /// The reminder is due at [remindAt]. Without it, the reminder is a bookmark,
  /// which is never due.
  Future<Result<CreateReminderResponse>> createReminder(
    String messageId, {
    DateTime? remindAt,
  }) => _remindersRepository.createReminder(messageId, remindAt: remindAt);

  /// Updates the reminder on the message with the id [messageId].
  ///
  /// The reminder becomes due at [remindAt]. Without it, the reminder becomes a
  /// bookmark, which is never due.
  Future<Result<UpdateReminderResponse>> updateReminder(
    String messageId, {
    DateTime? remindAt,
  }) => _remindersRepository.updateReminder(messageId, remindAt: remindAt);

  /// Deletes the reminder on the message with the id [messageId].
  Future<Result<DeleteReminderResponse>> deleteReminder(String messageId) =>
      _remindersRepository.deleteReminder(messageId);

  /// Queries one page of the current user's scheduled messages.
  ///
  /// The [query] picks the page, by default the first page of all of them.
  ///
  /// The page is added to [ClientState.scheduledMessages]; nothing is taken
  /// away. [loadScheduledMessages] loads all of them.
  ///
  /// Throws a [StreamChatException] if the request fails.
  Future<QueryScheduledMessagesResponse> queryScheduledMessages({
    ScheduledMessagesQuery query = const ScheduledMessagesQuery(),
  }) {
    return _scheduledMessageManager.queryMessages(query);
  }

  /// Loads all of the current user's scheduled messages.
  ///
  /// [ClientState.scheduledMessages] then lists all of them, and
  /// [ScheduledMessageListState.hasLoadedAll] is true. The ones still being
  /// scheduled, or whose request failed, are kept.
  ///
  /// Calling this again while they load returns the same result.
  ///
  /// Returns the [ClientState.scheduledMessageListState] once they are loaded.
  ///
  /// Throws a [StreamChatException] if a request fails. The ones loaded
  /// before it are listed, and none is taken away.
  Future<ScheduledMessageListState> loadScheduledMessages() {
    return _scheduledMessageManager.loadMessages();
  }

  /// Schedules [message] to be sent at [scheduledAt].
  ///
  /// The message goes to the channel [channelId] of [channelType]. Until it is
  /// sent, it is not among the channel's messages, and
  /// [ClientState.scheduledMessages] lists it instead.
  ///
  /// The [scheduledAt] is rounded up to a whole minute, at least
  /// [ChannelConfig.scheduledMessagesMinLeadTime] from now. If it has passed by
  /// the time the message is scheduled, the message is sent right away: it is
  /// no longer listed, it arrives in its channel like any other message, and
  /// [ScheduleMessageResponse.scheduledMessage] is null.
  ///
  /// [ClientState.scheduledMessages] lists it right away as
  /// [ScheduledMessageStatus.preparingToSchedule]. If the request fails in a
  /// way that can be retried, it stays there as failed with
  /// [ScheduledMessageFailureReason.requestFailed], to retry with
  /// [retryScheduledMessage] or delete with [deleteScheduledMessage].
  ///
  /// Each of these changes is also reported on [on] as a scheduled message
  /// event with [ChatEvent.isLocal] true.
  ///
  /// Throws a [StreamChatException] if the request fails.
  ///
  /// Throws an [ArgumentError] if [scheduledAt] is not in the future, or if an
  /// attachment of [message] is not uploaded yet. A message to send right
  /// away goes through [sendMessage].
  Future<ScheduleMessageResponse> scheduleMessage(
    Message message,
    String channelId,
    String channelType, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) {
    return _scheduledMessageManager.scheduleMessage(
      message,
      channelId,
      channelType,
      scheduledAt: scheduledAt,
      skipPush: skipPush,
      skipEnrichUrl: skipEnrichUrl,
    );
  }

  /// Schedules [scheduledMessage] again after its request failed.
  ///
  /// It keeps its ID, so it is never scheduled twice. If its
  /// [ScheduledMessage.scheduledAt] has passed, it is sent right away: it is
  /// no longer listed, it arrives in its channel like any other message, and
  /// [ScheduleMessageResponse.scheduledMessage] is null.
  ///
  /// Its [ScheduledMessage.failureReason] must be
  /// [ScheduledMessageFailureReason.requestFailed].
  ///
  /// It is reported on [on] with local events, as for [scheduleMessage]. If
  /// the first attempt had gone through and the message was sent, an
  /// [EventType.scheduledMessageSent] event reports it; if it had been deleted
  /// since, an [EventType.scheduledMessageDeleted] event does. Either way, it
  /// is no longer listed.
  ///
  /// Throws a [StreamChatException] if the request fails, for example with
  /// [ScheduledMessageErrorReason.scheduledMessageAlreadySent] or
  /// [ScheduledMessageErrorReason.scheduledMessageCanceled].
  ///
  /// Throws an [ArgumentError] if an attachment of its message is not
  /// uploaded yet.
  Future<ScheduleMessageResponse> retryScheduledMessage(
    ScheduledMessage scheduledMessage,
  ) {
    return _scheduledMessageManager.retryMessage(scheduledMessage);
  }

  /// Edits [scheduledMessage].
  ///
  /// Its message is replaced with [message]. If [scheduledAt] is given, it is
  /// moved to that time, rounded up to a whole minute, at least
  /// [ChannelConfig.scheduledMessagesMinLeadTime] from now.
  ///
  /// Mentioned users whose mention is no longer in the text are removed, as
  /// with [updateMessage].
  ///
  /// A failed scheduled message can't be edited, only deleted.
  ///
  /// If the scheduled message no longer exists, an
  /// [EventType.scheduledMessageDeleted] event reports it, so
  /// [ClientState.scheduledMessages] stops listing it.
  ///
  /// Throws a [StreamChatException] if the request fails, including when
  /// the scheduled message is already gone, or with
  /// [ScheduledMessageErrorReason.scheduledAtTooSoon] for a [scheduledAt] that
  /// is not in the future.
  ///
  /// Throws an [ArgumentError] if an attachment of [message] is not uploaded
  /// yet.
  Future<UpdateScheduledMessageResponse> updateScheduledMessage(
    ScheduledMessage scheduledMessage,
    Message message, {
    DateTime? scheduledAt,
  }) {
    return _scheduledMessageManager.updateMessage(
      scheduledMessage,
      message,
      scheduledAt: scheduledAt,
    );
  }

  /// Moves [scheduledMessage] to [scheduledAt].
  ///
  /// Its message stays as it is. The [scheduledAt] is rounded up to a whole
  /// minute, at least [ChannelConfig.scheduledMessagesMinLeadTime] from now.
  ///
  /// A failed scheduled message can't be rescheduled, only deleted.
  ///
  /// If the scheduled message no longer exists, an
  /// [EventType.scheduledMessageDeleted] event reports it, so
  /// [ClientState.scheduledMessages] stops listing it.
  ///
  /// Throws a [StreamChatException] if the request fails, including when
  /// the scheduled message is already gone, or with
  /// [ScheduledMessageErrorReason.scheduledAtTooSoon] for a [scheduledAt] that
  /// is not in the future.
  Future<UpdateScheduledMessageResponse> rescheduleMessage(
    ScheduledMessage scheduledMessage, {
    required DateTime scheduledAt,
  }) {
    return _scheduledMessageManager.rescheduleMessage(
      scheduledMessage,
      scheduledAt: scheduledAt,
    );
  }

  /// Deletes [scheduledMessage] before it is sent.
  ///
  /// Deleting is the only change a failed scheduled message allows. One whose
  /// request failed in a way that can be retried is deleted even if
  /// scheduling it never went through.
  ///
  /// [ClientState.scheduledMessages] stops listing it once it is deleted. If
  /// it no longer exists, an [EventType.scheduledMessageDeleted] event reports
  /// it, so it stops being listed too.
  ///
  /// Throws a [StreamChatException] if the request fails, unless it is
  /// already gone and its own request had failed.
  Future<DeleteScheduledMessageResponse> deleteScheduledMessage(
    ScheduledMessage scheduledMessage,
  ) {
    return _scheduledMessageManager.deleteMessage(scheduledMessage);
  }

  /// Sends [scheduledMessage] right away.
  ///
  /// The returned scheduled message can still be waiting to go out. An
  /// [EventType.scheduledMessageSent] event follows once it has been sent.
  ///
  /// If the scheduled message no longer exists, an
  /// [EventType.scheduledMessageDeleted] event reports it, so
  /// [ClientState.scheduledMessages] stops listing it.
  ///
  /// Throws a [StreamChatException] if the request fails, even when the
  /// scheduled message is already gone.
  Future<SendScheduledMessageNowResponse> sendScheduledMessageNow(
    ScheduledMessage scheduledMessage,
  ) {
    return _scheduledMessageManager.sendMessageNow(scheduledMessage);
  }

  /// Lists user groups with cursor-based pagination.
  ///
  /// [createdAtGt] and [idGt] form one cursor: pass the `createdAt` and `id` of
  /// the last group on the previous page to get the next one. Either alone is ignored.
  Future<Result<ListUserGroupsResponse>> listUserGroups({
    int? limit,
    String? idGt,
    DateTime? createdAtGt,
    String? teamId,
  }) => _userGroupsRepository.listUserGroups(
    limit: limit,
    idGt: idGt,
    createdAtGt: createdAtGt,
    teamId: teamId,
  );

  /// Searches user groups by name prefix (autocomplete).
  ///
  /// [nameGt] and [idGt] form one cursor: pass the `name` and `id` of the last
  /// group on the previous page to get the next one. Either alone is ignored.
  Future<Result<SearchUserGroupsResponse>> searchUserGroups(
    String query, {
    int? limit,
    String? nameGt,
    String? idGt,
    String? teamId,
  }) => _userGroupsRepository.searchUserGroups(
    query,
    limit: limit,
    nameGt: nameGt,
    idGt: idGt,
    teamId: teamId,
  );

  /// Gets a user group by ID, including its members.
  Future<Result<GetUserGroupResponse>> getUserGroup(
    String id, {
    String? teamId,
  }) => _userGroupsRepository.getUserGroup(id, teamId: teamId);

  /// Creates a new user group, optionally with initial members.
  ///
  /// An [id] is generated when omitted.
  Future<Result<CreateUserGroupResponse>> createUserGroup(
    String name, {
    String? id,
    String? description,
    String? teamId,
    List<String>? memberIds,
  }) => _userGroupsRepository.createUserGroup(
    name,
    id: id,
    description: description,
    teamId: teamId,
    memberIds: memberIds,
  );

  /// Updates a user group's name and/or description.
  ///
  /// At least one of [name] / [description] must be provided. Passing
  /// `description: ''` clears the description; passing `null` (or omitting)
  /// leaves it unchanged.
  ///
  /// [teamId] scopes the lookup; a group's team cannot be changed.
  Future<Result<UpdateUserGroupResponse>> updateUserGroup(
    String id, {
    String? name,
    String? description,
    String? teamId,
  }) => _userGroupsRepository.updateUserGroup(
    id,
    name: name,
    description: description,
    teamId: teamId,
  );

  /// Deletes a user group and all its memberships.
  Future<Result<void>> deleteUserGroup(
    String id, {
    String? teamId,
  }) => _userGroupsRepository.deleteUserGroup(id, teamId: teamId);

  /// Adds members to a user group.
  ///
  /// All user IDs must exist; if any does not, no member is added.
  ///
  /// [asAdmin] defaults to `false` — a regular member — when not given.
  Future<Result<AddUserGroupMembersResponse>> addUserGroupMembers(
    String id,
    List<String> memberIds, {
    bool? asAdmin,
    String? teamId,
  }) => _userGroupsRepository.addUserGroupMembers(
    id,
    memberIds,
    asAdmin: asAdmin,
    teamId: teamId,
  );

  /// Removes members from a user group.
  ///
  /// User IDs that are not members of the group are ignored.
  Future<Result<RemoveUserGroupMembersResponse>> removeUserGroupMembers(
    String id,
    List<String> memberIds, {
    String? teamId,
  }) => _userGroupsRepository.removeUserGroupMembers(
    id,
    memberIds,
    teamId: teamId,
  );

  /// Searches roles by name prefix (autocomplete).
  ///
  /// [limit] caps how many roles come back in one page.
  ///
  /// [nameGt] is a cursor: only roles ordering after this name are returned.
  /// Pass the last name of the previous page to read the next one.
  ///
  /// [roleType] filters to user-assignable ([RoleType.user]) or
  /// channel-assignable ([RoleType.channel]) roles when set; both kinds are
  /// returned when omitted.
  ///
  /// [includeGlobalRoles] includes roles prefixed `global_` when set to
  /// `true`. Defaults to `false`.
  Future<Result<SearchRolesResponse>> searchRoles(
    String query, {
    int? limit,
    String? nameGt,
    RoleType? roleType,
    bool? includeGlobalRoles,
  }) => _rolesRepository.searchRoles(
    query,
    limit: limit,
    nameGt: nameGt,
    roleType: roleType,
    includeGlobalRoles: includeGlobalRoles,
  );

  /// Closes the connection and resets the [state].
  ///
  /// If [flushChatPersistence] is true the client deletes all offline
  /// user's data.
  Future<void> disconnectUser({bool flushChatPersistence = false}) async {
    logger.i(() => 'Disconnecting user : ${state.currentUser?.id}');

    // Cancelling delivery reporter.
    channelDeliveryReporter.cancel();

    // closing web-socket connection
    await _connection.disconnect();

    // resetting state.
    state.dispose();
    state = ClientState(this);
    _scheduledMessageManager.clear();

    // clearing app settings cache.
    _appSettingsManager.clear();

    // resetting credentials.
    _tokenManager.reset();

    // closing persistence connection.
    return closePersistenceConnection(flush: flushChatPersistence);
  }

  /// Call this function to dispose the client
  Future<void> dispose() async {
    logger.i(() => 'Disposing StreamChatClient');

    await disconnectUser();
    await _wsEventSubscription?.cancel();
    await _connection.dispose();
    await _eventController.close();
    httpClient.close();
    await _scheduledMessageManager.dispose();
    await _connectionStatusSubscription?.cancel();
  }
}

/// The class that handles the state of the channel listening to the events
class ClientState {
  /// Creates a new instance listening to events and updating the state
  ClientState(this._client);

  CompositeSubscription? _eventsSubscription;

  /// Starts listening to the client events.
  void subscribeToEvents() {
    if (_eventsSubscription != null) {
      cancelEventSubscription();
    }

    _eventsSubscription = CompositeSubscription()
      ..add(
        _client.on().listen((event) {
          if (event case HasOwnUser(:final me)) {
            currentUser = currentUser?.merge(me) ?? me;
          }

          if (event case HasUnreadCounts(:final totalUnreadCount?)) {
            currentUser = currentUser?.copyWith(totalUnreadCount: totalUnreadCount);
          }

          if (event case HasUnreadCounts(:final unreadChannels?)) {
            currentUser = currentUser?.copyWith(unreadChannels: unreadChannels);
          }

          if (event case HasUnreadThreadCount(:final unreadThreads?)) {
            currentUser = currentUser?.copyWith(unreadThreads: unreadThreads);
          }

          if (event case PushPreferenceUpdatedEvent(:final pushPreference)) {
            currentUser = currentUser?.copyWith(pushPreferences: pushPreference);
          }
        }),
      );

    // region CHANNEL EVENTS
    _listenChannelLeft();
    _listenChannelDeleted();
    _listenChannelHidden();
    // endregion

    // region USER EVENTS
    _listenUserUpdated();
    _listenUserMessagesDeleted();
    // endregion

    // region READ EVENTS
    _listenAllChannelsRead();
    // endregion

    // region LOCATION EVENTS
    _listenLocationShared();
    _listenLocationUpdated();
    _listenLocationExpired();
    // endregion
  }

  /// Stops listening to the client events.
  void cancelEventSubscription() {
    if (_eventsSubscription != null) {
      _eventsSubscription!.cancel();
      _eventsSubscription = null;
    }
  }

  /// Pauses listening to the client events.
  void pauseEventSubscription([Future<void>? resumeSignal]) {
    _eventsSubscription?.pause(resumeSignal);
  }

  /// Resumes listening to the client events.
  void resumeEventSubscription() {
    _eventsSubscription?.resume();
  }

  void _listenChannelHidden() {
    _eventsSubscription?.add(
      _client.on<ChannelHiddenEvent>().listen((event) async {
        final eventChannel = event.channel;
        await _client.chatPersistenceClient?.deleteChannels([eventChannel.cid]);
        channels[eventChannel.cid]?.dispose();
      }),
    );
  }

  void _listenUserUpdated() {
    _eventsSubscription?.add(
      _client.on<UserUpdatedEvent>().listen((event) {
        var user = event.user;

        if (currentUser case final current? when user.id == current.id) {
          currentUser = user = _updatedCurrentUser(current, event);
        }

        updateUser(user);
      }),
    );
  }

  // The current user as [event] describes them. What only the current user
  // has, their ban expiry, shadow ban and blocked users keep their current
  // values.
  OwnUser _updatedCurrentUser(OwnUser current, UserUpdatedEvent event) {
    final user = event.user;
    return OwnUser(
      id: user.id,
      role: user.role,
      name: user.name,
      image: user.image,
      createdAt: user.createdAt,
      updatedAt: user.updatedAt,
      lastActive: user.lastActive,
      online: user.online,
      custom: user.custom,
      banned: user.banned,
      teams: user.teams,
      language: user.language,
      invisible: user.invisible,
      teamsRole: user.teamsRole,
      avgResponseTime: user.avgResponseTime,
      deactivatedAt: user.deactivatedAt,
      deletedAt: user.deletedAt,
      privacySettings: event.privacySettings,
      banExpires: current.banExpires,
      shadowBanned: current.shadowBanned,
      blockedUserIds: current.blockedUserIds,
      devices: current.devices,
      mutes: current.mutes,
      channelMutes: current.channelMutes,
      totalUnreadCount: current.totalUnreadCount,
      unreadChannels: current.unreadChannels,
      unreadThreads: current.unreadThreads,
      pushPreferences: current.pushPreferences,
    );
  }

  void _listenAllChannelsRead() {
    _eventsSubscription?.add(
      _client.on<NotificationMarkReadEvent>().listen((event) {
        // If a cid is provided, it means it's for a specific channel.
        if (event.cid != null) return;

        // Update all channels' unread count to 0.
        for (final channel in channels.values) {
          channel.state?.unreadCount = 0;
        }
      }),
    );
  }

  void _listenChannelLeft() {
    _eventsSubscription?.add(
      _client
          .on(
            EventType.memberRemoved,
            EventType.notificationRemovedFromChannel,
          )
          .listen((event) async {
            final (user, channel) = switch (event) {
              MemberRemovedEvent(:final user, :final channel) => (user, channel),
              NotificationRemovedFromChannelEvent(:final user, :final channel) => (user, channel),
              _ => (null, null),
            };
            if (user == null || channel == null) return;

            final isCurrentUser = user.id == currentUser!.id;
            if (isCurrentUser) {
              await _client.chatPersistenceClient?.deleteChannels([channel.cid]);
              channels[channel.cid]?.dispose();
            }
          }),
    );
  }

  void _listenChannelDeleted() {
    _eventsSubscription?.add(
      _client
          .on(
            EventType.channelDeleted,
            EventType.notificationChannelDeleted,
          )
          .listen((event) async {
            final eventChannel = switch (event) {
              ChannelDeletedEvent(:final channel) => channel,
              NotificationChannelDeletedEvent(:final channel) => channel,
              _ => null,
            };
            if (eventChannel == null) return;

            await _client.chatPersistenceClient?.deleteChannels([eventChannel.cid]);
            channels[eventChannel.cid]?.dispose();
          }),
    );
  }

  void _listenUserMessagesDeleted() {
    _eventsSubscription?.add(
      _client.on<UserMessagesDeletedEvent>().listen((event) async {
        final cid = event.cid;
        // Only handle message deletions that are not channel specific
        // (i.e. user banned globally from the app)
        if (cid != null) return;

        // Iterate through all the available channels and send the event
        // to be handled by the respective channel instances.
        for (final cid in [...channels.keys]) {
          final channelEvent = event.copyWith(cid: cid);
          _client.handleEvent(channelEvent);
        }
      }),
    );
  }

  void _listenLocationShared() {
    _eventsSubscription?.add(
      _client.on<LocationSharedEvent>().listen((event) {
        final location = event.message.sharedLocation;
        if (location == null || location.isStatic) return;

        final currentUserId = currentUser?.id;
        if (currentUserId == null) return;
        if (location.userId != currentUserId) return;

        final newActiveLiveLocations = <Location>[
          ...activeLiveLocations.merge(
            [location],
            key: (it) => (it.userId, it.channelCid, it.createdByDeviceId),
            update: (original, updated) => updated,
          ),
        ];

        activeLiveLocations = newActiveLiveLocations;
      }),
    );
  }

  void _listenLocationUpdated() {
    _eventsSubscription?.add(
      _client.on<LocationUpdatedEvent>().listen((event) {
        final location = event.message.sharedLocation;
        if (location == null || location.isStatic) return;

        final currentUserId = currentUser?.id;
        if (currentUserId == null) return;
        if (location.userId != currentUserId) return;

        final newActiveLiveLocations = <Location>[
          ...activeLiveLocations.merge(
            [location],
            key: (it) => (it.userId, it.channelCid, it.createdByDeviceId),
            update: (original, updated) => updated,
          ),
        ];

        activeLiveLocations = newActiveLiveLocations;
      }),
    );
  }

  void _listenLocationExpired() {
    _eventsSubscription?.add(
      _client.on<LocationExpiredEvent>().listen((event) {
        final location = event.message.sharedLocation;
        if (location == null || location.isStatic) return;

        final currentUserId = currentUser?.id;
        if (currentUserId == null) return;
        if (location.userId != currentUserId) return;

        final newActiveLiveLocations = <Location>[
          ...activeLiveLocations.where(
            (it) => it.messageId != location.messageId,
          ),
        ];

        activeLiveLocations = newActiveLiveLocations;
      }),
    );
  }

  late final _locationExpirationScheduler = LiveLocationExpirationScheduler(
    onExpired: _handleLocationExpired,
  );

  // Emits a synthetic `location.expired` event for the expired [location].
  void _handleLocationExpired(Location location) {
    final lastUpdatedAt = DateTime.timestamp();

    final locationExpiredEvent = LocationExpiredEvent(
      cid: location.channelCid,
      message: Message(
        id: location.messageId,
        updatedAt: lastUpdatedAt,
        sharedLocation: location.copyWith(updatedAt: lastUpdatedAt),
      ),
    );

    _client.handleEvent(locationExpiredEvent);
  }

  final StreamChatClient _client;

  /// Sets the user currently interacting with the client
  /// note: this fully overrides the [currentUser]
  @internal
  set currentUser(OwnUser? user) {
    _computeUnreadCounts(user);
    _currentUserController.safeAdd(user);
  }

  /// Updates [users] with the users in [userList] that are new or changed.
  ///
  /// When a user is listed more than once, the last copy is kept.
  @internal
  void updateUsers(List<User?> userList) {
    final changedUsers = {
      for (final user in userList)
        if (user != null) user.id: user,
    }..removeWhere((id, user) => users[id] == user);

    if (changedUsers.isEmpty) return;
    _usersController.safeAdd({...users, ...changedUsers});
  }

  /// Update the passed [user] in state
  @internal
  void updateUser(User? user) => updateUsers([user]);

  /// The current user
  OwnUser? get currentUser => _currentUserController.valueOrNull;

  /// The current user as a stream
  Stream<OwnUser?> get currentUserStream => _currentUserController.stream;

  /// The current user
  Map<String, User> get users => _usersController.value;

  /// The current user as a stream
  Stream<Map<String, User>> get usersStream => _usersController.stream;

  /// The current active live locations shared by the user.
  List<Location> get activeLiveLocations => _activeLiveLocationsController.value;

  /// The current active live locations shared by the user as a stream.
  Stream<List<Location>> get activeLiveLocationsStream => _activeLiveLocationsController.stream;

  /// Sets the active live locations.
  @internal
  set activeLiveLocations(List<Location> locations) {
    // For safe-keeping, we filter out any inactive locations before update.
    final activeLocations = locations.where((it) => it.isActive).toList();
    _activeLiveLocationsController.safeAdd(activeLocations);

    // Reschedule the expiry timers for the updated set of active locations.
    _locationExpirationScheduler.schedule(activeLocations);
  }

  /// The current unread channels count
  int get unreadChannels => _unreadChannelsController.value;

  /// The current unread channels count as a stream
  Stream<int> get unreadChannelsStream => _unreadChannelsController.stream.distinct();

  /// The current unread thread count.
  int get unreadThreads => _unreadThreadsController.value;

  /// The current unread threads count as a stream.
  Stream<int> get unreadThreadsStream => _unreadThreadsController.stream.distinct();

  /// The current total unread messages count
  int get totalUnreadCount => _totalUnreadCountController.value;

  /// The current total unread messages count as a stream
  Stream<int> get totalUnreadCountStream => _totalUnreadCountController.stream.distinct();

  /// The current user's unsent scheduled messages.
  ///
  /// Failed ones last, each group earliest first, thread replies included.
  ///
  /// It lists the ones scheduled, loaded or changed on this device, each as of
  /// its latest change until it is sent or deleted. It is complete when
  /// [ScheduledMessageListState.hasLoadedAll] of [scheduledMessageListState]
  /// is true.
  List<ScheduledMessage> get scheduledMessages => scheduledMessageListState.scheduledMessages;

  /// The [scheduledMessages] as they change.
  ///
  /// Emits the current value on listen, then a new value each time they change.
  Stream<List<ScheduledMessage>> get scheduledMessagesStream {
    final scheduledMessages = scheduledMessageListStateStream.map((it) => it.scheduledMessages);

    return scheduledMessages.distinct(const ListEquality().equals);
  }

  /// The current user's scheduled messages and whether all are loaded.
  ScheduledMessageListState get scheduledMessageListState => _client._scheduledMessageManager.state;

  /// The [scheduledMessageListState] as it changes.
  ///
  /// Emits the current value on listen, then a new value each time it changes.
  Stream<ScheduledMessageListState> get scheduledMessageListStateStream {
    return _client._scheduledMessageManager.stream.distinct();
  }

  /// The current list of channels in memory as a stream
  Stream<Map<String, Channel>> get channelsStream => _channelsController.stream;

  /// The current list of channels in memory
  Map<String, Channel> get channels => _channelsController.value;

  @internal
  set channels(Map<String, Channel> newChannels) {
    _channelsController.safeAdd(newChannels);
  }

  /// Adds a list of channels to the current list of cached channels
  @internal
  void addChannels(Map<String, Channel> channelMap) {
    final newChannels = {...channels, ...channelMap};
    channels = newChannels;
  }

  /// Removes the channel from the cached list of [channels]
  @internal
  void removeChannel(String channelCid) {
    if (!channels.containsKey(channelCid)) return;
    channels = {...channels}..remove(channelCid);
  }

  @internal
  set blockedUserIds(List<String> blockedUserIds) {
    currentUser = currentUser?.copyWith(blockedUserIds: blockedUserIds);
  }

  /// Used internally for optimistic update of unread count
  @internal
  set totalUnreadCount(int unreadCount) {
    _totalUnreadCountController.safeAdd(unreadCount);
  }

  void _computeUnreadCounts(OwnUser? user) {
    if (user?.totalUnreadCount case final count?) {
      _totalUnreadCountController.safeAdd(count);
    }

    if (user?.unreadChannels case final count?) {
      _unreadChannelsController.safeAdd(count);
    }

    if (user?.unreadThreads case final count?) {
      _unreadThreadsController.safeAdd(count);
    }
  }

  final _channelsController = ImmutableMapBehaviorSubject<String, Channel>.seeded(const {});
  final _currentUserController = BehaviorSubject<OwnUser?>();
  final _usersController = ImmutableMapBehaviorSubject<String, User>.seeded(const {});
  final _unreadChannelsController = BehaviorSubject<int>.seeded(0);
  final _unreadThreadsController = BehaviorSubject<int>.seeded(0);
  final _totalUnreadCountController = BehaviorSubject<int>.seeded(0);
  final _activeLiveLocationsController = ImmutableListBehaviorSubject<Location>.seeded(const []);

  /// Call this method to dispose this object
  void dispose() {
    cancelEventSubscription();
    _currentUserController.close();
    _usersController.close();
    _unreadChannelsController.close();
    _unreadThreadsController.close();
    _totalUnreadCountController.close();
    _activeLiveLocationsController.close();
    _locationExpirationScheduler.cancel();

    _channelsController.close();
    for (final channel in channels.values) {
      channel.dispose(); // Dispose any remaining channels in memory.
    }
  }
}
