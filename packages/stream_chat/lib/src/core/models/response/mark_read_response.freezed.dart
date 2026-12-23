// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_read_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReadResponse {
  /// Create a copy of MarkReadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MarkReadResponseCopyWith<MarkReadResponse> get copyWith => _$MarkReadResponseCopyWithImpl<MarkReadResponse>(
    this as MarkReadResponse,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as MarkReadResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReadResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.event, _this.event) || other.event == _this.event));
  }

  @override
  int get hashCode {
    final _this = this as MarkReadResponse;
    return Object.hash(runtimeType, _this.duration, _this.event);
  }

  @override
  String toString() {
    final _this = this as MarkReadResponse;
    return 'MarkReadResponse(duration: ${_this.duration}, event: ${_this.event})';
  }
}

/// @nodoc
abstract mixin class $MarkReadResponseCopyWith<$Res> {
  factory $MarkReadResponseCopyWith(
    MarkReadResponse value,
    $Res Function(MarkReadResponse) _then,
  ) = _$MarkReadResponseCopyWithImpl;
  @useResult
  $Res call({String duration, MessageReadEvent? event});

  $MessageReadEventCopyWith<$Res>? get event;
}

/// @nodoc
class _$MarkReadResponseCopyWithImpl<$Res> implements $MarkReadResponseCopyWith<$Res> {
  _$MarkReadResponseCopyWithImpl(this._self, this._then);

  final MarkReadResponse _self;
  final $Res Function(MarkReadResponse) _then;

  /// Create a copy of MarkReadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? event = freezed}) {
    return _then(
      MarkReadResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        event: freezed == event
            ? _self.event
            : event // ignore: cast_nullable_to_non_nullable
                  as MessageReadEvent?,
      ),
    );
  }

  /// Create a copy of MarkReadResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageReadEventCopyWith<$Res>? get event {
    if (_self.event == null) {
      return null;
    }

    return $MessageReadEventCopyWith<$Res>(_self.event!, (value) {
      return _then(_self.copyWith(event: value));
    });
  }
}
