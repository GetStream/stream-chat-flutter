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

  /// Takes the scheduled message with [id] out of the list, as a send would.
  void unlistScheduled(String id) => _state._unlist(id);

  /// The edits of scheduled messages saved, in order.
  final scheduledEdits = <({String id, Message message, DateTime? scheduledAt})>[];

  /// The ids of the scheduled messages deleted, in order.
  final deletedScheduled = <String>[];

  /// The error the next scheduled-message edit fails with, if any.
  ///
  /// As the client does, the edit is listed at once, and stays listed as
  /// failed to save, at its new time.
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
      final edited = listed.copyWith(message: message, scheduledAt: scheduledAt ?? listed.scheduledAt);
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

  @override
  Future<DeleteScheduledMessageResponse> deleteScheduledMessage(String id) async {
    deletedScheduled.add(id);
    final listed = state.scheduledMessages.firstWhere((it) => it.id == id);
    _state._unlist(id);
    return DeleteScheduledMessageResponse()..scheduledMessage = listed;
  }

  /// The previews returned for links, by URL.
  ///
  /// Any other link gets a preview titled with its URL.
  final previews = <String, OGAttachmentResponse>{};

  /// The URLs a preview was fetched for, in order.
  final enrichedUrls = <String>[];

  /// When set, a preview fetch of [enrichGateUrl], or of any link when that
  /// is `null`, waits for it to complete.
  Completer<void>? enrichGate;

  /// The only link [enrichGate] holds back, if any.
  String? enrichGateUrl;

  /// The error preview fetches fail with, if any.
  ///
  /// The API answers a link with no OpenGraph data with a 4xx error.
  Object? enrichError;

  @override
  Future<Result<OGAttachmentResponse>> enrichUrl(String url) async {
    enrichedUrls.add(url);
    final gate = enrichGate;
    if (gate != null && (enrichGateUrl == null || enrichGateUrl == url)) {
      await gate.future;
    }
    if (enrichError case final error?) return Result.failure(error);
    return Result.success(previews[url] ?? OGAttachmentResponse(duration: '1ms', ogScrapeUrl: url, title: url));
  }

  @override
  Future<QueryUsersResponse> queryUsers({
    bool? presence,
    UserFilter? filter,
    List<UserSort>? sort,
    PaginationParams? pagination,
  }) async {
    userQueries += 1;
    final found = switch (filter?.toJson()) {
      {'id': {r'$in': final List<Object?> ids}} => users.where((it) => ids.contains(it.id)).toList(),
      _ => users,
    };
    // The client keeps the users it queried, as the real one does.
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

  // Takes the scheduled message with [id] out of the list.
  void _unlist(String id) => _scheduled.add([..._scheduled.value.where((it) => it.id != id)]);
}

/// A sent message, with the options it was sent with.
typedef SentMessage = ({Message message, bool skipEnrichUrl});

/// A channel that answers a composer like the backend would, and records it.
///
/// Its settings can change while a test runs, as they would on the server:
/// set [capabilities], call [changeSettings] or [banCurrentUser], or [emit]
/// an event.
///
/// It reads the time from `clock`, so a test inside `fakeAsync` controls
/// slow mode.
///
/// Create it inside the test body, or inside `fakeAsync` for a test that
/// moves time forward, so its streams run in the test's zone.
class FakeChannel extends Fake implements Channel {
  /// Creates a channel with the given settings.
  ///
  /// When [created] is false, it does not exist on the server until [watch].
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
    _state = FakeChannelState(members: members, watchers: watchers);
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
    final members = _state.members.where((it) {
      if (name == null) return true;
      return it.user?.name.toLowerCase().contains(name.toLowerCase()) ?? false;
    });
    return QueryMembersResponse()..members = members.toList();
  }

  bool _created;
  var _initialized = Completer<bool>();
  late final FakeChannelState _state;

  @override
  FakeChannelState? get state => _created ? _state : null;

  /// Drops the channel's state, as [Channel.dispose] does.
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
    // Like the SDK, a new attempt replaces the result of a failed one, and a
    // failed attempt fails `initialized`.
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

  /// Changes the channel's settings and tells the composer.
  ///
  /// It tells the composer as a `channel.updated` event does.
  void changeSettings({bool? frozen, int? cooldown}) {
    if (frozen != null) this.frozen = frozen;
    if (cooldown != null) this.cooldown = cooldown;
    _state.notifyChanged();
    emit(Event(type: EventType.channelUpdated));
  }

  /// Bans the current user from the channel.
  ///
  /// As the real client does, the member is updated only after the event,
  /// once it is fetched.
  void banCurrentUser() {
    emit(Event(type: EventType.userBanned, user: signedInUser));
    scheduleMicrotask(() => _state.updateCurrentUserMember(Member(user: signedInUser, banned: true)));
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

  /// The polls sent to the channel, in order, with the text sent with them.
  List<({Poll poll, String? text})> get polls => [
    for (final it in sent)
      if (it.message.poll case final poll?) (poll: poll, text: it.message.text),
  ];

  /// The error the next send or update fails with, if any.
  Object? sendError;

  /// When set, sends and updates wait for it to complete.
  Completer<void>? sendGate;

  /// The messages scheduled, with the options they were scheduled with.
  final scheduled = <({Message message, DateTime scheduledAt, bool skipEnrichUrl})>[];

  /// The error the next [scheduleMessage] fails with, if any.
  Object? scheduleError;

  /// Whether a failed [scheduleMessage] leaves the message listed as failed,
  /// as the client does for a failure that may pass.
  bool listsFailedSchedule = false;

  /// Whether the time of the next [scheduleMessage] passes while it is
  /// scheduled, so the server sends the message at once.
  bool sendsScheduleAtOnce = false;

  /// Schedules [message], or, as the client does, throws an [ArgumentError]
  /// for a [scheduledAt] that is not in the future.
  @override
  Future<ScheduleMessageResponse> scheduleMessage(
    Message message, {
    required DateTime scheduledAt,
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    if (scheduleError case final error?) {
      scheduleError = null;
      if (listsFailedSchedule) {
        client.listScheduled(_scheduledOf(message, scheduledAt, ScheduledMessageStatus.failed));
      }
      Error.throwWithStackTrace(error, StackTrace.current);
    }
    if (!scheduledAt.isAfter(clock.now())) {
      throw ArgumentError.value(scheduledAt, 'scheduledAt', 'Must be in the future.');
    }
    scheduled.add((message: message, scheduledAt: scheduledAt, skipEnrichUrl: skipEnrichUrl));
    if (sendsScheduleAtOnce) {
      sendsScheduleAtOnce = false;
      sent.add((message: message, skipEnrichUrl: skipEnrichUrl));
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
  Future<SendMessageResponse> sendMessage(Message message, {bool skipPush = false, bool skipEnrichUrl = false}) async {
    await _deliver();
    sent.add((message: message, skipEnrichUrl: skipEnrichUrl));
    _lastMessageAt.add(clock.now());
    return SendMessageResponse()..message = message;
  }

  @override
  Future<UpdateMessageResponse> updateMessage(
    Message message, {
    bool skipPush = false,
    bool skipEnrichUrl = false,
  }) async {
    await _deliver();
    updated.add((message: message, skipEnrichUrl: skipEnrichUrl));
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

  /// The error the next [createDraft] fails with, if any.
  ///
  /// The draft is kept in the state anyway, as `Channel.createDraft` keeps
  /// it when its request fails.
  Object? createDraftError;

  /// What [createDraft] waits for before it saves, if anything.
  Completer<void>? createDraftGate;

  /// What each [createDraft] call in turn waits for, the first call the
  /// first gate.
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

  @override
  Future<EmptyResponse> deleteDraft({String? parentId}) async {
    deletedDrafts.add(parentId);
    _storeDraft(parentId, null);
    return EmptyResponse();
  }

  /// Thread drafts kept on the server only, as for a thread whose parent
  /// message is not loaded.
  final serverThreadDrafts = <String, Draft>{};

  /// The threads whose parent message is not loaded.
  ///
  /// The state keeps no draft for them, as the real state drops one.
  final unloadedParents = <String>{};

  @override
  Future<GetDraftResponse> getDraft({String? parentId}) async {
    final draft = parentId == null ? _state.draft : _state.threadDraft(parentId) ?? serverThreadDrafts[parentId];
    if (draft == null) throw StateError('draft not found');
    return GetDraftResponse()..draft = draft;
  }

  /// Stores [draft] as the saved draft.
  ///
  /// It stands for a draft saved on another device.
  void saveDraftElsewhere(Draft? draft, {String? parentId}) => _storeDraft(parentId ?? draft?.parentId, draft);

  // Keeps [draft] in the state and tells listeners with the event the server
  // sends for it, as for any device.
  void _storeDraft(String? parentId, Draft? draft) {
    if (parentId != null && unloadedParents.contains(parentId)) {
      if (draft == null) {
        serverThreadDrafts.remove(parentId);
      } else {
        serverThreadDrafts[parentId] = draft;
      }
      return;
    }
    final before = parentId == null ? _state.draft : _state.threadDraft(parentId);
    _state.setDraft(parentId, draft);
    final told =
        draft ?? before ?? Draft(channelCid: cid, createdAt: clock.now(), message: DraftMessage(), parentId: parentId);
    emit(Event(type: draft == null ? EventType.draftDeleted : EventType.draftUpdated, cid: cid, draft: told));
  }
}

/// The state of a [FakeChannel]: its members and saved drafts.
class FakeChannelState extends Fake implements ChannelClientState {
  /// Creates the state of a channel with [members].
  FakeChannelState({required this.members, this.watchers = const []});

  @override
  List<Member> members;

  @override
  List<User> watchers;

  @override
  Member? currentUserMember;

  final _membersChanged = StreamController<List<Member>>.broadcast();

  @override
  Stream<List<Member>> get membersStream => _membersChanged.stream;

  /// Replaces the current user's member, as a member update does.
  void updateCurrentUserMember(Member member) {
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

  /// Replaces the saved draft of the channel, or of the thread of [parentId].
  void setDraft(String? parentId, Draft? draft) {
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

/// An interceptor that runs the given callbacks, and passes through the rest.
final class HookInterceptor extends StreamMessageComposerInterceptor {
  /// Creates an interceptor running the given callbacks.
  const HookInterceptor({
    this.send,
    this.sendResult,
    this.saveDraft,
    this.restoreDraft,
    this.startEdit,
  });

  /// Runs in place of [onSend].
  final FutureOr<Message?> Function(MessageComposerSendDetails details)? send;

  /// Runs in place of [onSendResult].
  final FutureOr<void> Function(MessageComposerSendResultDetails details)? sendResult;

  /// Runs in place of [onSaveDraft].
  final FutureOr<Message?> Function(MessageComposerDraftDetails details)? saveDraft;

  /// Runs in place of [onRestoreDraft].
  final FutureOr<Message> Function(MessageComposerDraftDetails details)? restoreDraft;

  /// Runs in place of [onStartEdit].
  final FutureOr<Message> Function(MessageComposerEditDetails details)? startEdit;

  @override
  FutureOr<Message?> onSend(MessageComposerSendDetails details) {
    final hook = send;
    return hook == null ? super.onSend(details) : hook(details);
  }

  @override
  FutureOr<void> onSendResult(MessageComposerSendResultDetails details) => sendResult?.call(details);

  @override
  FutureOr<Message?> onSaveDraft(MessageComposerDraftDetails details) {
    final hook = saveDraft;
    return hook == null ? super.onSaveDraft(details) : hook(details);
  }

  @override
  FutureOr<Message> onRestoreDraft(MessageComposerDraftDetails details) {
    final hook = restoreDraft;
    return hook == null ? super.onRestoreDraft(details) : hook(details);
  }

  @override
  FutureOr<Message> onStartEdit(MessageComposerEditDetails details) {
    final hook = startEdit;
    return hook == null ? super.onStartEdit(details) : hook(details);
  }
}
