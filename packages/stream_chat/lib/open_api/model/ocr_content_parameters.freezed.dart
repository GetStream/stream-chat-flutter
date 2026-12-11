// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'ocr_content_parameters.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$OCRContentParameters {
  List<String>? get harmLabels;
  String? get labelOperator;
  List<String>? get severities;
  String? get severity;

  /// Create a copy of OCRContentParameters
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $OCRContentParametersCopyWith<OCRContentParameters> get copyWith =>
      _$OCRContentParametersCopyWithImpl<OCRContentParameters>(
        this as OCRContentParameters,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is OCRContentParameters &&
            const DeepCollectionEquality().equals(
              other.harmLabels,
              harmLabels,
            ) &&
            (identical(other.labelOperator, labelOperator) || other.labelOperator == labelOperator) &&
            const DeepCollectionEquality().equals(
              other.severities,
              severities,
            ) &&
            (identical(other.severity, severity) || other.severity == severity));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(harmLabels),
    labelOperator,
    const DeepCollectionEquality().hash(severities),
    severity,
  );

  @override
  String toString() {
    return 'OCRContentParameters(harmLabels: $harmLabels, labelOperator: $labelOperator, severities: $severities, severity: $severity)';
  }
}

/// @nodoc
abstract mixin class $OCRContentParametersCopyWith<$Res> {
  factory $OCRContentParametersCopyWith(
    OCRContentParameters value,
    $Res Function(OCRContentParameters) _then,
  ) = _$OCRContentParametersCopyWithImpl;
  @useResult
  $Res call({
    List<String>? harmLabels,
    String? labelOperator,
    List<String>? severities,
    String? severity,
  });
}

/// @nodoc
class _$OCRContentParametersCopyWithImpl<$Res> implements $OCRContentParametersCopyWith<$Res> {
  _$OCRContentParametersCopyWithImpl(this._self, this._then);

  final OCRContentParameters _self;
  final $Res Function(OCRContentParameters) _then;

  /// Create a copy of OCRContentParameters
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? harmLabels = freezed,
    Object? labelOperator = freezed,
    Object? severities = freezed,
    Object? severity = freezed,
  }) {
    return _then(
      OCRContentParameters(
        harmLabels: freezed == harmLabels
            ? _self.harmLabels
            : harmLabels // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        labelOperator: freezed == labelOperator
            ? _self.labelOperator
            : labelOperator // ignore: cast_nullable_to_non_nullable
                  as String?,
        severities: freezed == severities
            ? _self.severities
            : severities // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        severity: freezed == severity
            ? _self.severity
            : severity // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}
