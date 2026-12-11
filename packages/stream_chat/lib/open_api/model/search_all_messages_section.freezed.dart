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
