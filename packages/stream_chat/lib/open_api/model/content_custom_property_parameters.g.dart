// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'content_custom_property_parameters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ContentCustomPropertyParameters _$ContentCustomPropertyParametersFromJson(
  Map<String, dynamic> json,
) => ContentCustomPropertyParameters(
  expectedValue: json['expected_value'],
  operator: json['operator'] as String?,
  propertyKey: json['property_key'] as String?,
);

Map<String, dynamic> _$ContentCustomPropertyParametersToJson(
  ContentCustomPropertyParameters instance,
) => <String, dynamic>{
  'expected_value': ?instance.expectedValue,
  'operator': ?instance.operator,
  'property_key': ?instance.propertyKey,
};
