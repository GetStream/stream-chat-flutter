// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'list_devices_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ListDevicesResponse {
  /// Create a copy of ListDevicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ListDevicesResponseCopyWith<ListDevicesResponse> get copyWith =>
      _$ListDevicesResponseCopyWithImpl<ListDevicesResponse>(
        this as ListDevicesResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as ListDevicesResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ListDevicesResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.devices,
              _this.devices,
            ));
  }

  @override
  int get hashCode {
    final _this = this as ListDevicesResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.devices),
    );
  }

  @override
  String toString() {
    final _this = this as ListDevicesResponse;
    return 'ListDevicesResponse(duration: ${_this.duration}, devices: ${_this.devices})';
  }
}

/// @nodoc
abstract mixin class $ListDevicesResponseCopyWith<$Res> {
  factory $ListDevicesResponseCopyWith(
    ListDevicesResponse value,
    $Res Function(ListDevicesResponse) _then,
  ) = _$ListDevicesResponseCopyWithImpl;
  @useResult
  $Res call({String duration, List<Device> devices});
}

/// @nodoc
class _$ListDevicesResponseCopyWithImpl<$Res> implements $ListDevicesResponseCopyWith<$Res> {
  _$ListDevicesResponseCopyWithImpl(this._self, this._then);

  final ListDevicesResponse _self;
  final $Res Function(ListDevicesResponse) _then;

  /// Create a copy of ListDevicesResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? devices = null}) {
    return _then(
      ListDevicesResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        devices: null == devices
            ? _self.devices
            : devices // ignore: cast_nullable_to_non_nullable
                  as List<Device>,
      ),
    );
  }
}
