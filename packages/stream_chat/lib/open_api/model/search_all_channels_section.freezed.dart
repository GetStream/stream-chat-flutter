// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_channels_section.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllChannelsSection {
  List<ChannelStateResponseFields>? get channels;
  SearchAllSectionError? get error;
  String? get next;
  SearchAllWarning? get warning;

  /// Create a copy of SearchAllChannelsSection
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllChannelsSectionCopyWith<SearchAllChannelsSection> get copyWith =>
      _$SearchAllChannelsSectionCopyWithImpl<SearchAllChannelsSection>(
        this as SearchAllChannelsSection,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllChannelsSection &&
            const DeepCollectionEquality().equals(other.channels, channels) &&
            (identical(other.error, error) || other.error == error) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.warning, warning) || other.warning == warning));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(channels),
    error,
    next,
    warning,
  );

  @override
  String toString() {
    return 'SearchAllChannelsSection(channels: $channels, error: $error, next: $next, warning: $warning)';
  }
}

/// @nodoc
abstract mixin class $SearchAllChannelsSectionCopyWith<$Res> {
  factory $SearchAllChannelsSectionCopyWith(
    SearchAllChannelsSection value,
    $Res Function(SearchAllChannelsSection) _then,
  ) = _$SearchAllChannelsSectionCopyWithImpl;
  @useResult
  $Res call({
    List<ChannelStateResponseFields>? channels,
    SearchAllSectionError? error,
    String? next,
    SearchAllWarning? warning,
  });
}

/// @nodoc
class _$SearchAllChannelsSectionCopyWithImpl<$Res> implements $SearchAllChannelsSectionCopyWith<$Res> {
  _$SearchAllChannelsSectionCopyWithImpl(this._self, this._then);

  final SearchAllChannelsSection _self;
  final $Res Function(SearchAllChannelsSection) _then;

  /// Create a copy of SearchAllChannelsSection
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? channels = freezed,
    Object? error = freezed,
    Object? next = freezed,
    Object? warning = freezed,
  }) {
    return _then(
      SearchAllChannelsSection(
        channels: freezed == channels
            ? _self.channels
            : channels // ignore: cast_nullable_to_non_nullable
                  as List<ChannelStateResponseFields>?,
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as SearchAllSectionError?,
        next: freezed == next
            ? _self.next
            : next // ignore: cast_nullable_to_non_nullable
                  as String?,
        warning: freezed == warning
            ? _self.warning
            : warning // ignore: cast_nullable_to_non_nullable
                  as SearchAllWarning?,
      ),
    );
  }
}
