// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_draft_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CreateDraftResponse {
  /// Create a copy of CreateDraftResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $CreateDraftResponseCopyWith<CreateDraftResponse> get copyWith =>
      _$CreateDraftResponseCopyWithImpl<CreateDraftResponse>(
        this as CreateDraftResponse,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as CreateDraftResponse;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is CreateDraftResponse &&
            (identical(other.duration, _this.duration) || other.duration == _this.duration) &&
            (identical(other.draft, _this.draft) || other.draft == _this.draft));
  }

  @override
  int get hashCode {
    final _this = this as CreateDraftResponse;
    return Object.hash(runtimeType, _this.duration, _this.draft);
  }

  @override
  String toString() {
    final _this = this as CreateDraftResponse;
    return 'CreateDraftResponse(duration: ${_this.duration}, draft: ${_this.draft})';
  }
}

/// @nodoc
abstract mixin class $CreateDraftResponseCopyWith<$Res> {
  factory $CreateDraftResponseCopyWith(
    CreateDraftResponse value,
    $Res Function(CreateDraftResponse) _then,
  ) = _$CreateDraftResponseCopyWithImpl;
  @useResult
  $Res call({String duration, Draft draft});

  $DraftCopyWith<$Res> get draft;
}

/// @nodoc
class _$CreateDraftResponseCopyWithImpl<$Res> implements $CreateDraftResponseCopyWith<$Res> {
  _$CreateDraftResponseCopyWithImpl(this._self, this._then);

  final CreateDraftResponse _self;
  final $Res Function(CreateDraftResponse) _then;

  /// Create a copy of CreateDraftResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? duration = null, Object? draft = null}) {
    return _then(
      CreateDraftResponse(
        duration: null == duration
            ? _self.duration
            : duration // ignore: cast_nullable_to_non_nullable
                  as String,
        draft: null == draft
            ? _self.draft
            : draft // ignore: cast_nullable_to_non_nullable
                  as Draft,
      ),
    );
  }

  /// Create a copy of CreateDraftResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $DraftCopyWith<$Res> get draft {
    return $DraftCopyWith<$Res>(_self.draft, (value) {
      return _then(_self.copyWith(draft: value));
    });
  }
}
