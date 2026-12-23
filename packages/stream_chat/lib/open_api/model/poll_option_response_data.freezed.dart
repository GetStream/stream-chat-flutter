// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'poll_option_response_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PollOptionResponseData {
  @override
  bool operator ==(Object other) {
    final _this = this as PollOptionResponseData;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PollOptionResponseData &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            const DeepCollectionEquality().equals(
              other.textI18n,
              _this.textI18n,
            ));
  }

  @override
  int get hashCode {
    final _this = this as PollOptionResponseData;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.custom),
      _this.id,
      _this.text,
      const DeepCollectionEquality().hash(_this.textI18n),
    );
  }

  @override
  String toString() {
    final _this = this as PollOptionResponseData;
    return 'PollOptionResponseData(custom: ${_this.custom}, id: ${_this.id}, text: ${_this.text}, textI18n: ${_this.textI18n})';
  }
}
