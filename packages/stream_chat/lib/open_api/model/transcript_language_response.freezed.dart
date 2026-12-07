// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript_language_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranscriptLanguageResponse {
  String get code;

  /// Create a copy of TranscriptLanguageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TranscriptLanguageResponseCopyWith<TranscriptLanguageResponse> get copyWith =>
      _$TranscriptLanguageResponseCopyWithImpl<TranscriptLanguageResponse>(
        this as TranscriptLanguageResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TranscriptLanguageResponse &&
            (identical(other.code, code) || other.code == code));
  }

  @override
  int get hashCode => Object.hash(runtimeType, code);

  @override
  String toString() {
    return 'TranscriptLanguageResponse(code: $code)';
  }
}

/// @nodoc
abstract mixin class $TranscriptLanguageResponseCopyWith<$Res> {
  factory $TranscriptLanguageResponseCopyWith(
    TranscriptLanguageResponse value,
    $Res Function(TranscriptLanguageResponse) _then,
  ) = _$TranscriptLanguageResponseCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$TranscriptLanguageResponseCopyWithImpl<$Res> implements $TranscriptLanguageResponseCopyWith<$Res> {
  _$TranscriptLanguageResponseCopyWithImpl(this._self, this._then);

  final TranscriptLanguageResponse _self;
  final $Res Function(TranscriptLanguageResponse) _then;

  /// Create a copy of TranscriptLanguageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      TranscriptLanguageResponse(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
