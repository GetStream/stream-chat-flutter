// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'parsed_predefined_filter_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ParsedPredefinedFilterResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as ParsedPredefinedFilterResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ParsedPredefinedFilterResponse &&
            const DeepCollectionEquality().equals(other.filter, _this.filter) &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as ParsedPredefinedFilterResponse;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filter),
      _this.name,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as ParsedPredefinedFilterResponse;
    return 'ParsedPredefinedFilterResponse(filter: ${_this.filter}, name: ${_this.name}, sort: ${_this.sort})';
  }
}
