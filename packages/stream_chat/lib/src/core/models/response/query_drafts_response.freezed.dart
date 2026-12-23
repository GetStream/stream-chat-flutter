// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_drafts_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryDraftsResponse {
  /// Create a copy of QueryDraftsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryDraftsResponseCopyWith<QueryDraftsResponse> get copyWith =>
      _$QueryDraftsResponseCopyWithImpl<QueryDraftsResponse>(
        this as QueryDraftsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryDraftsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryDraftsResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(other.drafts, _this.drafts) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev));
  }

  @override
  int get hashCode {
    final _this = this as QueryDraftsResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.drafts),
      _this.next,
      _this.prev,
    );
  }

  @override
  String toString() {
    final _this = this as QueryDraftsResponse;
    return 'QueryDraftsResponse(duration: ${_this.duration}, drafts: ${_this.drafts}, next: ${_this.next}, prev: ${_this.prev})';
  }
}

/// @nodoc
abstract mixin class $QueryDraftsResponseCopyWith<$Res> {
  factory $QueryDraftsResponseCopyWith(
    QueryDraftsResponse value,
    $Res Function(QueryDraftsResponse) _then,
  ) = _$QueryDraftsResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<Draft> drafts, String? next, String? prev});
}

/// @nodoc
class _$QueryDraftsResponseCopyWithImpl<$Res> implements $QueryDraftsResponseCopyWith<$Res> {
  _$QueryDraftsResponseCopyWithImpl(this._self, this._then);

  final QueryDraftsResponse _self;
  final $Res Function(QueryDraftsResponse) _then;

  /// Create a copy of QueryDraftsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? drafts = null,
    Object? next = freezed,
    Object? prev = freezed,
  }) {
    return _then(
      QueryDraftsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        drafts: null == drafts
            ? _self.drafts
            : drafts // ignore: cast_nullable_to_non_nullable
                  as List<Draft>,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        prev: freezed == prev
            ? _self.prev
            : prev // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
