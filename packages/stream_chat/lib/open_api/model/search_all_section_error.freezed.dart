// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_all_section_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$SearchAllSectionError {
  SearchAllSectionErrorCode get code;
  String get message;

  /// Create a copy of SearchAllSectionError
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $SearchAllSectionErrorCopyWith<SearchAllSectionError> get copyWith =>
      _$SearchAllSectionErrorCopyWithImpl<SearchAllSectionError>(
        this as SearchAllSectionError,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is SearchAllSectionError &&
            (identical(other.code, code) || other.code == code) &&
            (identical(other.message, message) || other.message == message));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code, message);

  @override
  String toString() {
    return 'SearchAllSectionError(code: $code, message: $message)';
  }
}

/// @nodoc
abstract mixin class $SearchAllSectionErrorCopyWith<$Res> {
  factory $SearchAllSectionErrorCopyWith(
    SearchAllSectionError value,
    $Res Function(SearchAllSectionError) _then,
  ) = _$SearchAllSectionErrorCopyWithImpl;
  @useResult
  $Res call({SearchAllSectionErrorCode code, String message});
}

/// @nodoc
class _$SearchAllSectionErrorCopyWithImpl<$Res> implements $SearchAllSectionErrorCopyWith<$Res> {
  _$SearchAllSectionErrorCopyWithImpl(this._self, this._then);

  final SearchAllSectionError _self;
  final $Res Function(SearchAllSectionError) _then;

  /// Create a copy of SearchAllSectionError
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null, Object? message = null}) {
    return _then(
      SearchAllSectionError(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as SearchAllSectionErrorCode,
        message: null == message
            ? _self.message
            : message // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
