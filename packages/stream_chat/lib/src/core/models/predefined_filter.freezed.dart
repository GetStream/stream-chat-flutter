// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'predefined_filter.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PredefinedFilter {
  /// Create a copy of PredefinedFilter
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $PredefinedFilterCopyWith<PredefinedFilter> get copyWith => _$PredefinedFilterCopyWithImpl<PredefinedFilter>(
    this as PredefinedFilter,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as PredefinedFilter;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is PredefinedFilter &&
            (identical(other.name, _this.name) || other.name == _this.name) &&
            (identical(other.filter, _this.filter) || other.filter == _this.filter) &&
            const DeepCollectionEquality().equals(other.sort, _this.sort));
  }

  @override
  int get hashCode {
    final _this = this as PredefinedFilter;
    return Object.hash(
      runtimeType,
      _this.name,
      _this.filter,
      const DeepCollectionEquality().hash(_this.sort),
    );
  }

  @override
  String toString() {
    final _this = this as PredefinedFilter;
    return 'PredefinedFilter(name: ${_this.name}, filter: ${_this.filter}, sort: ${_this.sort})';
  }
}

/// @nodoc
abstract mixin class $PredefinedFilterCopyWith<$Res> {
  factory $PredefinedFilterCopyWith(
    PredefinedFilter value,
    $Res Function(PredefinedFilter) _then,
  ) = _$PredefinedFilterCopyWithImpl;
  @useResult
  $Res call({String name, ChannelFilter filter, List<ChannelSort>? sort});
}

/// @nodoc
class _$PredefinedFilterCopyWithImpl<$Res> implements $PredefinedFilterCopyWith<$Res> {
  _$PredefinedFilterCopyWithImpl(this._self, this._then);

  final PredefinedFilter _self;
  final $Res Function(PredefinedFilter) _then;

  /// Create a copy of PredefinedFilter
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? filter = null,
    Object? sort = freezed,
  }) {
    return _then(
      PredefinedFilter(
        name: null == name
            ? _self.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        filter: null == filter
            ? _self.filter
            : filter // ignore: cast_nullable_to_non_nullable
                  as ChannelFilter,
        sort: freezed == sort
            ? _self.sort
            : sort // ignore: cast_nullable_to_non_nullable
                  as List<ChannelSort>?,
      ),
    );
  }
}
