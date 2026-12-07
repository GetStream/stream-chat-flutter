// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_message_mark_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateMessageMarkRequest {
  String get type;

  /// Create a copy of CreateMessageMarkRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateMessageMarkRequestCopyWith<CreateMessageMarkRequest> get copyWith =>
      _$CreateMessageMarkRequestCopyWithImpl<CreateMessageMarkRequest>(
        this as CreateMessageMarkRequest,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateMessageMarkRequest &&
            (identical(other.type, type) || other.type == type));
  }

  @override
  int get hashCode => Object.hash(runtimeType, type);

  @override
  String toString() {
    return 'CreateMessageMarkRequest(type: $type)';
  }
}

/// @nodoc
abstract mixin class $CreateMessageMarkRequestCopyWith<$Res> {
  factory $CreateMessageMarkRequestCopyWith(
    CreateMessageMarkRequest value,
    $Res Function(CreateMessageMarkRequest) _then,
  ) = _$CreateMessageMarkRequestCopyWithImpl;
  @useResult
  $Res call({String type});
}

/// @nodoc
class _$CreateMessageMarkRequestCopyWithImpl<$Res> implements $CreateMessageMarkRequestCopyWith<$Res> {
  _$CreateMessageMarkRequestCopyWithImpl(this._self, this._then);

  final CreateMessageMarkRequest _self;
  final $Res Function(CreateMessageMarkRequest) _then;

  /// Create a copy of CreateMessageMarkRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? type = null}) {
    return _then(
      CreateMessageMarkRequest(
        type: null == type
            ? _self.type
            : type // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
