// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.previous, _this.previous) || other.previous == _this.previous) &&
            const DeepCollectionEquality().equals(
              other.results,
              _this.results,
            ) &&
            (identical(other.resultsWarning, _this.resultsWarning) || other.resultsWarning == _this.resultsWarning));
  }

  @override
  int get hashCode {
    final _this = this as SearchResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      _this.next,
      _this.previous,
      const DeepCollectionEquality().hash(_this.results),
      _this.resultsWarning,
    );
  }

  @override
  String toString() {
    final _this = this as SearchResponse;
    return 'SearchResponse(duration: ${_this.duration}, next: ${_this.next}, previous: ${_this.previous}, results: ${_this.results}, resultsWarning: ${_this.resultsWarning})';
  }
}
