// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_warning.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllWarning {
  SearchAllWarningCode get code;

  /// Create a copy of SearchAllWarning
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllWarningCopyWith<SearchAllWarning> get copyWith => _$SearchAllWarningCopyWithImpl<SearchAllWarning>(
    this as SearchAllWarning,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllWarning &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'SearchAllWarning(code: $code)';
  }
}

/// @nodoc
abstract mixin class $SearchAllWarningCopyWith<$Res> {
  factory $SearchAllWarningCopyWith(
    SearchAllWarning value,
    $Res Function(SearchAllWarning) _then,
  ) = _$SearchAllWarningCopyWithImpl;
  @useResult
  $Res call({SearchAllWarningCode code});
}

/// @nodoc
class _$SearchAllWarningCopyWithImpl<$Res> implements $SearchAllWarningCopyWith<$Res> {
  _$SearchAllWarningCopyWithImpl(this._self, this._then);

  final SearchAllWarning _self;
  final $Res Function(SearchAllWarning) _then;

  /// Create a copy of SearchAllWarning
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      SearchAllWarning(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as SearchAllWarningCode,
      ),
    );
  }
}
