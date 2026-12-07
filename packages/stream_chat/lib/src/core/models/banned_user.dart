import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:stream_core/stream_core.dart' show Filter, FilterField, Sort, SortField;

import 'channel_model.dart';
import 'user.dart';

part 'banned_user.freezed.dart';

/// A ban on a [User], from one channel or from the whole app.
@freezed
class BannedUser with _$BannedUser {
  /// Creates a new [BannedUser].
  const BannedUser({
    required this.user,
    this.bannedBy,
    this.channel,
    required this.createdAt,
    this.expires,
    this.shadow = false,
    this.reason,
  });

  /// The user the ban applies to.
  @override
  final User user;

  /// The user who issued the ban.
  @override
  final User? bannedBy;

  /// The channel the [user] is banned from.
  ///
  /// If null, the ban applies to the whole app.
  @override
  final ChannelModel? channel;

  /// The time the ban was issued.
  @override
  final DateTime createdAt;

  /// The time the ban ends.
  ///
  /// If null, the ban lasts until it is lifted.
  @override
  final DateTime? expires;

  /// Whether this is a shadow ban, which the banned user is not told about.
  @override
  final bool shadow;

  /// The reason given for the ban.
  @override
  final String? reason;
}

/// A filter for a banned-user query.
///
/// See [BannedUserFilterField] for the fields that can be filtered on.
///
/// ```dart
/// final filter = BannedUserFilter.equal(
///   BannedUserFilterField.channelCid,
///   'messaging:general',
/// );
/// ```
typedef BannedUserFilter = Filter<BannedUser>;

/// Represents a field that banned-user queries can be filtered on.
class BannedUserFilterField extends FilterField<BannedUser> {
  /// Creates a banned-user filter field named [remote] in queries, reading
  /// its value off an instance with [value].
  BannedUserFilterField(super.remote, super.value);

  /// Filters banned users by their id.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final userId = BannedUserFilterField(
    'user_id',
    (it) => it.user.id,
  );

  /// Filters banned users by the id of the user who banned them.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final bannedById = BannedUserFilterField(
    'banned_by_id',
    (it) => it.bannedBy?.id,
  );

  /// Filters banned users by the full id of the channel they were banned in,
  /// in the form `type:id`.
  ///
  /// **Supported operators:** `$eq`, `$in`
  static final channelCid = BannedUserFilterField(
    'channel_cid',
    (it) => it.channel?.cid,
  );

  /// Filters banned users by the reason given for the ban.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`, `$autocomplete`
  static final reason = BannedUserFilterField(
    'reason',
    (it) => it.reason,
  );

  /// Filters banned users by the date the ban was created.
  ///
  /// **Supported operators:** `$eq`, `$in`, `$gt`, `$gte`, `$lt`, `$lte`,
  /// `$exists`
  static final createdAt = BannedUserFilterField(
    'created_at',
    (it) => it.createdAt,
  );
}

/// Represents a sorting operation for banned users.
///
/// See [BannedUserSortField] for the fields that can be sorted on.
///
/// ```dart
/// final sort = [BannedUserSort.desc(BannedUserSortField.createdAt)];
/// ```
class BannedUserSort extends Sort<BannedUser> {
  /// Sorts by [field], smallest first.
  const BannedUserSort.asc(
    BannedUserSortField super.field, {
    super.nullOrdering,
  }) : super.asc();

  /// Sorts by [field], largest first.
  const BannedUserSort.desc(
    BannedUserSortField super.field, {
    super.nullOrdering,
  }) : super.desc();
}

/// Represents a field that banned-user queries can be sorted on.
class BannedUserSortField extends SortField<BannedUser> {
  /// Creates a field named [remote] in queries, reading its value off an
  /// instance with `localValue`.
  ///
  /// For a name the SDK has not modelled; prefer the fields declared here.
  BannedUserSortField(super.remote, super.localValue);

  /// Sorts banned users by their creation date.
  ///
  /// This is the default sort field (in descending order).
  static final createdAt = BannedUserSortField(
    'created_at',
    (it) => it.createdAt,
  );
}
