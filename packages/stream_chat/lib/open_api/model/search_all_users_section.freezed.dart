// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_users_section.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllUsersSection {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchAllUsersSection;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllUsersSection &&
            (identical(other.error, _this.error) || other.error == _this.error) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            const DeepCollectionEquality().equals(other.users, _this.users) &&
            (identical(other.warning, _this.warning) || other.warning == _this.warning));
  }

  @override
  int get hashCode {
    final _this = this as SearchAllUsersSection;
    return Object.hash(
      runtimeType,
      _this.error,
      _this.next,
      const DeepCollectionEquality().hash(_this.users),
      _this.warning,
    );
  }

  @override
  String toString() {
    final _this = this as SearchAllUsersSection;
    return 'SearchAllUsersSection(error: ${_this.error}, next: ${_this.next}, users: ${_this.users}, warning: ${_this.warning})';
  }
}
