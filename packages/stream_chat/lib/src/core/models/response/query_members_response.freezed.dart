// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_members_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryMembersResponse {
  /// Create a copy of QueryMembersResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryMembersResponseCopyWith<QueryMembersResponse> get copyWith =>
      _$QueryMembersResponseCopyWithImpl<QueryMembersResponse>(
        this as QueryMembersResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryMembersResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryMembersResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ));
  }

  @override
  int get hashCode {
    final _this = this as QueryMembersResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.members),
    );
  }

  @override
  String toString() {
    final _this = this as QueryMembersResponse;
    return 'QueryMembersResponse(duration: ${_this.duration}, members: ${_this.members})';
  }
}

/// @nodoc
abstract mixin class $QueryMembersResponseCopyWith<$Res> {
  factory $QueryMembersResponseCopyWith(
    QueryMembersResponse value,
    $Res Function(QueryMembersResponse) _then,
  ) = _$QueryMembersResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<Member> members});
}

/// @nodoc
class _$QueryMembersResponseCopyWithImpl<$Res> implements $QueryMembersResponseCopyWith<$Res> {
  _$QueryMembersResponseCopyWithImpl(this._self, this._then);

  final QueryMembersResponse _self;
  final $Res Function(QueryMembersResponse) _then;

  /// Create a copy of QueryMembersResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? members = null}) {
    return _then(
      QueryMembersResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        members: null == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<Member>,
      ),
    );
  }
}
