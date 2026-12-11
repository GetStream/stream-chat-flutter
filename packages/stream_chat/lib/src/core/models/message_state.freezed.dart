// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;
MessageState _$MessageStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'initial':
      return MessageInitial.fromJson(json);
    case 'outgoing':
      return MessageOutgoing.fromJson(json);
    case 'completed':
      return MessageCompleted.fromJson(json);
    case 'failed':
      return MessageFailed.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'MessageState',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$MessageState {
  /// Serializes this MessageState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is MessageState);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageState()';
  }
}

/// @nodoc
class $MessageStateCopyWith<$Res> {
  $MessageStateCopyWith(MessageState _, $Res Function(MessageState) __);
}

/// @nodoc
@JsonSerializable()
class MessageInitial implements MessageState {
  const MessageInitial({String? $type}) : $type = $type ?? 'initial';
  factory MessageInitial.fromJson(Map<String, dynamic> json) => _$MessageInitialFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  Map<String, dynamic> toJson() {
    return _$MessageInitialToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is MessageInitial);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'MessageState.initial()';
  }
}

/// @nodoc
class $MessageInitialCopyWith<$Res> implements $MessageStateCopyWith<$Res> {
  $MessageInitialCopyWith(MessageInitial _, $Res Function(MessageInitial) __);
}

/// @nodoc
class _$MessageInitialCopyWithImpl<$Res> implements $MessageInitialCopyWith<$Res> {
  _$MessageInitialCopyWithImpl(this._self, this._then);

  final MessageInitial _self;
  final $Res Function(MessageInitial) _then;
}

/// @nodoc
@JsonSerializable()
class MessageOutgoing implements MessageState {
  const MessageOutgoing({required this.state, String? $type}) : $type = $type ?? 'outgoing';
  factory MessageOutgoing.fromJson(Map<String, dynamic> json) => _$MessageOutgoingFromJson(json);

  final OutgoingState state;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageOutgoingCopyWith<MessageOutgoing> get copyWith =>
      _$MessageOutgoingCopyWithImpl<MessageOutgoing>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MessageOutgoingToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageOutgoing &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, state);
  }

  @override
  String toString() {
    return 'MessageState.outgoing(state: $state)';
  }
}

/// @nodoc
abstract mixin class $MessageOutgoingCopyWith<$Res> implements $MessageStateCopyWith<$Res> {
  factory $MessageOutgoingCopyWith(
    MessageOutgoing value,
    $Res Function(MessageOutgoing) _then,
  ) = _$MessageOutgoingCopyWithImpl;
  @useResult
  $Res call({OutgoingState state});

  $OutgoingStateCopyWith<$Res> get state;
}

/// @nodoc
class _$MessageOutgoingCopyWithImpl<$Res> implements $MessageOutgoingCopyWith<$Res> {
  _$MessageOutgoingCopyWithImpl(this._self, this._then);

  final MessageOutgoing _self;
  final $Res Function(MessageOutgoing) _then;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? state = null}) {
    return _then(
      MessageOutgoing(
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as OutgoingState,
      ),
    );
  }

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $OutgoingStateCopyWith<$Res> get state {
    return $OutgoingStateCopyWith<$Res>(_self.state, (value) {
      return _then(_self.copyWith(state: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class MessageCompleted implements MessageState {
  const MessageCompleted({required this.state, String? $type}) : $type = $type ?? 'completed';
  factory MessageCompleted.fromJson(Map<String, dynamic> json) => _$MessageCompletedFromJson(json);

  final CompletedState state;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageCompletedCopyWith<MessageCompleted> get copyWith =>
      _$MessageCompletedCopyWithImpl<MessageCompleted>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MessageCompletedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageCompleted &&
            (identical(other.state, state) || other.state == state));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, state);
  }

  @override
  String toString() {
    return 'MessageState.completed(state: $state)';
  }
}

/// @nodoc
abstract mixin class $MessageCompletedCopyWith<$Res> implements $MessageStateCopyWith<$Res> {
  factory $MessageCompletedCopyWith(
    MessageCompleted value,
    $Res Function(MessageCompleted) _then,
  ) = _$MessageCompletedCopyWithImpl;
  @useResult
  $Res call({CompletedState state});

  $CompletedStateCopyWith<$Res> get state;
}

/// @nodoc
class _$MessageCompletedCopyWithImpl<$Res> implements $MessageCompletedCopyWith<$Res> {
  _$MessageCompletedCopyWithImpl(this._self, this._then);

  final MessageCompleted _self;
  final $Res Function(MessageCompleted) _then;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? state = null}) {
    return _then(
      MessageCompleted(
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as CompletedState,
      ),
    );
  }

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $CompletedStateCopyWith<$Res> get state {
    return $CompletedStateCopyWith<$Res>(_self.state, (value) {
      return _then(_self.copyWith(state: value));
    });
  }
}

/// @nodoc
@JsonSerializable()
class MessageFailed implements MessageState {
  const MessageFailed({required this.state, this.reason, String? $type}) : $type = $type ?? 'failed';
  factory MessageFailed.fromJson(Map<String, dynamic> json) => _$MessageFailedFromJson(json);

  final FailedState state;
  final Object? reason;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageFailedCopyWith<MessageFailed> get copyWith => _$MessageFailedCopyWithImpl<MessageFailed>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$MessageFailedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageFailed &&
            (identical(other.state, state) || other.state == state) &&
            const DeepCollectionEquality().equals(other.reason, reason));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      state,
      const DeepCollectionEquality().hash(reason),
    );
  }

  @override
  String toString() {
    return 'MessageState.failed(state: $state, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $MessageFailedCopyWith<$Res> implements $MessageStateCopyWith<$Res> {
  factory $MessageFailedCopyWith(
    MessageFailed value,
    $Res Function(MessageFailed) _then,
  ) = _$MessageFailedCopyWithImpl;
  @useResult
  $Res call({FailedState state, Object? reason});

  $FailedStateCopyWith<$Res> get state;
}

/// @nodoc
class _$MessageFailedCopyWithImpl<$Res> implements $MessageFailedCopyWith<$Res> {
  _$MessageFailedCopyWithImpl(this._self, this._then);

  final MessageFailed _self;
  final $Res Function(MessageFailed) _then;

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? state = null, Object? reason = freezed}) {
    return _then(
      MessageFailed(
        state: null == state
            ? _self.state
            : state // ignore: cast_nullable_to_non_nullable
                  as FailedState,
        reason: freezed == reason ? _self.reason : reason,
      ),
    );
  }

  /// Create a copy of MessageState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $FailedStateCopyWith<$Res> get state {
    return $FailedStateCopyWith<$Res>(_self.state, (value) {
      return _then(_self.copyWith(state: value));
    });
  }
}

OutgoingState _$OutgoingStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'sending':
      return Sending.fromJson(json);
    case 'updating':
      return Updating.fromJson(json);
    case 'partialUpdating':
      return PartialUpdating.fromJson(json);
    case 'deleting':
      return Deleting.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'OutgoingState',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$OutgoingState {
  /// Serializes this OutgoingState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is OutgoingState);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'OutgoingState()';
  }
}

/// @nodoc
class $OutgoingStateCopyWith<$Res> {
  $OutgoingStateCopyWith(OutgoingState _, $Res Function(OutgoingState) __);
}

/// @nodoc
@JsonSerializable()
class Sending implements OutgoingState {
  const Sending({
    this.skipPush = false,
    this.skipEnrichUrl = false,
    String? $type,
  }) : $type = $type ?? 'sending';
  factory Sending.fromJson(Map<String, dynamic> json) => _$SendingFromJson(json);

  @JsonKey()
  final bool skipPush;
  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendingCopyWith<Sending> get copyWith => _$SendingCopyWithImpl<Sending>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SendingToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Sending &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, skipPush, skipEnrichUrl);
  }

  @override
  String toString() {
    return 'OutgoingState.sending(skipPush: $skipPush, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $SendingCopyWith<$Res> implements $OutgoingStateCopyWith<$Res> {
  factory $SendingCopyWith(Sending value, $Res Function(Sending) _then) = _$SendingCopyWithImpl;
  @useResult
  $Res call({bool skipPush, bool skipEnrichUrl});
}

/// @nodoc
class _$SendingCopyWithImpl<$Res> implements $SendingCopyWith<$Res> {
  _$SendingCopyWithImpl(this._self, this._then);

  final Sending _self;
  final $Res Function(Sending) _then;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? skipPush = null, Object? skipEnrichUrl = null}) {
    return _then(
      Sending(
        skipPush: null == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class Updating implements OutgoingState {
  const Updating({
    this.skipPush = false,
    this.skipEnrichUrl = false,
    String? $type,
  }) : $type = $type ?? 'updating';
  factory Updating.fromJson(Map<String, dynamic> json) => _$UpdatingFromJson(json);

  @JsonKey()
  final bool skipPush;
  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatingCopyWith<Updating> get copyWith => _$UpdatingCopyWithImpl<Updating>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UpdatingToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Updating &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, skipPush, skipEnrichUrl);
  }

  @override
  String toString() {
    return 'OutgoingState.updating(skipPush: $skipPush, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $UpdatingCopyWith<$Res> implements $OutgoingStateCopyWith<$Res> {
  factory $UpdatingCopyWith(Updating value, $Res Function(Updating) _then) = _$UpdatingCopyWithImpl;
  @useResult
  $Res call({bool skipPush, bool skipEnrichUrl});
}

/// @nodoc
class _$UpdatingCopyWithImpl<$Res> implements $UpdatingCopyWith<$Res> {
  _$UpdatingCopyWithImpl(this._self, this._then);

  final Updating _self;
  final $Res Function(Updating) _then;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? skipPush = null, Object? skipEnrichUrl = null}) {
    return _then(
      Updating(
        skipPush: null == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class PartialUpdating implements OutgoingState {
  const PartialUpdating({
    Map<String, Object?>? set,
    List<String>? unset,
    this.skipEnrichUrl = false,
    String? $type,
  }) : _set = set,
       _unset = unset,
       $type = $type ?? 'partialUpdating';
  factory PartialUpdating.fromJson(Map<String, dynamic> json) => _$PartialUpdatingFromJson(json);

  final Map<String, Object?>? _set;
  Map<String, Object?>? get set {
    final value = _set;
    if (value == null) return null;
    if (_set is EqualUnmodifiableMapView) return _set;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final List<String>? _unset;
  List<String>? get unset {
    final value = _unset;
    if (value == null) return null;
    if (_unset is EqualUnmodifiableListView) return _unset;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PartialUpdatingCopyWith<PartialUpdating> get copyWith =>
      _$PartialUpdatingCopyWithImpl<PartialUpdating>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$PartialUpdatingToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PartialUpdating &&
            const DeepCollectionEquality().equals(other.set, _set) &&
            const DeepCollectionEquality().equals(other.unset, _unset) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_set),
      const DeepCollectionEquality().hash(_unset),
      skipEnrichUrl,
    );
  }

  @override
  String toString() {
    return 'OutgoingState.partialUpdating(set: $set, unset: $unset, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $PartialUpdatingCopyWith<$Res> implements $OutgoingStateCopyWith<$Res> {
  factory $PartialUpdatingCopyWith(
    PartialUpdating value,
    $Res Function(PartialUpdating) _then,
  ) = _$PartialUpdatingCopyWithImpl;
  @useResult
  $Res call({
    Map<String, Object?>? set,
    List<String>? unset,
    bool skipEnrichUrl,
  });
}

/// @nodoc
class _$PartialUpdatingCopyWithImpl<$Res> implements $PartialUpdatingCopyWith<$Res> {
  _$PartialUpdatingCopyWithImpl(this._self, this._then);

  final PartialUpdating _self;
  final $Res Function(PartialUpdating) _then;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? set = freezed,
    Object? unset = freezed,
    Object? skipEnrichUrl = null,
  }) {
    return _then(
      PartialUpdating(
        set: freezed == set
            ? _self._set
            : set // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
        unset: freezed == unset
            ? _self._unset
            : unset // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class Deleting implements OutgoingState {
  const Deleting({
    this.scope = MessageDeleteScope.softDeleteForAll,
    String? $type,
  }) : $type = $type ?? 'deleting';
  factory Deleting.fromJson(Map<String, dynamic> json) => _$DeletingFromJson(json);

  @JsonKey()
  final MessageDeleteScope scope;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletingCopyWith<Deleting> get copyWith => _$DeletingCopyWithImpl<Deleting>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeletingToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Deleting &&
            (identical(other.scope, scope) || other.scope == scope));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, scope);
  }

  @override
  String toString() {
    return 'OutgoingState.deleting(scope: $scope)';
  }
}

/// @nodoc
abstract mixin class $DeletingCopyWith<$Res> implements $OutgoingStateCopyWith<$Res> {
  factory $DeletingCopyWith(Deleting value, $Res Function(Deleting) _then) = _$DeletingCopyWithImpl;
  @useResult
  $Res call({MessageDeleteScope scope});

  $MessageDeleteScopeCopyWith<$Res> get scope;
}

/// @nodoc
class _$DeletingCopyWithImpl<$Res> implements $DeletingCopyWith<$Res> {
  _$DeletingCopyWithImpl(this._self, this._then);

  final Deleting _self;
  final $Res Function(Deleting) _then;

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? scope = null}) {
    return _then(
      Deleting(
        scope: null == scope
            ? _self.scope
            : scope // ignore: cast_nullable_to_non_nullable
                  as MessageDeleteScope,
      ),
    );
  }

  /// Create a copy of OutgoingState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDeleteScopeCopyWith<$Res> get scope {
    return $MessageDeleteScopeCopyWith<$Res>(_self.scope, (value) {
      return _then(_self.copyWith(scope: value));
    });
  }
}

CompletedState _$CompletedStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'sent':
      return Sent.fromJson(json);
    case 'updated':
      return Updated.fromJson(json);
    case 'deleted':
      return Deleted.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'CompletedState',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$CompletedState {
  /// Serializes this CompletedState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is CompletedState);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CompletedState()';
  }
}

/// @nodoc
class $CompletedStateCopyWith<$Res> {
  $CompletedStateCopyWith(CompletedState _, $Res Function(CompletedState) __);
}

/// @nodoc
@JsonSerializable()
class Sent implements CompletedState {
  const Sent({String? $type}) : $type = $type ?? 'sent';
  factory Sent.fromJson(Map<String, dynamic> json) => _$SentFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  Map<String, dynamic> toJson() {
    return _$SentToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is Sent);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CompletedState.sent()';
  }
}

/// @nodoc
class $SentCopyWith<$Res> implements $CompletedStateCopyWith<$Res> {
  $SentCopyWith(Sent _, $Res Function(Sent) __);
}

/// @nodoc
class _$SentCopyWithImpl<$Res> implements $SentCopyWith<$Res> {
  _$SentCopyWithImpl(this._self, this._then);

  final Sent _self;
  final $Res Function(Sent) _then;
}

/// @nodoc
@JsonSerializable()
class Updated implements CompletedState {
  const Updated({String? $type}) : $type = $type ?? 'updated';
  factory Updated.fromJson(Map<String, dynamic> json) => _$UpdatedFromJson(json);

  @JsonKey(name: 'runtimeType')
  final String $type;

  @override
  Map<String, dynamic> toJson() {
    return _$UpdatedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is Updated);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'CompletedState.updated()';
  }
}

/// @nodoc
class $UpdatedCopyWith<$Res> implements $CompletedStateCopyWith<$Res> {
  $UpdatedCopyWith(Updated _, $Res Function(Updated) __);
}

/// @nodoc
class _$UpdatedCopyWithImpl<$Res> implements $UpdatedCopyWith<$Res> {
  _$UpdatedCopyWithImpl(this._self, this._then);

  final Updated _self;
  final $Res Function(Updated) _then;
}

/// @nodoc
@JsonSerializable()
class Deleted implements CompletedState {
  const Deleted({
    this.scope = MessageDeleteScope.softDeleteForAll,
    String? $type,
  }) : $type = $type ?? 'deleted';
  factory Deleted.fromJson(Map<String, dynamic> json) => _$DeletedFromJson(json);

  @JsonKey()
  final MessageDeleteScope scope;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of CompletedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletedCopyWith<Deleted> get copyWith => _$DeletedCopyWithImpl<Deleted>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeletedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is Deleted &&
            (identical(other.scope, scope) || other.scope == scope));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, scope);
  }

  @override
  String toString() {
    return 'CompletedState.deleted(scope: $scope)';
  }
}

/// @nodoc
abstract mixin class $DeletedCopyWith<$Res> implements $CompletedStateCopyWith<$Res> {
  factory $DeletedCopyWith(Deleted value, $Res Function(Deleted) _then) = _$DeletedCopyWithImpl;
  @useResult
  $Res call({MessageDeleteScope scope});

  $MessageDeleteScopeCopyWith<$Res> get scope;
}

/// @nodoc
class _$DeletedCopyWithImpl<$Res> implements $DeletedCopyWith<$Res> {
  _$DeletedCopyWithImpl(this._self, this._then);

  final Deleted _self;
  final $Res Function(Deleted) _then;

  /// Create a copy of CompletedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? scope = null}) {
    return _then(
      Deleted(
        scope: null == scope
            ? _self.scope
            : scope // ignore: cast_nullable_to_non_nullable
                  as MessageDeleteScope,
      ),
    );
  }

  /// Create a copy of CompletedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDeleteScopeCopyWith<$Res> get scope {
    return $MessageDeleteScopeCopyWith<$Res>(_self.scope, (value) {
      return _then(_self.copyWith(scope: value));
    });
  }
}

FailedState _$FailedStateFromJson(Map<String, dynamic> json) {
  switch (json['runtimeType']) {
    case 'sendingFailed':
      return SendingFailed.fromJson(json);
    case 'updatingFailed':
      return UpdatingFailed.fromJson(json);
    case 'partialUpdatingFailed':
      return PartialUpdatingFailed.fromJson(json);
    case 'deletingFailed':
      return DeletingFailed.fromJson(json);

    default:
      throw CheckedFromJsonException(
        json,
        'runtimeType',
        'FailedState',
        'Invalid union type "${json['runtimeType']}"!',
      );
  }
}

/// @nodoc
mixin _$FailedState {
  /// Serializes this FailedState to a JSON map.
  Map<String, dynamic> toJson();

  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is FailedState);
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'FailedState()';
  }
}

/// @nodoc
class $FailedStateCopyWith<$Res> {
  $FailedStateCopyWith(FailedState _, $Res Function(FailedState) __);
}

/// @nodoc
@JsonSerializable()
class SendingFailed implements FailedState {
  const SendingFailed({
    this.skipPush = false,
    this.skipEnrichUrl = false,
    String? $type,
  }) : $type = $type ?? 'sendingFailed';
  factory SendingFailed.fromJson(Map<String, dynamic> json) => _$SendingFailedFromJson(json);

  @JsonKey()
  final bool skipPush;
  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendingFailedCopyWith<SendingFailed> get copyWith => _$SendingFailedCopyWithImpl<SendingFailed>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$SendingFailedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendingFailed &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, skipPush, skipEnrichUrl);
  }

  @override
  String toString() {
    return 'FailedState.sendingFailed(skipPush: $skipPush, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $SendingFailedCopyWith<$Res> implements $FailedStateCopyWith<$Res> {
  factory $SendingFailedCopyWith(
    SendingFailed value,
    $Res Function(SendingFailed) _then,
  ) = _$SendingFailedCopyWithImpl;
  @useResult
  $Res call({bool skipPush, bool skipEnrichUrl});
}

/// @nodoc
class _$SendingFailedCopyWithImpl<$Res> implements $SendingFailedCopyWith<$Res> {
  _$SendingFailedCopyWithImpl(this._self, this._then);

  final SendingFailed _self;
  final $Res Function(SendingFailed) _then;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? skipPush = null, Object? skipEnrichUrl = null}) {
    return _then(
      SendingFailed(
        skipPush: null == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class UpdatingFailed implements FailedState {
  const UpdatingFailed({
    this.skipPush = false,
    this.skipEnrichUrl = false,
    String? $type,
  }) : $type = $type ?? 'updatingFailed';
  factory UpdatingFailed.fromJson(Map<String, dynamic> json) => _$UpdatingFailedFromJson(json);

  @JsonKey()
  final bool skipPush;
  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $UpdatingFailedCopyWith<UpdatingFailed> get copyWith =>
      _$UpdatingFailedCopyWithImpl<UpdatingFailed>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$UpdatingFailedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is UpdatingFailed &&
            (identical(other.skipPush, skipPush) || other.skipPush == skipPush) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, skipPush, skipEnrichUrl);
  }

  @override
  String toString() {
    return 'FailedState.updatingFailed(skipPush: $skipPush, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $UpdatingFailedCopyWith<$Res> implements $FailedStateCopyWith<$Res> {
  factory $UpdatingFailedCopyWith(
    UpdatingFailed value,
    $Res Function(UpdatingFailed) _then,
  ) = _$UpdatingFailedCopyWithImpl;
  @useResult
  $Res call({bool skipPush, bool skipEnrichUrl});
}

/// @nodoc
class _$UpdatingFailedCopyWithImpl<$Res> implements $UpdatingFailedCopyWith<$Res> {
  _$UpdatingFailedCopyWithImpl(this._self, this._then);

  final UpdatingFailed _self;
  final $Res Function(UpdatingFailed) _then;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? skipPush = null, Object? skipEnrichUrl = null}) {
    return _then(
      UpdatingFailed(
        skipPush: null == skipPush
            ? _self.skipPush
            : skipPush // ignore: cast_nullable_to_non_nullable
                  as bool,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class PartialUpdatingFailed implements FailedState {
  const PartialUpdatingFailed({
    Map<String, Object?>? set,
    List<String>? unset,
    this.skipEnrichUrl = false,
    String? $type,
  }) : _set = set,
       _unset = unset,
       $type = $type ?? 'partialUpdatingFailed';
  factory PartialUpdatingFailed.fromJson(Map<String, dynamic> json) => _$PartialUpdatingFailedFromJson(json);

  final Map<String, Object?>? _set;
  Map<String, Object?>? get set {
    final value = _set;
    if (value == null) return null;
    if (_set is EqualUnmodifiableMapView) return _set;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableMapView(value);
  }

  final List<String>? _unset;
  List<String>? get unset {
    final value = _unset;
    if (value == null) return null;
    if (_unset is EqualUnmodifiableListView) return _unset;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @JsonKey()
  final bool skipEnrichUrl;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PartialUpdatingFailedCopyWith<PartialUpdatingFailed> get copyWith =>
      _$PartialUpdatingFailedCopyWithImpl<PartialUpdatingFailed>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$PartialUpdatingFailedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PartialUpdatingFailed &&
            const DeepCollectionEquality().equals(other.set, _set) &&
            const DeepCollectionEquality().equals(other.unset, _unset) &&
            (identical(other.skipEnrichUrl, skipEnrichUrl) || other.skipEnrichUrl == skipEnrichUrl));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_set),
      const DeepCollectionEquality().hash(_unset),
      skipEnrichUrl,
    );
  }

  @override
  String toString() {
    return 'FailedState.partialUpdatingFailed(set: $set, unset: $unset, skipEnrichUrl: $skipEnrichUrl)';
  }
}

/// @nodoc
abstract mixin class $PartialUpdatingFailedCopyWith<$Res> implements $FailedStateCopyWith<$Res> {
  factory $PartialUpdatingFailedCopyWith(
    PartialUpdatingFailed value,
    $Res Function(PartialUpdatingFailed) _then,
  ) = _$PartialUpdatingFailedCopyWithImpl;
  @useResult
  $Res call({
    Map<String, Object?>? set,
    List<String>? unset,
    bool skipEnrichUrl,
  });
}

/// @nodoc
class _$PartialUpdatingFailedCopyWithImpl<$Res> implements $PartialUpdatingFailedCopyWith<$Res> {
  _$PartialUpdatingFailedCopyWithImpl(this._self, this._then);

  final PartialUpdatingFailed _self;
  final $Res Function(PartialUpdatingFailed) _then;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({
    Object? set = freezed,
    Object? unset = freezed,
    Object? skipEnrichUrl = null,
  }) {
    return _then(
      PartialUpdatingFailed(
        set: freezed == set
            ? _self._set
            : set // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
        unset: freezed == unset
            ? _self._unset
            : unset // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        skipEnrichUrl: null == skipEnrichUrl
            ? _self.skipEnrichUrl
            : skipEnrichUrl // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class DeletingFailed implements FailedState {
  const DeletingFailed({
    this.scope = MessageDeleteScope.softDeleteForAll,
    String? $type,
  }) : $type = $type ?? 'deletingFailed';
  factory DeletingFailed.fromJson(Map<String, dynamic> json) => _$DeletingFailedFromJson(json);

  @JsonKey()
  final MessageDeleteScope scope;

  @JsonKey(name: 'runtimeType')
  final String $type;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $DeletingFailedCopyWith<DeletingFailed> get copyWith =>
      _$DeletingFailedCopyWithImpl<DeletingFailed>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$DeletingFailedToJson(this);
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeletingFailed &&
            (identical(other.scope, scope) || other.scope == scope));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode {
    return Object.hash(runtimeType, scope);
  }

  @override
  String toString() {
    return 'FailedState.deletingFailed(scope: $scope)';
  }
}

/// @nodoc
abstract mixin class $DeletingFailedCopyWith<$Res> implements $FailedStateCopyWith<$Res> {
  factory $DeletingFailedCopyWith(
    DeletingFailed value,
    $Res Function(DeletingFailed) _then,
  ) = _$DeletingFailedCopyWithImpl;
  @useResult
  $Res call({MessageDeleteScope scope});

  $MessageDeleteScopeCopyWith<$Res> get scope;
}

/// @nodoc
class _$DeletingFailedCopyWithImpl<$Res> implements $DeletingFailedCopyWith<$Res> {
  _$DeletingFailedCopyWithImpl(this._self, this._then);

  final DeletingFailed _self;
  final $Res Function(DeletingFailed) _then;

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  $Res call({Object? scope = null}) {
    return _then(
      DeletingFailed(
        scope: null == scope
            ? _self.scope
            : scope // ignore: cast_nullable_to_non_nullable
                  as MessageDeleteScope,
      ),
    );
  }

  /// Create a copy of FailedState
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageDeleteScopeCopyWith<$Res> get scope {
    return $MessageDeleteScopeCopyWith<$Res>(_self.scope, (value) {
      return _then(_self.copyWith(scope: value));
    });
  }
}
