// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_message_marks_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMessageMarksResponse {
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
    final _this = this as QueryMessageMarksResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMessageMarksResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(other.marks, _this.marks) &&
            (identical(other.next, _this.next) || other.next == _this.next));
  }

  @override
  int get hashCode {
    final _this = this as QueryMessageMarksResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.marks),
      _this.next,
    );
  }

  @override
  String toString() {
    final _this = this as QueryMessageMarksResponse;
    return 'QueryMessageMarksResponse(duration: ${_this.duration}, marks: ${_this.marks}, next: ${_this.next})';
  }
}

/// @nodoc
abstract mixin class $QueryMessageMarksResponseCopyWith<$Res> {
  factory $QueryMessageMarksResponseCopyWith(
    QueryMessageMarksResponse value,
    $Res Function(QueryMessageMarksResponse) _then,
  ) = _$QueryMessageMarksResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<MessageMark> marks, String? next});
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
                  as List<MessageMark>,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
