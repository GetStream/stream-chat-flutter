import '../../../open_api/api.dart' as api;
import '../../core/models/banned_user.dart';
import '../../core/models/delete_type.dart';
import '../../core/models/response/flag_response.dart';
import '../../core/models/response/mute_users_response.dart';
import '../../core/models/response/query_banned_users_response.dart';
import '../../core/models/response/unmute_users_response.dart';
import 'channels_mapper.dart';
import 'users_mapper.dart';

/// Maps a generated [api.MuteResponse] to a [MuteUsersResponse].
extension MuteResponseMapper on api.MuteResponse {
  /// Converts this response into a [MuteUsersResponse].
  MuteUsersResponse toModel() => MuteUsersResponse(
    duration: duration,
    nonExistingUsers: nonExistingUsers ?? const [],
  );
}

/// Maps a generated [api.UnmuteResponse] to an [UnmuteUsersResponse].
extension UnmuteResponseMapper on api.UnmuteResponse {
  /// Converts this response into an [UnmuteUsersResponse].
  UnmuteUsersResponse toModel() => UnmuteUsersResponse(
    duration: duration,
    nonExistingUsers: nonExistingUsers ?? const [],
  );
}

/// Maps a generated [api.FlagItemResponse] to a [FlagResponse].
extension FlagItemResponseMapper on api.FlagItemResponse {
  /// Converts this response into a [FlagResponse].
  FlagResponse toModel() => FlagResponse(
    duration: duration,
    itemId: itemId,
  );
}

/// Maps a [DeleteType] to the generated [api.DeleteMessages].
extension DeleteTypeRequestMapper on DeleteType {
  /// Converts this delete type into an [api.DeleteMessages].
  api.DeleteMessages toRequest() => api.DeleteMessages(this);
}

/// Maps a generated [api.QueryBannedUsersResponse] to a
/// [QueryBannedUsersResponse].
extension QueryBannedUsersResponseMapper on api.QueryBannedUsersResponse {
  /// Converts this response into a [QueryBannedUsersResponse].
  QueryBannedUsersResponse toModel() => QueryBannedUsersResponse(
    duration: duration,
    bans: [
      for (final ban in bans)
        if (ban.toModel() case final banned?) banned,
    ],
  );
}

/// Maps a generated [api.BanResponse] to a [BannedUser].
extension BanResponseMapper on api.BanResponse {
  /// Converts this response into a [BannedUser], or null if it carries no
  /// user, since a [BannedUser] always has one.
  BannedUser? toModel() {
    final user = this.user;
    if (user == null) return null;
    return BannedUser(
      user: user.toModel(),
      bannedBy: bannedBy?.toModel(),
      channel: channel?.toModel(),
      createdAt: createdAt,
      expires: expires,
      shadow: shadow ?? false,
      reason: reason,
    );
  }
}
