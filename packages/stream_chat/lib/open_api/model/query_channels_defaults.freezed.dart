// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channels_defaults.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelsDefaults {
  int get limit;
  int get maxLimit;
  int get memberLimit;
  int get messageLimit;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelsDefaults &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.maxLimit, maxLimit) || other.maxLimit == maxLimit) &&
            (identical(other.memberLimit, memberLimit) || other.memberLimit == memberLimit) &&
            (identical(other.messageLimit, messageLimit) || other.messageLimit == messageLimit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, limit, maxLimit, memberLimit, messageLimit);

  @override
  String toString() {
    return 'QueryChannelsDefaults(limit: $limit, maxLimit: $maxLimit, memberLimit: $memberLimit, messageLimit: $messageLimit)';
  }
}
