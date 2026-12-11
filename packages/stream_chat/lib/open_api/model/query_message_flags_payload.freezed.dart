// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_flags_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageFlagsPayload {
  Map<String, Object?>? get filterConditions;
  int? get limit;
  int? get offset;
  bool? get showDeletedMessages;
  List<SortParamRequest>? get sort;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageFlagsPayload &&
            const DeepCollectionEquality().equals(
              other.filterConditions,
              filterConditions,
            ) &&
            (identical(other.limit, limit) || other.limit == limit) &&
            (identical(other.offset, offset) || other.offset == offset) &&
            (identical(other.showDeletedMessages, showDeletedMessages) ||
                other.showDeletedMessages == showDeletedMessages) &&
            const DeepCollectionEquality().equals(other.sort, sort));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(filterConditions),
    limit,
    offset,
    showDeletedMessages,
    const DeepCollectionEquality().hash(sort),
  );

  @override
  String toString() {
    return 'QueryMessageFlagsPayload(filterConditions: $filterConditions, limit: $limit, offset: $offset, showDeletedMessages: $showDeletedMessages, sort: $sort)';
  }
}
