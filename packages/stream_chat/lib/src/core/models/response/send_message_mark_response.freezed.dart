// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageMarkResponse {
  String get duration;
  MessageMark get mark;
  bool get created;

  /// Create a copy of SendMessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SendMessageMarkResponseCopyWith<SendMessageMarkResponse> get copyWith =>
      _$SendMessageMarkResponseCopyWithImpl<SendMessageMarkResponse>(
        this as SendMessageMarkResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageMarkResponse &&
            (identical(other.duration, duration) || other.duration == duration) &&
            (identical(other.mark, mark) || other.mark == mark) &&
            (identical(other.created, created) || other.created == created));
  }

  @override
  int get hashCode => Object.hash(runtimeType, duration, mark, created);

  @override
  String toString() {
    return 'SendMessageMarkResponse(duration: $duration, mark: $mark, created: $created)';
  }
}

/// @nodoc
abstract mixin class $SendMessageMarkResponseCopyWith<$Res> {
  factory $SendMessageMarkResponseCopyWith(
    SendMessageMarkResponse value,
    $Res Function(SendMessageMarkResponse) _then,
  ) = _$SendMessageMarkResponseCopyWithImpl;
  @useResult
  $Res call({String duration, MessageMark mark, bool created});
}

/// @nodoc
class _$SendMessageMarkResponseCopyWithImpl<$Res> implements $SendMessageMarkResponseCopyWith<$Res> {
  _$SendMessageMarkResponseCopyWithImpl(this._self, this._then);

  final SendMessageMarkResponse _self;
  final $Res Function(SendMessageMarkResponse) _then;

  /// Create a copy of SendMessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? mark = null,
    Object? created = null,
  }) {
    return _then(
      SendMessageMarkResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        mark: null == mark
            ? _self.mark
            : mark // ignore: cast_nullable_to_non_nullable
                  as MessageMark,
        created: null == created
            ? _self.created
            : created // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}
