/// @docImport '../../client/client.dart';
/// @docImport '../api/responses.dart';
/// @docImport 'search_all_query.dart';
library;

import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';

import '../error/stream_chat_error.dart';

part 'search_all.g.dart';

/// A kind of result that [StreamChatClient.searchAll] can search for.
///
/// See also:
///
///  * [SearchAllResponse], which holds one [SearchAllSection] per kind.
extension type const SearchAllEntity(String _) implements String {
  /// Messages whose text contains the search's words.
  static const messages = SearchAllEntity('messages');

  /// Users whose name contains the search's words.
  static const users = SearchAllEntity('users');

  /// Joined channels whose name contains the search's words.
  static const channels = SearchAllEntity('channels');
}

/// The results of one [SearchAllEntity] in a [SearchAllResponse].
///
/// A section either holds [items] or, when that part of the search failed,
/// an [error]. The other sections of the same response are unaffected.
///
/// See also:
///
///  * [StreamChatClient.searchAll], which returns a section per entity.
///  * [SearchAllSectionError], which says why a section failed.
///  * [SearchWarning], which says why a section may be incomplete.
@JsonSerializable(genericArgumentFactories: true, createToJson: false)
final class SearchAllSection<T> extends Equatable {
  /// Creates a new search section.
  const SearchAllSection({
    this.items = const [],
    this.next,
    this.error,
    this.isCursorRejected = false,
    this.resultsWarning,
  });

  /// Creates a new instance from [json], reading each result with [fromJsonT].
  factory SearchAllSection.fromJson(
    Map<String, dynamic> json,
    T Function(Object? json) fromJsonT,
  ) => _$SearchAllSectionFromJson(json, fromJsonT);

  // Each kind of result keeps its list under its own key.
  static Object? _readItems(Map<dynamic, dynamic> json, String _) {
    return json['results'] ?? json['users'] ?? json['channels'];
  }

  static Object? _readIsCursorRejected(Map<dynamic, dynamic> json, String _) {
    final warning = json['warning'] as Map<String, dynamic>?;
    return warning?['code'] == 'cursor_rejected';
  }

  /// The results, in the order the search returned them.
  ///
  /// Empty when nothing matched or when [error] is set.
  @JsonKey(readValue: _readItems)
  final List<T> items;

  /// The cursor for the next page, or null when there are no more results.
  ///
  /// Also null when [error] is set.
  ///
  /// The next page comes from passing it in [SearchAllQuery.next] under this
  /// section's [SearchAllEntity]. The query must keep its
  /// [SearchAllQuery.text] and [SearchAllQuery.channelsMatchMemberNames].
  final String? next;

  /// Why this part of the search failed, or null when it succeeded.
  final SearchAllSectionError? error;

  /// Whether the cursor passed for this section was rejected.
  ///
  /// When true, [items] start again from the first page. If every cursor
  /// passed was rejected, the whole search fails instead.
  @JsonKey(readValue: _readIsCursorRejected)
  final bool isCursorRejected;

  /// Why [items] may be incomplete, or null when there is no warning.
  ///
  /// Only set for [SearchAllEntity.messages], when the current user is in more
  /// channels than one search covers. Also null when [error] is set.
  final SearchWarning? resultsWarning;

  @override
  List<Object?> get props => [items, next, error, isCursorRejected, resultsWarning];
}

/// A warning that a message search covered only some of the user's channels.
///
/// See also:
///
///  * [SearchAllSection.resultsWarning], which holds this warning.
@JsonSerializable(createToJson: false)
final class SearchWarning extends Equatable {
  /// Creates a new search warning.
  const SearchWarning({
    required this.warningCode,
    required this.warningDescription,
    this.channelSearchCount,
    this.channelSearchCids,
  });

  /// Creates a new instance from [json].
  factory SearchWarning.fromJson(Map<String, dynamic> json) => _$SearchWarningFromJson(json);

  /// The number that identifies the reason for this warning.
  ///
  /// It is 1 when the current user is in more channels than one search covers.
  final int warningCode;

  /// A readable explanation of this warning, in English.
  final String warningDescription;

  /// The number of channels searched, or null when not reported.
  final int? channelSearchCount;

  /// The cids of the channels searched, or null when not reported.
  final List<String>? channelSearchCids;

  @override
  List<Object?> get props => [
    warningCode,
    warningDescription,
    channelSearchCount,
    channelSearchCids,
  ];
}

/// The failure of one section in a [SearchAllResponse].
@JsonSerializable(createToJson: false)
final class SearchAllSectionError extends StreamChatError {
  /// Creates a new search section error.
  const SearchAllSectionError({
    this.code = SearchAllErrorCode.internalError,
    String message = '',
  }) : super(message);

  /// Creates a new instance from [json].
  factory SearchAllSectionError.fromJson(Map<String, dynamic> json) => _$SearchAllSectionErrorFromJson(json);

  /// What went wrong.
  ///
  /// Defaults to [SearchAllErrorCode.internalError].
  final SearchAllErrorCode code;

  /// Whether running the same search again can succeed.
  ///
  /// True for [SearchAllErrorCode.backendTimeout] and
  /// [SearchAllErrorCode.backendUnavailable].
  bool get isRetriable {
    return switch (code) {
      SearchAllErrorCode.backendTimeout || SearchAllErrorCode.backendUnavailable => true,
      _ => false,
    };
  }

  @override
  List<Object?> get props => [...super.props, code];

  @override
  String toString() => 'SearchAllSectionError(code: $code, message: $message)';
}

/// The reason one section of a [SearchAllResponse] failed.
///
/// See also:
///
///  * [SearchAllSectionError.code], which holds the reason.
extension type const SearchAllErrorCode(String _) implements String {
  /// The search took too long.
  ///
  /// Retrying can succeed.
  static const backendTimeout = SearchAllErrorCode('backend_timeout');

  /// The search was turned away because of load.
  ///
  /// Retrying can succeed.
  static const backendUnavailable = SearchAllErrorCode('backend_unavailable');

  /// This kind of result can't be searched in this app.
  ///
  /// For example, message search is turned off. Retrying won't help.
  static const unsupported = SearchAllErrorCode('unsupported');

  /// The search failed for any other reason.
  ///
  /// Retrying won't help.
  static const internalError = SearchAllErrorCode('internal_error');
}
