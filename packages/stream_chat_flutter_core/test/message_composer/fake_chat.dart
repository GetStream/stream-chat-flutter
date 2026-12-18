import 'dart:async';

import 'package:clock/clock.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

/// The capabilities of a member who may do everything a composer offers.
const allCapabilities = [
  ChannelCapability.sendMessage,
  ChannelCapability.sendReply,
  ChannelCapability.uploadFile,
  ChannelCapability.sendLinks,
  ChannelCapability.updateOwnMessage,
  ChannelCapability.sendPoll,
  ChannelCapability.shareLocation,
  ChannelCapability.notifyHere,
  ChannelCapability.notifyChannel,
  ChannelCapability.notifyRole,
  ChannelCapability.notifyGroup,
  ChannelCapability.scheduleMessage,
];

/// The user the tests are signed in as.
final signedInUser = OwnUser(id: 'me', name: 'Me');

/// A client that answers the calls a composer makes like the backend would.
class FakeClient extends Fake implements StreamChatClient {
  /// Creates a client signed in as [signedInUser].
  FakeClient({
    this.appSettings = const AppSettings(),
    this.users = const [],
    this.roles = const [],
    this.groups = const [],
    this.failsSearches = false,
  });

  /// The error the next [createPoll] fails with, if any.
  Object? createPollError;

  @override
  Future<Result<PollResponse>> createPoll(Poll poll) async {
    if (createPollError case final error?) {
      createPollError = null;
      return Result.failure(error);
    }
    createdPolls.add(poll);
    return Result.success(PollResponse(duration: '1ms', poll: poll));
  }

  /// The polls created, in order.
  final createdPolls = <Poll>[];

  @override
  AppSettings appSettings;

  /// The users of the app.
  ///
  /// A query by id returns the users with those ids; any other query returns
  /// them all.
  List<User> users;

  /// The roles that can be mentioned, returned by every role search.
  List<Role> roles;

  /// The user groups that can be mentioned, returned by every group search.
  List<UserGroup> groups;

  /// Whether role and group searches fail.
  bool failsSearches;

  /// The error user lookups fail with, if any.
  Error? userQueryError;

  /// The text of each role search, in order.
  final roleSearches = <String>[];

  /// The number of user queries made.
  int userQueries = 0;

  /// The team each group search was made for, in order.
  final groupSearchTeams = <String?>[];

  @override
  final ClientState state = _FakeClientState();

  _FakeClientState get _state => state as _FakeClientState;

  /// Lists [scheduled] in the client's scheduled messages, as the server would.
  void listScheduled(ScheduledMessage scheduled) => _state._list(scheduled);

  /// The edits of scheduled messages saved, in order.
  final scheduledEdits = <({String id, Message message, DateTime? scheduledAt})>[];

  /// The scheduled messages moved to a new time, in order.
  final reschedules = <({String id, DateTime scheduledAt})>[];

  /// The error the next scheduled-message edit fails with, if any.
  Object? updateScheduledError;

  @override
  Future<UpdateScheduledMessageResponse> updateScheduledMessage(
    String id,
    Message message, {
    DateTime? scheduledAt,
  }) async {
    if (updateScheduledError case final error?) {
      updateScheduledError = null;
      final listed = state.scheduledMessages.firstWhere((it) => it.id == id);
      final edited = listed.copyWith(
        message: message,
        scheduledAt: scheduledAt ?? listed.scheduledAt,
      );
      _state
        .._list(edited)
        .._list(
          edited.copyWith(
            status: ScheduledMessageStatus.failed,
            failure: const ScheduledMessageUpdatingFailed(isRetriable: true),
          ),
        );
      Error.throwWithStackTrace(error, StackTrace.current);
    }
    scheduledEdits.add((id: id, message: message, scheduledAt: scheduledAt));
    final listed = state.scheduledMessages.firstWhere((it) => it.id == id);
    final saved = listed.copyWith(
      message: message,
      scheduledAt: scheduledAt ?? listed.scheduledAt,
      status: ScheduledMessageStatus.scheduled,
    );
    _state._list(saved);
    return UpdateScheduledMessageResponse()..scheduledMessage = saved;
  }

  /// The error the next [rescheduleMessage] fails with, if any.
  Object? rescheduleError;

  @override
  Future<UpdateScheduledMessageResponse> rescheduleMessage(
    String id, {
    required DateTime scheduledAt,
  }) async {
    if (rescheduleError case final error?) {
      rescheduleError = null;
      Error.throwWithStackTrace(error, StackTrace.current);
    }
    reschedules.add((id: id, scheduledAt: scheduledAt));
    final listed = state.scheduledMessages.firstWhere((it) => it.id == id);
    final moved = listed.copyWith(scheduledAt: scheduledAt);
    _state._list(moved);
    return UpdateScheduledMessageResponse()..scheduledMessage = moved;
  }

  /// The previews returned for links, by URL.
  ///
  /// Any other link gets a preview titled with its URL.
  final previews = <String, OGAttachmentResponse>{};

  /// The URLs a preview was fetched for, in order.
  final enrichedUrls = <String>[];

  /// What preview fetches wait for, if anything.
  Completer<void>? enrichGate;

  /// The only link [enrichGate] holds back, or `null` for every link.
  String? enrichGateUrl;

  /// The error preview fetches fail with, if any.
  Object? enrichError;

  @override
  Future<Result<OGAttachmentResponse>> enrichUrl(String url) async {
    enrichedUrls.add(url);
    final gate = enrichGate;
    if (gate != null && (enrichGateUrl == null || enrichGateUrl == url)) {
      await gate.future;
    }
    if (enrichError case final error?) return Result.failure(error);
    final preview = previews[url] ?? OGAttachmentResponse(duration: '1ms', ogScrapeUrl: url, title: url);
    return Result.success(preview);
  }

  @override
  Future<QueryUsersResponse> queryUsers({
    bool? presence,
    UserFilter? filter,
    List<UserSort>? sort,
    PaginationParams? pagination,
  }) async {
    userQueries += 1;
    if (userQueryError case final error?) throw error;
    final found = switch (filter?.toJson()) {
      {'id': {r'$in': final List<Object?> ids}} => users.where((it) => ids.contains(it.id)).toList(),
      _ => users,
    };
    (state as _FakeClientState).users.addAll({for (final user in found) user.id: user});
    return QueryUsersResponse()..users = found;
  }

  @override
  Future<Result<SearchRolesResponse>> searchRoles(
    String query, {
    int? limit,
    String? nameGt,
    RoleType? roleType,
    bool? includeGlobalRoles,
  }) async {
    roleSearches.add(query);
    if (failsSearches) return Result.failure(Exception('role search failed'));
    return Result.success(SearchRolesResponse(duration: '1ms', roles: roles));
  }

  @override
  Future<Result<SearchUserGroupsResponse>> searchUserGroups(
    String query, {
    int? limit,
    String? nameGt,
    String? idGt,
    String? teamId,
  }) async {
    groupSearchTeams.add(teamId);
    if (failsSearches) return Result.failure(Exception('group search failed'));
    return Result.success(SearchUserGroupsResponse(duration: '1ms', userGroups: groups));
  }
}

class _FakeClientState extends Fake implements ClientState {
  @override
  OwnUser? get currentUser => signedInUser;

  final _channels = BehaviorSubject<Map<String, Channel>>.seeded(const {});

  @override
  Stream<Map<String, Channel>> get channelsStream => _channels.stream;

  @override
  final users = <String, User>{};

  // Adds [channel] to the client's channels, as a successful query does.
  void _add(Channel channel) => _channels.add({..._channels.value, channel.cid!: channel});

  final _scheduled = BehaviorSubject<List<ScheduledMessage>>.seeded(const []);

  @override
  List<ScheduledMessage> get scheduledMessages => _scheduled.value;

  @override
  Stream<List<ScheduledMessage>> get scheduledMessagesStream => _scheduled.stream;

  // Lists [scheduled] in place of the one with its id, if any.
  void _list(ScheduledMessage scheduled) {
    final others = _scheduled.value.where((it) => it.id != scheduled.id);
    _scheduled.add([...others, scheduled]);
  }
}

/// A sent message, with the options it was sent with.
typedef SentMessage = ({Message message, bool skipEnrichUrl, bool skipPush});

/// A channel that answers a composer like the backend would, and records it.
///
/// Its settings can change mid-test through [capabilities], [changeSettings],
/// [banCurrentUser] and [emit]. Create it inside `fakeAsync` when the test
/// moves time forward.
class FakeChannel extends Fake implements Channel {
  /// Creates a channel; one not [created] exists only after [watch].
  FakeChannel({
    FakeClient? client,
    List<ChannelCapability> capabilities = allCapabilities,
    bool created = true,
    this.frozen = false,
    this.cooldown = 0,
    bool polls = true,
    bool sharedLocations = true,
    List<Command> commands = const [],
    bool urlEnrichment = true,
    List<Member> members = const [],
    List<User> watchers = const [],
    this.memberCount,
    this.team,
    this.custom = const {},
  }) : client = client ?? FakeClient(),
       _created = created,
       _capabilities = BehaviorSubject.seeded(capabilities),
       config = ChannelConfig(
         polls: polls,
         sharedLocations: sharedLocations,
         commands: commands,
         urlEnrichment: urlEnrichment,
       ) {
    _state = FakeChannelState(members: members, watchers: watchers, config: config);
    memberCount ??= members.length;
    if (created) _initialized.complete(true);
  }

  @override
  final FakeClient client;

  @override
  String get cid => 'messaging:test';

  @override
  final Map<String, Object?> custom;

  @override
  ChannelConfig? config;

  @override
  bool frozen;

  @override
  int cooldown;

  @override
  int? memberCount;

  @override
  String? team;

  /// The member searches made, by the name typed.
  final memberSearches = <String?>[];

  /// The error member lookups fail with, if any.
  Error? memberQueryError;

  @override
  Future<QueryMembersResponse> queryMembers({
    MemberFilter? filter,
    List<MemberSort>? sort,
    PaginationParams? pagination,
  }) async {
    final name = switch (filter?.toJson()) {
      {'name': {r'$autocomplete': final String name}} => name,
      _ => null,
    };
    memberSearches.add(name);
    if (memberQueryError case final error?) throw error;
    final members = _state.members.where((it) {
      if (name == null) return true;
      return it.user?.nameOrId.toLowerCase().contains(name.toLowerCase()) ?? false;
    });
    return QueryMembersResponse()..members = members.toList();
  }

  bool _created;
  var _initialized = Completer<bool>();
  late final FakeChannelState _state;

  @override
  FakeChannelState? get state => _created ? _state : null;

  @override
  void dispose() => _created = false;

  var _initializedReads = 0;

  @override
  Future<bool> get initialized {
    // A loop waiting on a failed creation never yields to the event loop, so
    // it is stopped here rather than hanging the test.
    _initializedReads += 1;
    if (_initializedReads > 50) throw StateError('initialized was read in a loop');
    return _initialized.future;
  }

  /// The error the next [watch] fails with, if any.
  Object? watchError;

  /// How many times [watch] was called.
  int watchCalls = 0;

  @override
  Future<ChannelState> watch({
    bool presence = false,
    PaginationParams? messagesPagination,
    PaginationParams? membersPagination,
    PaginationParams? watchersPagination,
    bool includeScheduledMessages = false,
  }) async {
    watchCalls += 1;
    if (_initialized.isCompleted && !_created) _initialized = Completer<bool>();
    if (watchError case final error?) {
      watchError = null;
      _initialized.future.ignore();
      _initialized.completeError(error);
      return Future.error(error);
    }
    _created = true;
    if (!_initialized.isCompleted) _initialized.complete(true);
    (client.state as _FakeClientState)._add(this);
    return const ChannelState();
  }

  final BehaviorSubject<List<ChannelCapability>> _capabilities;

  /// What the current user may do in the channel.
  List<ChannelCapability> get capabilities => _capabilities.value;
  set capabilities(List<ChannelCapability> value) {
    _capabilities.add(value);
    _state.notifyChanged();
  }

  @override
  List<ChannelCapability> get ownCapabilities => _capabilities.value;

  @override
  Stream<List<ChannelCapability>> get ownCapabilitiesStream => _capabilities.stream.distinct();

  /// Changes the channel's settings and emits `channel.updated`.
  void changeSettings({bool? frozen, int? cooldown}) {
    if (frozen != null) this.frozen = frozen;
    if (cooldown != null) this.cooldown = cooldown;
    _state.notifyChanged();
    emit(Event(type: EventType.channelUpdated));
  }

  /// Bans the current user; the member updates after the event.
  void banCurrentUser() {
    emit(Event(type: EventType.userBanned, user: signedInUser));
    final banned = Member(user: signedInUser, banned: true);
    scheduleMicrotask(() => _state._updateCurrentUserMember(banned));
  }

  final _events = StreamController<Event>.broadcast();

  /// Delivers [event] to everyone listening to the channel.
  void emit(Event event) => _events.add(event);

  @override
  Stream<Event> on([String? eventType, String? eventType2, String? eventType3, String? eventType4]) {
    final types = [eventType, eventType2, eventType3, eventType4].nonNulls.toSet();
    if (types.isEmpty) return _events.stream;
    return _events.stream.where((event) => types.contains(event.type));
  }

  final _lastMessageAt = BehaviorSubject<DateTime?>.seeded(null);

  @override
  Stream<DateTime?> get currentUserLastMessageAtStream => _lastMessageAt.stream;

  @override
  int getRemainingCooldown({DateTime? lastMessageAt}) {
    if (cooldown <= 0 || ownCapabilities.contains(ChannelCapability.skipSlowMode)) return 0;
    final last = lastMessageAt ?? _lastMessageAt.value;
    if (last == null) return 0;
    final elapsed = clock.now().difference(last).inSeconds;
    return elapsed >= cooldown ? 0 : cooldown - elapsed;
  }

  /// Records [at] as when the current user last sent a message.
  set lastMessageAt(DateTime? at) => _lastMessageAt.add(at);

  /// The messages sent to the channel, in order.
  final sent = <SentMessage>[];

  /// The messages updated in the channel, in order.
  final updated = <SentMessage>[];

  /// The error the next send or update fails with, if any.
  Object? sendError;

  /// When set, sends and updates wait for it to complete.
  Completer<void>? sendGate;

  /// The messages scheduled, with the options they were scheduled with.
  final scheduled = <({Message message, DateTime scheduledAt, bool skipEnrichUrl, bool skipPush})>[];

  /// The error the next [scheduleMessage] fails with, if any.
  Object? scheduleError;

  /// Whether the time of the next [scheduleMessage] passes while it is
  /// scheduled, so the server sends the message at once.
  bool sendsScheduleAtOnce = false;

  @override
  Future<ScheduleMessageResponse> scheduleMessage(
    Message message, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    if (scheduleError case final error?) {
      scheduleError = null;
      Error.throwWithStackTrace(error, StackTrace.current);
    }
    if (!scheduledAt.isAfter(clock.now())) {
      throw ArgumentError.value(scheduledAt, 'scheduledAt', 'Must be in the future.');
    }
    scheduled.add((
      message: message,
      scheduledAt: scheduledAt,
      skipEnrichUrl: skipEnrichUrl,
      skipPush: skipPush,
    ));
    if (sendsScheduleAtOnce) {
      sendsScheduleAtOnce = false;
      sent.add((message: message, skipEnrichUrl: skipEnrichUrl, skipPush: skipPush));
      return ScheduleMessageResponse()..message = message;
    }
    final listed = _scheduledOf(message, scheduledAt, ScheduledMessageStatus.scheduled);
    client.listScheduled(listed);
    return ScheduleMessageResponse()
      ..message = message
      ..scheduledMessage = listed;
  }

  ScheduledMessage _scheduledOf(
    Message message,
    DateTime scheduledAt,
    ScheduledMessageStatus status,
  ) {
    return ScheduledMessage(
      cid: cid,
      user: signedInUser,
      message: message,
      scheduledAt: scheduledAt,
      status: status,
    );
  }

  @override
  Future<SendMessageResponse> sendMessage(
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    await _deliver();
    sent.add((message: message, skipEnrichUrl: skipEnrichUrl, skipPush: skipPush));
    _lastMessageAt.add(clock.now());
    return SendMessageResponse()..message = message;
  }

  @override
  Future<Result<SendMessageResponse>> sendPoll(Poll poll, {String? messageText}) async {
    final created = await client.createPoll(poll);
    if (created case Failure(:final error, :final stackTrace)) {
      return Result.failure(error, stackTrace);
    }

    final createdPoll = created.getOrThrow().poll;
    try {
      final message = Message(text: messageText, poll: createdPoll, pollId: createdPoll.id);
      return Result.success(await sendMessage(message));
    } catch (error, stackTrace) {
      return Result.failure(error, stackTrace);
    }
  }

  @override
  Future<UpdateMessageResponse> updateMessage(
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    await _deliver();
    updated.add((message: message, skipEnrichUrl: skipEnrichUrl, skipPush: skipPush));
    return UpdateMessageResponse()..message = message;
  }

  Future<void> _deliver() async {
    if (sendGate case final gate?) await gate.future;
    if (sendError case final error?) {
      sendError = null;
      await Future<void>.error(error);
    }
  }

  /// The threads a keystroke was reported for, `null` for the channel.
  final keyStrokes = <String?>[];

  /// The threads typing was stopped for, `null` for the channel.
  final stoppedTyping = <String?>[];

  @override
  Future<void> keyStroke([String? parentId]) async => keyStrokes.add(parentId);

  @override
  Future<void> stopTyping([String? parentId]) async => stoppedTyping.add(parentId);

  /// The drafts saved, in order.
  final savedDrafts = <DraftMessage>[];

  /// The threads a draft was deleted for, `null` for the channel.
  final deletedDrafts = <String?>[];

  /// The error the next [createDraft] fails with, if any; the draft is kept.
  Object? createDraftError;

  /// What [createDraft] waits for, if anything.
  Completer<void>? createDraftGate;

  /// What each [createDraft] call waits for in turn.
  final createDraftGates = <Completer<void>>[];

  @override
  Future<CreateDraftResponse> createDraft(DraftMessage draft) async {
    if (createDraftGate case final gate?) await gate.future;
    if (createDraftGates.isNotEmpty) await createDraftGates.removeAt(0).future;
    if (createDraftError case final error?) {
      createDraftError = null;
      final kept = Draft(channelCid: cid, createdAt: clock.now(), message: draft, parentId: draft.parentId);
      _storeDraft(draft.parentId, kept);
      await Future<void>.error(error);
    }
    savedDrafts.add(draft);
    final saved = Draft(channelCid: cid, createdAt: clock.now(), message: draft, parentId: draft.parentId);
    _storeDraft(draft.parentId, saved);
    return CreateDraftResponse()..draft = saved;
  }

  /// The error the next [deleteDraft] fails with, if any.
  Object? deleteDraftError;

  @override
  Future<EmptyResponse> deleteDraft({String? parentId}) async {
    if (deleteDraftError case final error?) {
      deleteDraftError = null;
      Error.throwWithStackTrace(error, StackTrace.current);
    }
    deletedDrafts.add(parentId);
    _storeDraft(parentId, null);
    return EmptyResponse();
  }

  /// The threads whose parent is not loaded, so the state keeps no draft.
  final unloadedParents = <String>{};

  /// Saves [draft] as if from another device.
  void saveDraftElsewhere(Draft? draft, {String? parentId}) {
    _storeDraft(parentId ?? draft?.parentId, draft);
  }

  // Keeps [draft] in the state and emits the event the server sends for it.
  void _storeDraft(String? parentId, Draft? draft) {
    // The server keeps it, but the state of an unloaded thread does not.
    if (parentId != null && unloadedParents.contains(parentId)) return;
    final before = parentId == null ? _state.draft : _state.threadDraft(parentId);
    _state._setDraft(parentId, draft);
    final empty = Draft(channelCid: cid, createdAt: clock.now(), message: DraftMessage(), parentId: parentId);
    final told = draft ?? before ?? empty;
    final type = draft == null ? EventType.draftDeleted : EventType.draftUpdated;
    emit(Event(type: type, cid: cid, draft: told));
  }
}

/// The state of a [FakeChannel]: its members and saved drafts.
class FakeChannelState extends Fake implements ChannelClientState {
  /// Creates the state of a channel with [members] and [config].
  FakeChannelState({required this.members, this.watchers = const [], this.config});

  /// The config of the channel, with its commands.
  final ChannelConfig? config;

  @override
  ChannelState get channelState => ChannelState(
    channel: ChannelModel(cid: 'messaging:test', config: config),
  );

  @override
  List<Member> members;

  @override
  List<User> watchers;

  @override
  Member? currentUserMember;

  final _membersChanged = StreamController<List<Member>>.broadcast();

  @override
  Stream<List<Member>> get membersStream => _membersChanged.stream;

  // Replaces the current user's member, as a member update does.
  void _updateCurrentUserMember(Member member) {
    currentUserMember = member;
    _membersChanged.add(members);
    notifyChanged();
  }

  final _stateChanged = StreamController<ChannelState>.broadcast();

  @override
  Stream<ChannelState> get channelStateStream => _stateChanged.stream;

  /// Tells listeners the state changed, as the client does for any update.
  void notifyChanged() => _stateChanged.add(const ChannelState());

  @override
  List<Message> messages = [];

  @override
  Map<String, List<Message>> threads = {};

  final _draft = BehaviorSubject<Draft?>.seeded(null);
  final _threadDrafts = <String, BehaviorSubject<Draft?>>{};

  BehaviorSubject<Draft?> _threadDraft(String parentId) {
    return _threadDrafts.putIfAbsent(parentId, () => BehaviorSubject.seeded(null));
  }

  // Replaces the saved draft of the channel, or of the thread of [parentId].
  void _setDraft(String? parentId, Draft? draft) {
    if (parentId == null) return _draft.add(draft);
    _threadDraft(parentId).add(draft);
  }

  @override
  Draft? get draft => _draft.value;

  @override
  Stream<Draft?> get draftStream => _draft.stream;

  @override
  Draft? threadDraft(String parentId) => _threadDraft(parentId).value;

  @override
  Stream<Draft?> threadDraftStream(String parentId) => _threadDraft(parentId).stream;
}

/// A message the current user sent earlier, ready to be edited or quoted.
Message sentMessage({String id = 'sent-1', String text = 'original', User? user}) {
  return Message(
    id: id,
    text: text,
    createdAt: DateTime(2026),
    user: user ?? signedInUser,
  ).copyWith(state: MessageState.sent);
}
