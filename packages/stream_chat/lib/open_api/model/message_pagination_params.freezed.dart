// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_pagination_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessagePaginationParams {
  DateTime? get createdAtAfter;
  DateTime? get createdAtAfterOrEqual;
  DateTime? get createdAtAround;
  DateTime? get createdAtBefore;
  DateTime? get createdAtBeforeOrEqual;
  String? get idAround;
  String? get idGt;
  String? get idGte;
  String? get idLt;
  String? get idLte;
  int? get limit;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessagePaginationParams &&
            (identical(other.createdAtAfter, createdAtAfter) || other.createdAtAfter == createdAtAfter) &&
            (identical(other.createdAtAfterOrEqual, createdAtAfterOrEqual) ||
                other.createdAtAfterOrEqual == createdAtAfterOrEqual) &&
            (identical(other.createdAtAround, createdAtAround) || other.createdAtAround == createdAtAround) &&
            (identical(other.createdAtBefore, createdAtBefore) || other.createdAtBefore == createdAtBefore) &&
            (identical(other.createdAtBeforeOrEqual, createdAtBeforeOrEqual) ||
                other.createdAtBeforeOrEqual == createdAtBeforeOrEqual) &&
            (identical(other.idAround, idAround) || other.idAround == idAround) &&
            (identical(other.idGt, idGt) || other.idGt == idGt) &&
            (identical(other.idGte, idGte) || other.idGte == idGte) &&
            (identical(other.idLt, idLt) || other.idLt == idLt) &&
            (identical(other.idLte, idLte) || other.idLte == idLte) &&
            (identical(other.limit, limit) || other.limit == limit));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    createdAtAfter,
    createdAtAfterOrEqual,
    createdAtAround,
    createdAtBefore,
    createdAtBeforeOrEqual,
    idAround,
    idGt,
    idGte,
    idLt,
    idLte,
    limit,
  );

  @override
  String toString() {
    return 'MessagePaginationParams(createdAtAfter: $createdAtAfter, createdAtAfterOrEqual: $createdAtAfterOrEqual, createdAtAround: $createdAtAround, createdAtBefore: $createdAtBefore, createdAtBeforeOrEqual: $createdAtBeforeOrEqual, idAround: $idAround, idGt: $idGt, idGte: $idGte, idLt: $idLt, idLte: $idLte, limit: $limit)';
  }
}
