// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'query_channels_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$QueryChannelsResponse {
  /// Create a copy of QueryChannelsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $QueryChannelsResponseCopyWith<QueryChannelsResponse> get copyWith =>
      _$QueryChannelsResponseCopyWithImpl<QueryChannelsResponse>(
        this as QueryChannelsResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as QueryChannelsResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is QueryChannelsResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            const DeepCollectionEquality().equals(
              other.channels,
              _this.channels,
            ) &&
            (identical(other.predefinedFilter, _this.predefinedFilter) ||
                other.predefinedFilter == _this.predefinedFilter));
  }

  @override
  int get hashCode {
    final _this = this as QueryChannelsResponse;
    return Object.hash(
      runtimeType,
      _this.duration,
      const DeepCollectionEquality().hash(_this.channels),
      _this.predefinedFilter,
    );
  }

  @override
  String toString() {
    final _this = this as QueryChannelsResponse;
    return 'QueryChannelsResponse(duration: ${_this.duration}, channels: ${_this.channels}, predefinedFilter: ${_this.predefinedFilter})';
  }
}

/// @nodoc
abstract mixin class $QueryChannelsResponseCopyWith<$Res> {
  factory $QueryChannelsResponseCopyWith(
    QueryChannelsResponse value,
    $Res Function(QueryChannelsResponse) _then,
  ) = _$QueryChannelsResponseCopyWithImpl;
  @useResult
  $Res call({
    String duration,
    List<ChannelState> channels,
    PredefinedFilter? predefinedFilter,
  });

  $PredefinedFilterCopyWith<$Res>? get predefinedFilter;
}

/// @nodoc
class _$QueryChannelsResponseCopyWithImpl<$Res> implements $QueryChannelsResponseCopyWith<$Res> {
  _$QueryChannelsResponseCopyWithImpl(this._self, this._then);

  final QueryChannelsResponse _self;
  final $Res Function(QueryChannelsResponse) _then;

  /// Create a copy of QueryChannelsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? duration = null,
    Object? channels = null,
    Object? predefinedFilter = freezed,
  }) {
    return _then(
      QueryChannelsResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        channels: null == channels
            ? _self.channels
            : channels // ignore: cast_nullable_to_non_nullable
                  as List<ChannelState>,
        predefinedFilter: freezed == predefinedFilter
            ? _self.predefinedFilter
            : predefinedFilter // ignore: cast_nullable_to_non_nullable
                  as PredefinedFilter?,
      ),
    );
  }

  /// Create a copy of QueryChannelsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PredefinedFilterCopyWith<$Res>? get predefinedFilter {
    if (_self.predefinedFilter == null) {
      return null;
    }

    return $PredefinedFilterCopyWith<$Res>(_self.predefinedFilter!, (value) {
      return _then(_self.copyWith(predefinedFilter: value));
    });
  }
}
