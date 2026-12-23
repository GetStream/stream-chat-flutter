// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_members_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMembersPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as QueryMembersPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMembersPayload &&
            (identical(other.createdAtAfter, _this.createdAtAfter) || other.createdAtAfter == _this.createdAtAfter) &&
            (identical(
                  other.createdAtAfterOrEqual,
                  _this.createdAtAfterOrEqual,
                ) ||
                other.createdAtAfterOrEqual == _this.createdAtAfterOrEqual) &&
            (identical(other.createdAtBefore, _this.createdAtBefore) ||
                other.createdAtBefore == _this.createdAtBefore) &&
            (identical(
                  other.createdAtBeforeOrEqual,
                  _this.createdAtBeforeOrEqual,
                ) ||
                other.createdAtBeforeOrEqual == _this.createdAtBeforeOrEqual) &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              _this.filterConditions,
            ) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.limit, _this.limit) || other.limit == _this.limit) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.offset, _this.offset) || other.offset == _this.offset) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.userIdGt, _this.userIdGt) || other.userIdGt == _this.userIdGt) &&
            (identical(other.userIdGte, _this.userIdGte) || other.userIdGte == _this.userIdGte) &&
            (identical(other.userIdLt, _this.userIdLt) || other.userIdLt == _this.userIdLt) &&
            (identical(other.userIdLte, _this.userIdLte) || other.userIdLte == _this.userIdLte));
  }

  @override
  int get hashCode {
    final _this = this as QueryMembersPayload;
    return Object.hash(
      runtimeType,
      _this.createdAtAfter,
      _this.createdAtAfterOrEqual,
      _this.createdAtBefore,
      _this.createdAtBeforeOrEqual,
      const DeepCollectionEquality().hash(_this.filterConditions),
      _this.id,
      _this.limit,
      const DeepCollectionEquality().hash(_this.members),
      _this.offset,
      const DeepCollectionEquality().hash(_this.sort),
      _this.type,
      _this.userIdGt,
      _this.userIdGte,
      _this.userIdLt,
      _this.userIdLte,
    );
  }

  @override
  String toString() {
    final _this = this as QueryMembersPayload;
    return 'QueryMembersPayload(createdAtAfter: ${_this.createdAtAfter}, createdAtAfterOrEqual: ${_this.createdAtAfterOrEqual}, createdAtBefore: ${_this.createdAtBefore}, createdAtBeforeOrEqual: ${_this.createdAtBeforeOrEqual}, filterConditions: ${_this.filterConditions}, id: ${_this.id}, limit: ${_this.limit}, members: ${_this.members}, offset: ${_this.offset}, sort: ${_this.sort}, type: ${_this.type}, userIdGt: ${_this.userIdGt}, userIdGte: ${_this.userIdGte}, userIdLt: ${_this.userIdLt}, userIdLte: ${_this.userIdLte})';
  }
}
