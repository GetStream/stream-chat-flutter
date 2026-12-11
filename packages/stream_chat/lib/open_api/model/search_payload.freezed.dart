// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchPayload {
  Map<String, Object?> get filterConditions;
  bool? get forceDefaultSearch;
  bool? get forceSqlV2Backend;
  int? get limit;
  Map<String, Object?>? get messageFilterConditions;
  MessageOptions? get messageOptions;
  String? get next;
  int? get offset;
  String? get query;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            (identical(other.forceDefaultSearch, forceDefaultSearch) ||
                other.forceDefaultSearch == forceDefaultSearch) &&
            (identical(other.forceSqlV2Backend, forceSqlV2Backend) || other.forceSqlV2Backend == forceSqlV2Backend) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            const DeepCollectionEquality().equals(
              other.messageFilterConditions,
              messageFilterConditions,
            ) &&
            (identical(other.messageOptions, messageOptions) || other.messageOptions == messageOptions) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.query, query) || other.query == query) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filterConditions),
    forceDefaultSearch,
    forceSqlV2Backend,
    limit,
    const DeepCollectionEquality().hash(messageFilterConditions),
    messageOptions,
    next,
    offset,
    query,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'SearchPayload(filterConditions: $filterConditions, forceDefaultSearch: $forceDefaultSearch, forceSqlV2Backend: $forceSqlV2Backend, limit: $limit, messageFilterConditions: $messageFilterConditions, messageOptions: $messageOptions, next: $next, offset: $offset, query: $query, sort: $sort)';
  }
}
