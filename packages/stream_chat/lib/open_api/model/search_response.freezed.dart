// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchResponse {
  String get duration;
  String? get next;
  String? get previous;
  List<SearchResult> get results;
  SearchWarning? get resultsWarning;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) || other.previous == previous) &&
            const DeepCollectionEquality().equals(other.results, results) &&
            (identical(other.resultsWarning, resultsWarning) || other.resultsWarning == resultsWarning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    next,
    previous,
    const DeepCollectionEquality().hash(results),
    resultsWarning,
  );

  @override
  String toString() {
    return 'SearchResponse(duration: $duration, next: $next, previous: $previous, results: $results, resultsWarning: $resultsWarning)';
  }
}
