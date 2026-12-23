// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_reactions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryReactionsResponse {
  /// Create a copy of QueryReactionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryReactionsResponseCopyWith<QueryReactionsResponse> get copyWith =>
      _$QueryReactionsResponseCopyWithImpl<QueryReactionsResponse>(
        this as QueryReactionsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryReactionsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryReactionsResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.reactions,
              _this.reactions,
            ) &&
            (identical(other.next, _this.next) || other.next == _this.next) &&
            (identical(other.prev, _this.prev) || other.prev == _this.prev));
  }

  @override
  int get hashCode {
    final _this = this as QueryReactionsResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.reactions),
      _this.next,
      _this.prev,
    );
  }

  @override
  String toString() {
    final _this = this as QueryReactionsResponse;
    return 'QueryReactionsResponse(duration: ${_this.duration}, reactions: ${_this.reactions}, next: ${_this.next}, prev: ${_this.prev})';
  }
}

/// @nodoc
abstract mixin class $QueryReactionsResponseCopyWith<$Res> {
  factory $QueryReactionsResponseCopyWith(
    QueryReactionsResponse value,
    $Res Function(QueryReactionsResponse) _then,
  ) = _$QueryReactionsResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<Reaction> reactions,
    String? next,
    String? prev,
  });
}

/// @nodoc
class _$QueryReactionsResponseCopyWithImpl<$Res> implements $QueryReactionsResponseCopyWith<$Res> {
  _$QueryReactionsResponseCopyWithImpl(this._self, this._then);

  final QueryReactionsResponse _self;
  final $Res Function(QueryReactionsResponse) _then;

  /// Create a copy of QueryReactionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? reactions = null,
    Object? next = freezed,
    Object? prev = freezed,
  }) {
    return _then(
      QueryReactionsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        reactions: null == reactions
            ? _self.reactions
            : reactions // ignore: cast_nullable_to_non_nullable
                  as List<Reaction>,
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
