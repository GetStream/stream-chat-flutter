// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_marks_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageMarksResponse {
  String get duration;
  List<MessageMarkWithUserResponse> get marks;
  String? get next;

  /// Create a copy of QueryMessageMarksResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryMessageMarksResponseCopyWith<QueryMessageMarksResponse> get copyWith =>
      _$QueryMessageMarksResponseCopyWithImpl<QueryMessageMarksResponse>(
        this as QueryMessageMarksResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageMarksResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            const DeepCollectionEquality().equals(other.marks, marks) &&
            (identical(other.next, next) || other.next == next));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    duration,
    const DeepCollectionEquality().hash(marks),
    next,
  );

  @override
  String toString() {
    return 'QueryMessageMarksResponse(duration: $duration, marks: $marks, next: $next)';
  }
}

/// @nodoc
abstract mixin class $QueryMessageMarksResponseCopyWith<$Res> {
  factory $QueryMessageMarksResponseCopyWith(
    QueryMessageMarksResponse value,
    $Res Function(QueryMessageMarksResponse) _then,
  ) = _$QueryMessageMarksResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<MessageMarkWithUserResponse> marks,
    String? next,
  });
}

/// @nodoc
class _$QueryMessageMarksResponseCopyWithImpl<$Res> implements $QueryMessageMarksResponseCopyWith<$Res> {
  _$QueryMessageMarksResponseCopyWithImpl(this._self, this._then);

  final QueryMessageMarksResponse _self;
  final $Res Function(QueryMessageMarksResponse) _then;

  /// Create a copy of QueryMessageMarksResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? marks = null,
    Object? next = freezed,
  }) {
    return _then(
      QueryMessageMarksResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        marks: null == marks
            ? _self.marks
            : marks // ignore: cast_nullable_to_non_nullable
                  as List<MessageMarkWithUserResponse>,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
