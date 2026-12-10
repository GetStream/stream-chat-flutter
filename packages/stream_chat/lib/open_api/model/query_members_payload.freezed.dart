// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_members_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMembersPayload {
  DateTime? get createdAtAfter;
  DateTime? get createdAtAfterOrEqual;
  DateTime? get createdAtBefore;
  DateTime? get createdAtBeforeOrEqual;
  Map<String, Object?>? get filterConditions;
  String? get id;
  int? get limit;
  List<ChannelMemberRequest>? get members;
  int? get offset;
  List<SortParamRequest>? get sort;
  String get type;
  String? get userIdGt;
  String? get userIdGte;
  String? get userIdLt;
  String? get userIdLte;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMembersPayload &&
            (identical(other.createdAtAfter, createdAtAfter) || other.createdAtAfter == createdAtAfter) &&
            (identical(other.createdAtAfterOrEqual, createdAtAfterOrEqual) ||
                other.createdAtAfterOrEqual == createdAtAfterOrEqual) &&
            (identical(other.createdAtBefore, createdAtBefore) || other.createdAtBefore == createdAtBefore) &&
            (identical(other.createdAtBeforeOrEqual, createdAtBeforeOrEqual) ||
                other.createdAtBeforeOrEqual == createdAtBeforeOrEqual) &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            const DeepCollectionEquality().equals(other.members, members) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            const DeepCollectionEquality().equals(other.sort, sort) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.userIdGt, userIdGt) || other.userIdGt == userIdGt) &&
            (identical(other.userIdGte, userIdGte) || other.userIdGte == userIdGte) &&
            (identical(other.userIdLt, userIdLt) || other.userIdLt == userIdLt) &&
            (identical(other.userIdLte, userIdLte) || other.userIdLte == userIdLte));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAtAfter,
    createdAtAfterOrEqual,
    createdAtBefore,
    createdAtBeforeOrEqual,
    const DeepCollectionEquality().hash(filterConditions),
    id,
    limit,
    const DeepCollectionEquality().hash(members),
    offset,
    const DeepCollectionEquality().hash(sort),
    type,
    userIdGt,
    userIdGte,
    userIdLt,
    userIdLte,
  );

  @override
  String toString() {
    return 'QueryMembersPayload(createdAtAfter: $createdAtAfter, createdAtAfterOrEqual: $createdAtAfterOrEqual, createdAtBefore: $createdAtBefore, createdAtBeforeOrEqual: $createdAtBeforeOrEqual, filterConditions: $filterConditions, id: $id, limit: $limit, members: $members, offset: $offset, sort: $sort, type: $type, userIdGt: $userIdGt, userIdGte: $userIdGte, userIdLt: $userIdLt, userIdLte: $userIdLte)';
  }
}
