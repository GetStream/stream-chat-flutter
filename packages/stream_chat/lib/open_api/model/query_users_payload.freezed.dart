// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_users_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryUsersPayload {
  Map<String, Object?> get filterConditions;
  String? get idGt;
  String? get idGte;
  String? get idLt;
  String? get idLte;
  bool? get includeDeactivatedUsers;
  int? get limit;
  int? get offset;
  bool? get presence;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryUsersPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            (identical(other.idGt, idGt) || other.idGt == idGt) &&
            (identical(other.idGte, idGte) || other.idGte == idGte) &&
            (identical(other.idLt, idLt) || other.idLt == idLt) &&
            (identical(other.idLte, idLte) || other.idLte == idLte) &&
            (identical(
                  other.includeDeactivatedUsers,
                  includeDeactivatedUsers,
                ) ||
                other.includeDeactivatedUsers == includeDeactivatedUsers) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.presence, presence) || other.presence == presence) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filterConditions),
    idGt,
    idGte,
    idLt,
    idLte,
    includeDeactivatedUsers,
    limit,
    offset,
    presence,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'QueryUsersPayload(filterConditions: $filterConditions, idGt: $idGt, idGte: $idGte, idLt: $idLt, idLte: $idLte, includeDeactivatedUsers: $includeDeactivatedUsers, limit: $limit, offset: $offset, presence: $presence, sort: $sort)';
  }
}
