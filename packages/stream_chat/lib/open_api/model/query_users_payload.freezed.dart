// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_users_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryUsersPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryUsersPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryUsersPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            (identical(other.idGt, _this.idGt) || other.idGt == _this.idGt) &&
            (identical(other.idGte, _this.idGte) || other.idGte == _this.idGte) &&
            (identical(other.idLt, _this.idLt) || other.idLt == _this.idLt) &&
            (identical(other.idLte, _this.idLte) || other.idLte == _this.idLte) &&
            (identical(
                  other.includeDeactivatedUsers,
                  _this.includeDeactivatedUsers,
                ) ||
                other.includeDeactivatedUsers == _this.includeDeactivatedUsers) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            (identical(other.presence, _this.presence) || other.presence == _this.presence) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as QueryUsersPayload;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.filterConditions),
      _this.idGt,
      _this.idGte,
      _this.idLt,
      _this.idLte,
      _this.includeDeactivatedUsers,
      _this.limit,
      _this.offset,
      _this.presence,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as QueryUsersPayload;
    return 'QueryUsersPayload(filterConditions: ${_this.filterConditions}, idGt: ${_this.idGt}, idGte: ${_this.idGte}, idLt: ${_this.idLt}, idLte: ${_this.idLte}, includeDeactivatedUsers: ${_this.includeDeactivatedUsers}, limit: ${_this.limit}, offset: ${_this.offset}, presence: ${_this.presence}, sort: ${_this.sort})';
  }
}
