// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'publish_config_version_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PublishConfigVersionRequest {
  String? get team;

  /// Create a copy of PublishConfigVersionRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PublishConfigVersionRequestCopyWith<PublishConfigVersionRequest> get copyWith =>
      _$PublishConfigVersionRequestCopyWithImpl<PublishConfigVersionRequest>(
        this as PublishConfigVersionRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PublishConfigVersionRequest &&
            (identical(other.team, team) || other.team == team));
  }

  @override
  int get hashCode => Object.hash(runtimeType, team);

  @override
  String toString() {
    return 'PublishConfigVersionRequest(team: $team)';
  }
}

/// @nodoc
abstract mixin class $PublishConfigVersionRequestCopyWith<$Res> {
  factory $PublishConfigVersionRequestCopyWith(
    PublishConfigVersionRequest value,
    $Res Function(PublishConfigVersionRequest) _then,
  ) = _$PublishConfigVersionRequestCopyWithImpl;
  @useResult
  $Res call({String? team});
}

/// @nodoc
class _$PublishConfigVersionRequestCopyWithImpl<$Res> implements $PublishConfigVersionRequestCopyWith<$Res> {
  _$PublishConfigVersionRequestCopyWithImpl(this._self, this._then);

  final PublishConfigVersionRequest _self;
  final $Res Function(PublishConfigVersionRequest) _then;

  /// Create a copy of PublishConfigVersionRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? team = freezed}) {
    return _then(
      PublishConfigVersionRequest(
        team: freezed == team
            ? _self.team
            : team // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
