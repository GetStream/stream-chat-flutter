// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'get_reactions_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$GetReactionsResponse {
  /// Create a copy of GetReactionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $GetReactionsResponseCopyWith<GetReactionsResponse> get copyWith =>
      _$GetReactionsResponseCopyWithImpl<GetReactionsResponse>(
        this as GetReactionsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as GetReactionsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is GetReactionsResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.reactions,
              _this.reactions,
            ));
  }

  @override
  int get hashCode {
    final _this = this as GetReactionsResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.reactions),
    );
  }

  @override
  String toString() {
    final _this = this as GetReactionsResponse;
    return 'GetReactionsResponse(duration: ${_this.duration}, reactions: ${_this.reactions})';
  }
}

/// @nodoc
abstract mixin class $GetReactionsResponseCopyWith<$Res> {
  factory $GetReactionsResponseCopyWith(
    GetReactionsResponse value,
    $Res Function(GetReactionsResponse) _then,
  ) = _$GetReactionsResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<Reaction> reactions});
}

/// @nodoc
class _$GetReactionsResponseCopyWithImpl<$Res> implements $GetReactionsResponseCopyWith<$Res> {
  _$GetReactionsResponseCopyWithImpl(this._self, this._then);

  final GetReactionsResponse _self;
  final $Res Function(GetReactionsResponse) _then;

  /// Create a copy of GetReactionsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? reactions = null}) {
    return _then(
      GetReactionsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        reactions: null == reactions
            ? _self.reactions
            : reactions // ignore: cast_nullable_to_non_nullable
                  as List<Reaction>,
      ),
    );
  }
}
