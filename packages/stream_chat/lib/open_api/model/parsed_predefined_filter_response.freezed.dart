// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parsed_predefined_filter_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParsedPredefinedFilterResponse {
  Map<String, Object?> get filter;
  String get name;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ParsedPredefinedFilterResponse &&
            const DeepCollectionEquality().equals(other.filter, filter) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filter),
    name,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'ParsedPredefinedFilterResponse(filter: $filter, name: $name, sort: $sort)';
  }
}
