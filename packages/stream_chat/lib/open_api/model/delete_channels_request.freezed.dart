// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delete_channels_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DeleteChannelsRequest {
  @override
  bool operator ==(Object other) {
    final _this = this as DeleteChannelsRequest;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is DeleteChannelsRequest &&
            const DeepCollectionEquality().equals(other.cids, _this.cids) &&
            (identical(other.hardDelete, _this.hardDelete) || other.hardDelete == _this.hardDelete));
  }

  @override
  int get hashCode {
    final _this = this as DeleteChannelsRequest;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.cids),
      _this.hardDelete,
    );
  }

  @override
  String toString() {
    final _this = this as DeleteChannelsRequest;
    return 'DeleteChannelsRequest(cids: ${_this.cids}, hardDelete: ${_this.hardDelete})';
  }
}
