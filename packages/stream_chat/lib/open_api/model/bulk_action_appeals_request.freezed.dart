// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'bulk_action_appeals_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$BulkActionAppealsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as BulkActionAppealsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is BulkActionAppealsRequest &&
            (identical(other.actionType, _this.actionType) || other.actionType == _this.actionType) &&
            const DeepCollectionEquality().equals(
              other.appealIds,
              _this.appealIds,
            ) &&
            (identical(other.markReviewed, _this.markReviewed) || other.markReviewed == _this.markReviewed) &&
            (identical(other.rejectAppeal, _this.rejectAppeal) || other.rejectAppeal == _this.rejectAppeal) &&
            (identical(other.restore, _this.restore) || other.restore == _this.restore) &&
            (identical(other.unban, _this.unban) || other.unban == _this.unban) &&
            (identical(other.unblock, _this.unblock) || other.unblock == _this.unblock));
  }

  @override
  int get hashCode {
    final _this = this as BulkActionAppealsRequest;
    return Object.hash(
      runtimeType,
      _this.actionType,
      const DeepCollectionEquality().hash(_this.appealIds),
      _this.markReviewed,
      _this.rejectAppeal,
      _this.restore,
      _this.unban,
      _this.unblock,
    );
  }

  @override
  String toString() {
    final _this = this as BulkActionAppealsRequest;
    return 'BulkActionAppealsRequest(actionType: ${_this.actionType}, appealIds: ${_this.appealIds}, markReviewed: ${_this.markReviewed}, rejectAppeal: ${_this.rejectAppeal}, restore: ${_this.restore}, unban: ${_this.unban}, unblock: ${_this.unblock})';
  }
}
