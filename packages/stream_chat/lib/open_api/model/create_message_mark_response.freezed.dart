// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_message_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateMessageMarkResponse {
  bool get created;
  String get duration;
  MessageMarkResponse get mark;

  /// Create a copy of CreateMessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateMessageMarkResponseCopyWith<CreateMessageMarkResponse> get copyWith =>
      _$CreateMessageMarkResponseCopyWithImpl<CreateMessageMarkResponse>(
        this as CreateMessageMarkResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateMessageMarkResponse &&
            (identical(other.created, created) || other.created == created) &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.mark, mark) || other.mark == mark));
  }

  @override
  int get hashCode => Object.hash(runtimeType, created, duration, mark);

  @override
  String toString() {
    return 'CreateMessageMarkResponse(created: $created, duration: $duration, mark: $mark)';
  }
}

/// @nodoc
abstract mixin class $CreateMessageMarkResponseCopyWith<$Res> {
  factory $CreateMessageMarkResponseCopyWith(
    CreateMessageMarkResponse value,
    $Res Function(CreateMessageMarkResponse) _then,
  ) = _$CreateMessageMarkResponseCopyWithImpl;
  @useResult
  $Res call({bool created, String duration, MessageMarkResponse mark});
}

/// @nodoc
class _$CreateMessageMarkResponseCopyWithImpl<$Res> implements $CreateMessageMarkResponseCopyWith<$Res> {
  _$CreateMessageMarkResponseCopyWithImpl(this._self, this._then);

  final CreateMessageMarkResponse _self;
  final $Res Function(CreateMessageMarkResponse) _then;

  /// Create a copy of CreateMessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? created = null,
    Object? duration = null,
    Object? mark = null,
  }) {
    return _then(
      CreateMessageMarkResponse(
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as bool,
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        mark: null == mark
            ? _self.mark
            : mark // ignore: cast_nullable_to_non_nullable
                  as MessageMarkResponse,
      ),
    );
  }
}
