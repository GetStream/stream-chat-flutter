// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_link_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkPreviewFilterDetails {
  /// Create a copy of LinkPreviewFilterDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkPreviewFilterDetailsCopyWith<LinkPreviewFilterDetails> get copyWith =>
      _$LinkPreviewFilterDetailsCopyWithImpl<LinkPreviewFilterDetails>(
        this as LinkPreviewFilterDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as LinkPreviewFilterDetails;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkPreviewFilterDetails &&
            (identical(other.url, _this.url) || other.url == _this.url) &&
            (identical(other.value, _this.value) || other.value == _this.value));
  }

  @override
  int get hashCode {
    final _this = this as LinkPreviewFilterDetails;
    return Object.hash(runtimeType, _this.url, _this.value);
  }

  @override
  String toString() {
    final _this = this as LinkPreviewFilterDetails;
    return 'LinkPreviewFilterDetails(url: ${_this.url}, value: ${_this.value})';
  }
}

/// @nodoc
abstract mixin class $LinkPreviewFilterDetailsCopyWith<$Res> {
  factory $LinkPreviewFilterDetailsCopyWith(
    LinkPreviewFilterDetails value,
    $Res Function(LinkPreviewFilterDetails) _then,
  ) = _$LinkPreviewFilterDetailsCopyWithImpl;
  @useResult
  $Res call({Uri url, MessageComposerValue value});

  $MessageComposerValueCopyWith<$Res> get value;
}

/// @nodoc
class _$LinkPreviewFilterDetailsCopyWithImpl<$Res> implements $LinkPreviewFilterDetailsCopyWith<$Res> {
  _$LinkPreviewFilterDetailsCopyWithImpl(this._self, this._then);

  final LinkPreviewFilterDetails _self;
  final $Res Function(LinkPreviewFilterDetails) _then;

  /// Create a copy of LinkPreviewFilterDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? url = null, Object? value = null}) {
    return _then(
      LinkPreviewFilterDetails(
        url: null == url
            ? _self.url
            : url // ignore: cast_nullable_to_non_nullable
                  as Uri,
        value: null == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }

  /// Create a copy of LinkPreviewFilterDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<$Res> get value {
    return $MessageComposerValueCopyWith<$Res>(_self.value, (value) {
      return _then(_self.copyWith(value: value));
    });
  }
}

/// @nodoc
mixin _$LinkPreviewConfig {
  /// Create a copy of LinkPreviewConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $LinkPreviewConfigCopyWith<LinkPreviewConfig> get copyWith => _$LinkPreviewConfigCopyWithImpl<LinkPreviewConfig>(
    this as LinkPreviewConfig,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as LinkPreviewConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkPreviewConfig &&
            (identical(other.enabled, _this.enabled) || other.enabled == _this.enabled) &&
            (identical(other.debounce, _this.debounce) || other.debounce == _this.debounce) &&
            (identical(other.filter, _this.filter) || other.filter == _this.filter));
  }

  @override
  int get hashCode {
    final _this = this as LinkPreviewConfig;
    return Object.hash(
      runtimeType,
      _this.enabled,
      _this.debounce,
      _this.filter,
    );
  }

  @override
  String toString() {
    final _this = this as LinkPreviewConfig;
    return 'LinkPreviewConfig(enabled: ${_this.enabled}, debounce: ${_this.debounce}, filter: ${_this.filter})';
  }
}

/// @nodoc
abstract mixin class $LinkPreviewConfigCopyWith<$Res> {
  factory $LinkPreviewConfigCopyWith(
    LinkPreviewConfig value,
    $Res Function(LinkPreviewConfig) _then,
  ) = _$LinkPreviewConfigCopyWithImpl;
  @useResult
  $Res call({bool enabled, Duration debounce, LinkPreviewFilter? filter});
}

/// @nodoc
class _$LinkPreviewConfigCopyWithImpl<$Res> implements $LinkPreviewConfigCopyWith<$Res> {
  _$LinkPreviewConfigCopyWithImpl(this._self, this._then);

  final LinkPreviewConfig _self;
  final $Res Function(LinkPreviewConfig) _then;

  /// Create a copy of LinkPreviewConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? enabled = null,
    Object? debounce = null,
    Object? filter = freezed,
  }) {
    return _then(
      LinkPreviewConfig(
        enabled: null == enabled
            ? _self.enabled
            : enabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        debounce: null == debounce
            ? _self.debounce
            : debounce // ignore: cast_nullable_to_non_nullable
                  as Duration,
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as LinkPreviewFilter?,
      ),
    );
  }
}
