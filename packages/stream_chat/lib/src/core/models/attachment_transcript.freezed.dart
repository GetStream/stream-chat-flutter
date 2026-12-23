// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'attachment_transcript.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttachmentTranscript {
  /// Create a copy of AttachmentTranscript
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttachmentTranscriptCopyWith<AttachmentTranscript> get copyWith =>
      _$AttachmentTranscriptCopyWithImpl<AttachmentTranscript>(
        this as AttachmentTranscript,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as AttachmentTranscript;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttachmentTranscript &&
            (identical(other.status, _this.status) || other.status == _this.status) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            const DeepCollectionEquality().equals(
              other.languages,
              _this.languages,
            ) &&
            (identical(other.error, _this.error) || other.error == _this.error));
  }

  @override
  int get hashCode {
    final _this = this as AttachmentTranscript;
    return Object.hash(
      runtimeType,
      _this.status,
      _this.text,
      const DeepCollectionEquality().hash(_this.languages),
      _this.error,
    );
  }

  @override
  String toString() {
    final _this = this as AttachmentTranscript;
    return 'AttachmentTranscript(status: ${_this.status}, text: ${_this.text}, languages: ${_this.languages}, error: ${_this.error})';
  }
}

/// @nodoc
abstract mixin class $AttachmentTranscriptCopyWith<$Res> {
  factory $AttachmentTranscriptCopyWith(
    AttachmentTranscript value,
    $Res Function(AttachmentTranscript) _then,
  ) = _$AttachmentTranscriptCopyWithImpl;
  @useResult
  $Res call({
    TranscriptStatus status,
    String? text,
    List<TranscriptLanguage> languages,
    TranscriptError? error,
  });
}

/// @nodoc
class _$AttachmentTranscriptCopyWithImpl<$Res> implements $AttachmentTranscriptCopyWith<$Res> {
  _$AttachmentTranscriptCopyWithImpl(this._self, this._then);

  final AttachmentTranscript _self;
  final $Res Function(AttachmentTranscript) _then;

  /// Create a copy of AttachmentTranscript
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? status = null,
    Object? text = freezed,
    Object? languages = null,
    Object? error = freezed,
  }) {
    return _then(
      AttachmentTranscript(
        status: null == status
            ? _self.status
            : status // ignore: cast_nullable_to_non_nullable
                  as TranscriptStatus,
        text: freezed == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String?,
        languages: null == languages
            ? _self.languages
            : languages // ignore: cast_nullable_to_non_nullable
                  as List<TranscriptLanguage>,
        error: freezed == error
            ? _self.error
            : error // ignore: cast_nullable_to_non_nullable
                  as TranscriptError?,
      ),
    );
  }
}

/// @nodoc
mixin _$TranscriptLanguage {
  /// Create a copy of TranscriptLanguage
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $TranscriptLanguageCopyWith<TranscriptLanguage> get copyWith => _$TranscriptLanguageCopyWithImpl<TranscriptLanguage>(
    this as TranscriptLanguage,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as TranscriptLanguage;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is TranscriptLanguage &&
            (identical(other.code, _this.code) || other.code == _this.code));
  }

  @override
  int get hashCode {
    final _this = this as TranscriptLanguage;
    return Object.hash(runtimeType, _this.code);
  }

  @override
  String toString() {
    final _this = this as TranscriptLanguage;
    return 'TranscriptLanguage(code: ${_this.code})';
  }
}

/// @nodoc
abstract mixin class $TranscriptLanguageCopyWith<$Res> {
  factory $TranscriptLanguageCopyWith(
    TranscriptLanguage value,
    $Res Function(TranscriptLanguage) _then,
  ) = _$TranscriptLanguageCopyWithImpl;
  @useResult
  $Res call({String code});
}

/// @nodoc
class _$TranscriptLanguageCopyWithImpl<$Res> implements $TranscriptLanguageCopyWith<$Res> {
  _$TranscriptLanguageCopyWithImpl(this._self, this._then);

  final TranscriptLanguage _self;
  final $Res Function(TranscriptLanguage) _then;

  /// Create a copy of TranscriptLanguage
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? code = null}) {
    return _then(
      TranscriptLanguage(
        code: null == code
            ? _self.code
            : code // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}
