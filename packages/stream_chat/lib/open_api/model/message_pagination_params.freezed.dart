// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_pagination_params.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessagePaginationParams {
  @override
  bool operator ==(Object other) {
    final _this = this as MessagePaginationParams;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessagePaginationParams &&
            (identical(other.createdAtAfter, _this.createdAtAfter) || other.createdAtAfter == _this.createdAtAfter) &&
            (identical(
                  other.createdAtAfterOrEqual,
                  _this.createdAtAfterOrEqual,
                ) ||
                other.createdAtAfterOrEqual == _this.createdAtAfterOrEqual) &&
            (identical(other.createdAtAround, _this.createdAtAround) ||
                other.createdAtAround == _this.createdAtAround) &&
            (identical(other.createdAtBefore, _this.createdAtBefore) ||
                other.createdAtBefore == _this.createdAtBefore) &&
            (identical(
                  other.createdAtBeforeOrEqual,
                  _this.createdAtBeforeOrEqual,
                ) ||
                other.createdAtBeforeOrEqual == _this.createdAtBeforeOrEqual) &&
            (identical(other.idAround, _this.idAround) || other.idAround == _this.idAround) &&
            (identical(other.idGt, _this.idGt) || other.idGt == _this.idGt) &&
            (identical(other.idGte, _this.idGte) || other.idGte == _this.idGte) &&
            (identical(other.idLt, _this.idLt) || other.idLt == _this.idLt) &&
            (identical(other.idLte, _this.idLte) || other.idLte == _this.idLte) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit));
  }

  @override
  int get hashCode {
    final _this = this as MessagePaginationParams;
    return Object.hash(
      runtimeType,
      _this.createdAtAfter,
      _this.createdAtAfterOrEqual,
      _this.createdAtAround,
      _this.createdAtBefore,
      _this.createdAtBeforeOrEqual,
      _this.idAround,
      _this.idGt,
      _this.idGte,
      _this.idLt,
      _this.idLte,
      _this.limit,
    );
  }

  @override
  String toString() {
    final _this = this as MessagePaginationParams;
    return 'MessagePaginationParams(createdAtAfter: ${_this.createdAtAfter}, createdAtAfterOrEqual: ${_this.createdAtAfterOrEqual}, createdAtAround: ${_this.createdAtAround}, createdAtBefore: ${_this.createdAtBefore}, createdAtBeforeOrEqual: ${_this.createdAtBeforeOrEqual}, idAround: ${_this.idAround}, idGt: ${_this.idGt}, idGte: ${_this.idGte}, idLt: ${_this.idLt}, idLte: ${_this.idLte}, limit: ${_this.limit})';
  }
}
