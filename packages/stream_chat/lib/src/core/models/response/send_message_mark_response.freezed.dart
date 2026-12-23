// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'send_message_mark_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SendMessageMarkResponse {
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
    final _this = this as SendMessageMarkResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SendMessageMarkResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.mark, _this.mark) || other.mark == _this.mark) &&
            (identical(other.created, _this.created) || other.created == _this.created));
  }

  @override
  int get hashCode {
    final _this = this as SendMessageMarkResponse;
    return Object.hash(runtimeType, _this.duration, _this.mark, _this.created);
  }

  @override
  String toString() {
    final _this = this as SendMessageMarkResponse;
    return 'SendMessageMarkResponse(duration: ${_this.duration}, mark: ${_this.mark}, created: ${_this.created})';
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

  $MessageMarkCopyWith<$Res> get mark;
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

  /// Create a copy of SendMessageMarkResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageMarkCopyWith<$Res> get mark {
    return $MessageMarkCopyWith<$Res>(_self.mark, (value) {
      return _then(_self.copyWith(mark: value));
    });
  }
}
