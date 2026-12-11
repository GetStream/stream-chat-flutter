// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchWarning {
  @override
  bool operator ==(Object other) {
    final _this = this as SearchWarning;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchWarning &&
            const DeepCollectionEquality().equals(
              other.channelSearchCids,
              _this.channelSearchCids,
            ) &&
            (identical(other.channelSearchCount, _this.channelSearchCount) ||
                other.channelSearchCount == _this.channelSearchCount) &&
            (identical(other.warningCode, _this.warningCode) || other.warningCode == _this.warningCode) &&
            (identical(other.warningDescription, _this.warningDescription) ||
                other.warningDescription == _this.warningDescription));
  }

  @override
  int get hashCode {
    final _this = this as SearchWarning;
    return Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_this.channelSearchCids),
      _this.channelSearchCount,
      _this.warningCode,
      _this.warningDescription,
    );
  }

  @override
  String toString() {
    final _this = this as SearchWarning;
    return 'SearchWarning(channelSearchCids: ${_this.channelSearchCids}, channelSearchCount: ${_this.channelSearchCount}, warningCode: ${_this.warningCode}, warningDescription: ${_this.warningDescription})';
  }
}
