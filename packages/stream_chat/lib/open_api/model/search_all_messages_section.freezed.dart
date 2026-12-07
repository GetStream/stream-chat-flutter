// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_messages_section.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllMessagesSection {
  SearchAllSectionError? get error;
  String? get next;
  List<SearchResult>? get results;
  SearchWarning? get resultsWarning;
  SearchAllWarning? get warning;

  /// Create a copy of SearchAllMessagesSection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllMessagesSectionCopyWith<SearchAllMessagesSection> get copyWith =>
      _$SearchAllMessagesSectionCopyWithImpl<SearchAllMessagesSection>(
        this as SearchAllMessagesSection,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllMessagesSection &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.next, next) || other.next == next) &&
            const DeepCollectionEquality().equals(other.results, results) &&
            (identical(other.resultsWarning, resultsWarning) || other.resultsWarning == resultsWarning) &&
            (identical(other.warning, warning) || other.warning == warning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    error,
    next,
    const DeepCollectionEquality().hash(results),
    resultsWarning,
    warning,
  );

  @override
  String toString() {
    return 'SearchAllMessagesSection(error: $error, next: $next, results: $results, resultsWarning: $resultsWarning, warning: $warning)';
  }
}

/// @nodoc
abstract mixin class $SearchAllMessagesSectionCopyWith<$Res> {
  factory $SearchAllMessagesSectionCopyWith(
    SearchAllMessagesSection value,
    $Res Function(SearchAllMessagesSection) _then,
  ) = _$SearchAllMessagesSectionCopyWithImpl;
  @useResult
  $Res call({
    SearchAllSectionError? error,
    String? next,
    List<SearchResult>? results,
    SearchWarning? resultsWarning,
    SearchAllWarning? warning,
  });
}

/// @nodoc
class _$SearchAllMessagesSectionCopyWithImpl<$Res> implements $SearchAllMessagesSectionCopyWith<$Res> {
  _$SearchAllMessagesSectionCopyWithImpl(this._self, this._then);

  final SearchAllMessagesSection _self;
  final $Res Function(SearchAllMessagesSection) _then;

  /// Create a copy of SearchAllMessagesSection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = freezed,
    Object? next = freezed,
    Object? results = freezed,
    Object? resultsWarning = freezed,
    Object? warning = freezed,
  }) {
    return _then(
      SearchAllMessagesSection(
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as SearchAllSectionError?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        results: freezed == results
            ? _self.results
            : results // ignore: cast_nullable_to_non_nullable
                  as List<SearchResult>?,
        resultsWarning: freezed == resultsWarning
            ? _self.resultsWarning
            : resultsWarning // ignore: cast_nullable_to_non_nullable
                  as SearchWarning?,
        warning: freezed == warning
            ? _self.warning
            : warning // ignore: cast_nullable_to_non_nullable
                  as SearchAllWarning?,
      ),
    );
  }
}
