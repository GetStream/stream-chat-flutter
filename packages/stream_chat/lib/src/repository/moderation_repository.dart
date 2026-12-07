import 'dart:math' as math;

import 'package:stream_core/stream_core.dart' show PatternMatching, Result;

import '../../open_api/api.dart' as api;
import '../core/api/requests.dart';
import '../core/models/banned_user.dart';
import '../core/models/delete_type.dart';
import '../core/models/response/flag_response.dart';
import '../core/models/response/mute_users_response.dart';
import '../core/models/response/query_banned_users_response.dart';
import '../core/models/response/unmute_users_response.dart';
import 'mapper/filter_mapper.dart';
import 'mapper/moderation_mapper.dart';
import 'mapper/result_mapper.dart';
import 'mapper/sort_mapper.dart';

int? _inMinutesAtLeastOne(
  Duration? timeout,
) => timeout == null ? null : math.max(timeout.inMinutes, 1);

/// Repository dedicated to moderation operations.
class ModerationRepository {
  /// Creates a new moderation repository.
  const ModerationRepository(this._api);

  final api.DefaultApi _api;

  /// Mutes every id in [userIds] for the current user.
  ///
  /// The mute lasts until it is removed. A [timeout] expires it after that
  /// long, applied in whole minutes and never less than one.
  ///
  /// At least one id is required.
  ///
  /// Returns the ids among [userIds] that matched no user.
  Future<Result<MuteUsersResponse>> muteUsers(
    List<String> userIds, {
    Duration? timeout,
  }) async {
    final result = await _api.mute(
      muteRequest: api.MuteRequest(
        targetIds: userIds,
        timeout: _inMinutesAtLeastOne(timeout),
      ),
    );

    return result.map((response) => response.toModel());
  }

  /// Removes the current user's mute on every id in [userIds].
  ///
  /// At least one id is required.
  ///
  /// Returns the ids among [userIds] that matched no user.
  Future<Result<UnmuteUsersResponse>> unmuteUsers(
    List<String> userIds,
  ) async {
    final result = await _api.unmute(
      unmuteRequest: api.UnmuteRequest(
        targetIds: userIds,
      ),
    );

    return result.map((response) => response.toModel());
  }

  /// Mutes the channel [channelCid] for the current user.
  ///
  /// The mute lasts until it is removed. An [expiration] expires it after
  /// that long, and a zero one removes it straight away.
  Future<Result<void>> muteChannel(
    String channelCid, {
    Duration? expiration,
  }) async {
    final result = await _api.muteChannel(
      muteChannelRequest: api.MuteChannelRequest(
        channelCids: [channelCid],
        expiration: expiration?.inMilliseconds,
      ),
    );

    return result.ignoreValue();
  }

  /// Removes the current user's mute on the channel [channelCid].
  Future<Result<void>> unmuteChannel(
    String channelCid,
  ) async {
    final result = await _api.unmuteChannel(
      unmuteChannelRequest: api.UnmuteChannelRequest(
        channelCids: [channelCid],
      ),
    );

    return result.ignoreValue();
  }

  /// Bans [targetUserId].
  ///
  /// The ban covers the whole app, or only [channelCid] if one is given.
  ///
  /// It lasts until it is removed. A [timeout] expires it after that long,
  /// applied in whole minutes and never less than one.
  ///
  /// If [shadow] is true, their messages stop reaching anyone else and they
  /// are not told.
  ///
  /// If [ipBan] is true, the address they connected from is banned as well.
  ///
  /// [deleteMessages] decides what happens to the messages they already
  /// sent, which are left alone when it is omitted. [reason] is recorded
  /// with the ban.
  Future<Result<void>> banUser(
    String targetUserId, {
    String? channelCid,
    Duration? timeout,
    String? reason,
    bool? shadow,
    bool? ipBan,
    DeleteType? deleteMessages,
  }) async {
    final result = await _api.ban(
      banRequest: api.BanRequest(
        targetUserId: targetUserId,
        channelCid: channelCid,
        timeout: _inMinutesAtLeastOne(timeout),
        reason: reason,
        shadow: shadow,
        ipBan: ipBan,
        deleteMessages: deleteMessages?.toRequest(),
      ),
    );

    return result.ignoreValue();
  }

  /// Removes the ban on [targetUserId].
  ///
  /// Lifts the app-wide ban, or the ban on [channelCid] if one is given.
  ///
  /// A shadow ban lifts the same way as any other.
  Future<Result<void>> unbanUser(
    String targetUserId, {
    String? channelCid,
  }) async {
    final result = await _api.unban(
      targetUserId: targetUserId,
      channelCid: channelCid,
    );

    return result.ignoreValue();
  }

  /// Flags [messageId] for moderator review.
  ///
  /// [reason] and [custom] are recorded with the flag.
  ///
  /// Returns the id of the flagged item in the review queue.
  Future<Result<FlagResponse>> flagMessage(
    String messageId, {
    String? reason,
    Map<String, Object?>? custom,
  }) async {
    final result = await _api.flag(
      flagRequest: api.FlagRequest(
        entityType: 'stream:chat:v1:message',
        entityId: messageId,
        reason: reason,
        custom: custom,
      ),
    );

    return result.map((response) => response.toModel());
  }

  /// Flags [userId] for moderator review.
  ///
  /// [reason] and [custom] are recorded with the flag.
  ///
  /// Returns the id of the flagged item in the review queue.
  Future<Result<FlagResponse>> flagUser(
    String userId, {
    String? reason,
    Map<String, Object?>? custom,
  }) async {
    final result = await _api.flag(
      flagRequest: api.FlagRequest(
        entityType: 'stream:user',
        entityId: userId,
        reason: reason,
        custom: custom,
      ),
    );

    return result.map((response) => response.toModel());
  }

  /// Fetches the bans that match [filter].
  ///
  /// The bans are ordered by [sort] and paged by [pagination]. If
  /// [excludeExpiredBans] is true, bans whose expiry has passed are left out.
  Future<Result<QueryBannedUsersResponse>> queryBannedUsers({
    BannedUserFilter? filter,
    List<BannedUserSort>? sort,
    PaginationParams? pagination,
    bool excludeExpiredBans = false,
  }) async {
    final result = await _api.queryBannedUsers(
      payload: api.QueryBannedUsersPayload(
        filterConditions: filter?.toRequest() ?? const {},
        sort: sort?.map((sort) => sort.toRequest()).toList(),
        limit: pagination?.limit,
        offset: pagination?.offset,
        createdAtAfter: pagination?.createdAtAfter,
        createdAtAfterOrEqual: pagination?.createdAtAfterOrEqual,
        createdAtBefore: pagination?.createdAtBefore,
        createdAtBeforeOrEqual: pagination?.createdAtBeforeOrEqual,
        excludeExpiredBans: excludeExpiredBans,
      ),
    );

    return result.map((response) => response.toModel());
  }
}
