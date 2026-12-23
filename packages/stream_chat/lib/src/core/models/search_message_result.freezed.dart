// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_message_result.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchMessageResult {
  /// Create a copy of SearchMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchMessageResultCopyWith<SearchMessageResult> get copyWith =>
      _$SearchMessageResultCopyWithImpl<SearchMessageResult>(
        this as SearchMessageResult,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as SearchMessageResult;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchMessageResult &&
            (identical(other.message, _this.message) || other.message == _this.message) &&
            (identical(other.channel, _this.channel) || other.channel == _this.channel));
  }

  @override
  int get hashCode {
    final _this = this as SearchMessageResult;
    return Object.hash(runtimeType, _this.message, _this.channel);
  }

  @override
  String toString() {
    final _this = this as SearchMessageResult;
    return 'SearchMessageResult(message: ${_this.message}, channel: ${_this.channel})';
  }
}

/// @nodoc
abstract mixin class $SearchMessageResultCopyWith<$Res> {
  factory $SearchMessageResultCopyWith(
    SearchMessageResult value,
    $Res Function(SearchMessageResult) _then,
  ) = _$SearchMessageResultCopyWithImpl;
  @useResult
  $Res call({Message message, ChannelModel? channel});

  $ChannelModelCopyWith<$Res>? get channel;
}

/// @nodoc
class _$SearchMessageResultCopyWithImpl<$Res> implements $SearchMessageResultCopyWith<$Res> {
  _$SearchMessageResultCopyWithImpl(this._self, this._then);

  final SearchMessageResult _self;
  final $Res Function(SearchMessageResult) _then;

  /// Create a copy of SearchMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? message = null, Object? channel = freezed}) {
    return _then(
      SearchMessageResult(
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as Message,
        channel: freezed == channel
            ? _self.channel
            : channel // ignore: cast_nullable_to_non_nullable
                  as ChannelModel?,
      ),
    );
  }

  /// Create a copy of SearchMessageResult
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<$Res>? get channel {
    if (_self.channel == null) {
      return null;
    }

    return $ChannelModelCopyWith<$Res>(_self.channel!, (value) {
      return _then(_self.copyWith(channel: value));
    });
  }
}
