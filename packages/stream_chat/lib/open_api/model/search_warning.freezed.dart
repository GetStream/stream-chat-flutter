// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchWarning {
  List<String>? get channelSearchCids;
  int? get channelSearchCount;
  int get warningCode;
  String get warningDescription;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchWarning &&
            const DeepCollectionEquality().equals(
              other.channelSearchCids,
              channelSearchCids,
            ) &&
            (identical(other.channelSearchCount, channelSearchCount) ||
                other.channelSearchCount == channelSearchCount) &&
            (identical(other.warningCode, warningCode) || other.warningCode == warningCode) &&
            (identical(other.warningDescription, warningDescription) ||
                other.warningDescription == warningDescription));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(channelSearchCids),
    channelSearchCount,
    warningCode,
    warningDescription,
  );

  @override
  String toString() {
    return 'SearchWarning(channelSearchCids: $channelSearchCids, channelSearchCount: $channelSearchCount, warningCode: $warningCode, warningDescription: $warningDescription)';
  }
}
