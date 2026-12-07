import 'package:freezed_annotation/freezed_annotation.dart';

import '../banned_user.dart';

part 'query_banned_users_response.freezed.dart';

/// A page of the bans that match a banned-user query.
@freezed
class QueryBannedUsersResponse with _$QueryBannedUsersResponse {
  /// Creates a new [QueryBannedUsersResponse].
  const QueryBannedUsersResponse({
    required this.duration,
    this.bans = const [],
  });

  /// How long the request took to handle, such as `4.21ms`.
  @override
  final String duration;

  /// The bans on this page, in the order the query sorted them.
  @override
  final List<BannedUser> bans;
}
