// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'count_review_queue_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountReviewQueueRequest {
  Map<String, Object?>? get filter;

  /// Create a copy of CountReviewQueueRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountReviewQueueRequestCopyWith<CountReviewQueueRequest> get copyWith =>
      _$CountReviewQueueRequestCopyWithImpl<CountReviewQueueRequest>(
        this as CountReviewQueueRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountReviewQueueRequest &&
            const DeepCollectionEquality().equals(other.filter, filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, const DeepCollectionEquality().hash(filter));

  @override
  String toString() {
    return 'CountReviewQueueRequest(filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $CountReviewQueueRequestCopyWith<$Res> {
  factory $CountReviewQueueRequestCopyWith(
    CountReviewQueueRequest value,
    $Res Function(CountReviewQueueRequest) _then,
  ) = _$CountReviewQueueRequestCopyWithImpl;
  @useResult
  $Res call({Map<String, Object?>? filter});
}

/// @nodoc
class _$CountReviewQueueRequestCopyWithImpl<$Res> implements $CountReviewQueueRequestCopyWith<$Res> {
  _$CountReviewQueueRequestCopyWithImpl(this._self, this._then);

  final CountReviewQueueRequest _self;
  final $Res Function(CountReviewQueueRequest) _then;

  /// Create a copy of CountReviewQueueRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? filter = freezed}) {
    return _then(
      CountReviewQueueRequest(
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>?,
      ),
    );
  }
}
