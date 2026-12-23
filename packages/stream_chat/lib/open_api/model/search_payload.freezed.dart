// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            (identical(other.forceDefaultSearch, _this.forceDefaultSearch) ||
                other.forceDefaultSearch == _this.forceDefaultSearch) &&
            (identical(other.forceSqlV2Backend, _this.forceSqlV2Backend) ||
                other.forceSqlV2Backend == _this.forceSqlV2Backend) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            const DeepCollectionEquality().equals(
              other.messageFilterConditions,
              _this.messageFilterConditions,
            ) &&
            (identical(other.messageOptions, _this.messageOptions) || other.messageOptions == _this.messageOptions) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            (identical(other.query, _this.query) || other.query == _this.query) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as SearchPayload;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filterConditions),
      _this.forceDefaultSearch,
      _this.forceSqlV2Backend,
      _this.limit,
      const DeepCollectionEquality().hash(_this.messageFilterConditions),
      _this.messageOptions,
      _this.next,
      _this.offset,
      _this.query,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as SearchPayload;
    return 'SearchPayload(filterConditions: ${_this.filterConditions}, forceDefaultSearch: ${_this.forceDefaultSearch}, forceSqlV2Backend: ${_this.forceSqlV2Backend}, limit: ${_this.limit}, messageFilterConditions: ${_this.messageFilterConditions}, messageOptions: ${_this.messageOptions}, next: ${_this.next}, offset: ${_this.offset}, query: ${_this.query}, sort: ${_this.sort})';
  }
}
