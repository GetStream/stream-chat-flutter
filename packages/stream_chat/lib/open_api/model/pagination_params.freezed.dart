// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pagination_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PaginationParams {
  int? get idGt;
  int? get idGte;
  int? get idLt;
  int? get idLte;
  int? get limit;
  int? get offset;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PaginationParams &&
            (identical(other.idGt, idGt) || other.idGt == idGt) &&
            (identical(other.idGte, idGte) || other.idGte == idGte) &&
            (identical(other.idLt, idLt) || other.idLt == idLt) &&
            (identical(other.idLte, idLte) || other.idLte == idLte) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset));
  }

  @override
  int get hashCode => Object.hash(runtimeType, idGt, idGte, idLt, idLte, limit, offset);

  @override
  String toString() {
    return 'PaginationParams(idGt: $idGt, idGte: $idGte, idLt: $idLt, idLte: $idLte, limit: $limit, offset: $offset)';
  }
}
