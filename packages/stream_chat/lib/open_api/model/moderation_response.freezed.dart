// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'moderation_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ModerationResponse {
  String get action;
  double get explicit;
  double get spam;
  double get toxic;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ModerationResponse &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.explicit, explicit) || other.explicit == explicit) &&
            (identical(other.spam, spam) || other.spam == spam) &&
            (identical(other.toxic, toxic) || other.toxic == toxic));
  }

  @override
  int get hashCode => Object.hash(runtimeType, action, explicit, spam, toxic);

  @override
  String toString() {
    return 'ModerationResponse(action: $action, explicit: $explicit, spam: $spam, toxic: $toxic)';
  }
}
