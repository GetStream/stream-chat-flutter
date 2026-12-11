// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'filter_config_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FilterConfigResponse {
  List<String>? get aiImageLabels;
  List<String>? get aiImageOcrLabels;
  Map<String, List<String>>? get aiImageTaxonomy;
  List<String>? get aiTextLabels;
  List<String>? get configKeys;
  List<String>? get filterableCustomKeys;
  List<String> get llmLabels;
  List<String>? get ruleNames;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is FilterConfigResponse &&
            const DeepCollectionEquality().equals(
              other.aiImageLabels,
              aiImageLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.aiImageOcrLabels,
              aiImageOcrLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.aiImageTaxonomy,
              aiImageTaxonomy,
            ) &&
            const DeepCollectionEquality().equals(
              other.aiTextLabels,
              aiTextLabels,
            ) &&
            const DeepCollectionEquality().equals(
              other.configKeys,
              configKeys,
            ) &&
            const DeepCollectionEquality().equals(
              other.filterableCustomKeys,
              filterableCustomKeys,
            ) &&
            const DeepCollectionEquality().equals(other.llmLabels, llmLabels) &&
            const DeepCollectionEquality().equals(other.ruleNames, ruleNames));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(aiImageLabels),
    const DeepCollectionEquality().hash(aiImageOcrLabels),
    const DeepCollectionEquality().hash(aiImageTaxonomy),
    const DeepCollectionEquality().hash(aiTextLabels),
    const DeepCollectionEquality().hash(configKeys),
    const DeepCollectionEquality().hash(filterableCustomKeys),
    const DeepCollectionEquality().hash(llmLabels),
    const DeepCollectionEquality().hash(ruleNames),
  );

  @override
  String toString() {
    return 'FilterConfigResponse(aiImageLabels: $aiImageLabels, aiImageOcrLabels: $aiImageOcrLabels, aiImageTaxonomy: $aiImageTaxonomy, aiTextLabels: $aiTextLabels, configKeys: $configKeys, filterableCustomKeys: $filterableCustomKeys, llmLabels: $llmLabels, ruleNames: $ruleNames)';
  }
}
