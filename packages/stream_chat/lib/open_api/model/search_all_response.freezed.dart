// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllResponse {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchAllResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllResponse &&
            (identical(other.channels, _this.channels) || other.channels == _this.channels) &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.messages, _this.messages) || other.messages == _this.messages) &&
            (identical(other.users, _this.users) || other.users == _this.users));
  }

  @override
  int get hashCode {
    final _this = this as SearchAllResponse;
    return Object.hash(
      runtimeType,
      _this.channels,
      _this.duration,
      _this.messages,
      _this.users,
    );
  }

  @override
  String toString() {
    final _this = this as SearchAllResponse;
    return 'SearchAllResponse(channels: ${_this.channels}, duration: ${_this.duration}, messages: ${_this.messages}, users: ${_this.users})';
  }
}
