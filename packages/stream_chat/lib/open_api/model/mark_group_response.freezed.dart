// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_group_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkGroupResponse {
  int get count;
  List<MessageMarkerResponse> get latestBy;

  /// Create a copy of MarkGroupResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkGroupResponseCopyWith<MarkGroupResponse> get copyWith => _$MarkGroupResponseCopyWithImpl<MarkGroupResponse>(
    this as MarkGroupResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkGroupResponse &&
            (identical(other.count, count) || other.count == count) &&
            const DeepCollectionEquality().equals(other.latestBy, latestBy));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    count,
    const DeepCollectionEquality().hash(latestBy),
  );

  @override
  String toString() {
    return 'MarkGroupResponse(count: $count, latestBy: $latestBy)';
  }
}

/// @nodoc
abstract mixin class $MarkGroupResponseCopyWith<$Res> {
  factory $MarkGroupResponseCopyWith(
    MarkGroupResponse value,
    $Res Function(MarkGroupResponse) _then,
  ) = _$MarkGroupResponseCopyWithImpl;
  @useResult
  $Res call({int count, List<MessageMarkerResponse> latestBy});
}

/// @nodoc
class _$MarkGroupResponseCopyWithImpl<$Res> implements $MarkGroupResponseCopyWith<$Res> {
  _$MarkGroupResponseCopyWithImpl(this._self, this._then);

  final MarkGroupResponse _self;
  final $Res Function(MarkGroupResponse) _then;

  /// Create a copy of MarkGroupResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? count = null, Object? latestBy = null}) {
    return _then(
      MarkGroupResponse(
        count: null == count
            ? _self.count
            : count // ignore: cast_nullable_to_non_nullable
                  as int,
        latestBy: null == latestBy
            ? _self.latestBy
            : latestBy // ignore: cast_nullable_to_non_nullable
                  as List<MessageMarkerResponse>,
      ),
    );
  }
}
