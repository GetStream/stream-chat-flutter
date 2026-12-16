// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_custom_property_parameters.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserCustomPropertyParameters _$UserCustomPropertyParametersFromJson(
  Map<String, dynamic> json,
) => UserCustomPropertyParameters(
  expectedValue: json['expected_value'],
  operator: json['operator'] as String?,
  propertyKey: json['property_key'] as String?,
);

Map<String, dynamic> _$UserCustomPropertyParametersToJson(
  UserCustomPropertyParameters instance,
) => <String, dynamic>{
  'expected_value': ?instance.expectedValue,
  'operator': ?instance.operator,
  'property_key': ?instance.propertyKey,
};
