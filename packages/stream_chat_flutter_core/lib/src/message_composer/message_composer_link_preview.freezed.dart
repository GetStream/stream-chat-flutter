// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_link_preview.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LinkPreviewFilterDetails {
  Uri get url;
  MessageComposerValue get value;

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
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkPreviewFilterDetails &&
            (identical(other.url, url) || other.url == url) &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, url, value);

  @override
  String toString() {
    return 'LinkPreviewFilterDetails(url: $url, value: $value)';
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
}

/// @nodoc
mixin _$LinkPreviewConfig {
  Duration get debounce;
  LinkPreviewFilter? get filter;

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
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is LinkPreviewConfig &&
            (identical(other.debounce, debounce) || other.debounce == debounce) &&
            (identical(other.filter, filter) || other.filter == filter));
  }

  @override
  int get hashCode => Object.hash(runtimeType, debounce, filter);

  @override
  String toString() {
    return 'LinkPreviewConfig(debounce: $debounce, filter: $filter)';
  }
}

/// @nodoc
abstract mixin class $LinkPreviewConfigCopyWith<$Res> {
  factory $LinkPreviewConfigCopyWith(
    LinkPreviewConfig value,
    $Res Function(LinkPreviewConfig) _then,
  ) = _$LinkPreviewConfigCopyWithImpl;
  @useResult
  $Res call({
    Duration debounce,
    bool Function(LinkPreviewFilterDetails)? filter,
  });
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
  $Res call({Object? debounce = null, Object? filter = freezed}) {
    return _then(
      LinkPreviewConfig(
        debounce: null == debounce
            ? _self.debounce
            : debounce // ignore: cast_nullable_to_non_nullable
                  as Duration,
        filter: freezed == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as bool Function(LinkPreviewFilterDetails)?,
      ),
    );
  }
}
