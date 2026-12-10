// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ban_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BanRequest {
  bool? get banFromFutureChannels;
  String? get channelCid;
  String? get channelType;
  DeleteMessages? get deleteMessages;
  bool? get deleteReactions;
  String? get feedFid;
  bool? get ipBan;
  String? get reason;
  bool? get shadow;
  String get targetUserId;
  int? get timeout;

  /// Create a copy of BanRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $BanRequestCopyWith<BanRequest> get copyWith => _$BanRequestCopyWithImpl<BanRequest>(this as BanRequest, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BanRequest &&
            (identical(other.banFromFutureChannels, banFromFutureChannels) ||
                other.banFromFutureChannels == banFromFutureChannels) &&
            (identical(other.channelCid, channelCid) || other.channelCid == channelCid) &&
            (identical(other.channelType, channelType) || other.channelType == channelType) &&
            (identical(other.deleteMessages, deleteMessages) || other.deleteMessages == deleteMessages) &&
            (identical(other.deleteReactions, deleteReactions) || other.deleteReactions == deleteReactions) &&
            (identical(other.feedFid, feedFid) || other.feedFid == feedFid) &&
            (identical(other.ipBan, ipBan) || other.ipBan == ipBan) &&
            (identical(other.reason, reason) || other.reason == reason) &&
            (identical(other.shadow, shadow) || other.shadow == shadow) &&
            (identical(other.targetUserId, targetUserId) || other.targetUserId == targetUserId) &&
            (identical(other.timeout, timeout) || other.timeout == timeout));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    banFromFutureChannels,
    channelCid,
    channelType,
    deleteMessages,
    deleteReactions,
    feedFid,
    ipBan,
    reason,
    shadow,
    targetUserId,
    timeout,
  );

  @override
  String toString() {
    return 'BanRequest(banFromFutureChannels: $banFromFutureChannels, channelCid: $channelCid, channelType: $channelType, deleteMessages: $deleteMessages, deleteReactions: $deleteReactions, feedFid: $feedFid, ipBan: $ipBan, reason: $reason, shadow: $shadow, targetUserId: $targetUserId, timeout: $timeout)';
  }
}

/// @nodoc
abstract mixin class $BanRequestCopyWith<$Res> {
  factory $BanRequestCopyWith(
    BanRequest value,
    $Res Function(BanRequest) _then,
  ) = _$BanRequestCopyWithImpl;
  @useResult
  $Res call({
    bool? banFromFutureChannels,
    String? channelCid,
    String? channelType,
    DeleteMessages? deleteMessages,
    bool? deleteReactions,
    String? feedFid,
    bool? ipBan,
    String? reason,
    bool? shadow,
    String targetUserId,
    int? timeout,
  });
}

/// @nodoc
class _$BanRequestCopyWithImpl<$Res> implements $BanRequestCopyWith<$Res> {
  _$BanRequestCopyWithImpl(this._self, this._then);

  final BanRequest _self;
  final $Res Function(BanRequest) _then;

  /// Create a copy of BanRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? banFromFutureChannels = freezed,
    Object? channelCid = freezed,
    Object? channelType = freezed,
    Object? deleteMessages = freezed,
    Object? deleteReactions = freezed,
    Object? feedFid = freezed,
    Object? ipBan = freezed,
    Object? reason = freezed,
    Object? shadow = freezed,
    Object? targetUserId = null,
    Object? timeout = freezed,
  }) {
    return _then(
      BanRequest(
        banFromFutureChannels: freezed == banFromFutureChannels
            ? _self.banFromFutureChannels
            : banFromFutureChannels // ignore: cast_nullable_to_non_nullable
                  as bool?,
        channelCid: freezed == channelCid
            ? _self.channelCid
            : channelCid // ignore: cast_nullable_to_non_nullable
                  as String?,
        channelType: freezed == channelType
            ? _self.channelType
            : channelType // ignore: cast_nullable_to_non_nullable
                  as String?,
        deleteMessages: freezed == deleteMessages
            ? _self.deleteMessages
            : deleteMessages // ignore: cast_nullable_to_non_nullable
                  as DeleteMessages?,
        deleteReactions: freezed == deleteReactions
            ? _self.deleteReactions
            : deleteReactions // ignore: cast_nullable_to_non_nullable
                  as bool?,
        feedFid: freezed == feedFid
            ? _self.feedFid
            : feedFid // ignore: cast_nullable_to_non_nullable
                  as String?,
        ipBan: freezed == ipBan
            ? _self.ipBan
            : ipBan // ignore: cast_nullable_to_non_nullable
                  as bool?,
        reason: freezed == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as String?,
        shadow: freezed == shadow
            ? _self.shadow
            : shadow // ignore: cast_nullable_to_non_nullable
                  as bool?,
        targetUserId: null == targetUserId
            ? _self.targetUserId
            : targetUserId // ignore: cast_nullable_to_non_nullable
                  as String,
        timeout: freezed == timeout
            ? _self.timeout
            : timeout // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}
