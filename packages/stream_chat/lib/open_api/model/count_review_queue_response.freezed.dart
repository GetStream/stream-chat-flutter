// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'count_review_queue_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CountReviewQueueResponse {
  bool get capped;
  DateTime? get computedAt;
  String get duration;
  bool get pending;
  int get total;

  /// Create a copy of CountReviewQueueResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CountReviewQueueResponseCopyWith<CountReviewQueueResponse> get copyWith =>
      _$CountReviewQueueResponseCopyWithImpl<CountReviewQueueResponse>(
        this as CountReviewQueueResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CountReviewQueueResponse &&
            (identical(other.capped, capped) || other.capped == capped) &&
            (identical(other.computedAt, computedAt) || other.computedAt == computedAt) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.pending, pending) || other.pending == pending) &&
            (identical(other.total, total) || other.total == total));
  }

  @override
  int get hashCode => Object.hash(runtimeType, capped, computedAt, duration, pending, total);

  @override
  String toString() {
    return 'CountReviewQueueResponse(capped: $capped, computedAt: $computedAt, duration: $duration, pending: $pending, total: $total)';
  }
}

/// @nodoc
abstract mixin class $CountReviewQueueResponseCopyWith<$Res> {
  factory $CountReviewQueueResponseCopyWith(
    CountReviewQueueResponse value,
    $Res Function(CountReviewQueueResponse) _then,
  ) = _$CountReviewQueueResponseCopyWithImpl;
  @useResult
  $Res call({
    bool capped,
    DateTime? computedAt,
    String duration,
    bool pending,
    int total,
  });
}

/// @nodoc
class _$CountReviewQueueResponseCopyWithImpl<$Res> implements $CountReviewQueueResponseCopyWith<$Res> {
  _$CountReviewQueueResponseCopyWithImpl(this._self, this._then);

  final CountReviewQueueResponse _self;
  final $Res Function(CountReviewQueueResponse) _then;

  /// Create a copy of CountReviewQueueResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? capped = null,
    Object? computedAt = freezed,
    Object? duration = null,
    Object? pending = null,
    Object? total = null,
  }) {
    return _then(
      CountReviewQueueResponse(
        capped: null == capped
            ? _self.capped
            : capped // ignore: cast_nullable_to_non_nullable
                  as bool,
        computedAt: freezed == computedAt
            ? _self.computedAt
            : computedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        pending: null == pending
            ? _self.pending
            : pending // ignore: cast_nullable_to_non_nullable
                  as bool,
        total: null == total
            ? _self.total
            : total // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}
