// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'detect_member_languages_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DetectMemberLanguagesConfig _$DetectMemberLanguagesConfigFromJson(
  Map<String, dynamic> json,
) => DetectMemberLanguagesConfig(
  maxLanguages: (json['max_languages'] as num?)?.toInt(),
  minMemberShare: (json['min_member_share'] as num?)?.toInt(),
);

Map<String, dynamic> _$DetectMemberLanguagesConfigToJson(
  DetectMemberLanguagesConfig instance,
) => <String, dynamic>{
  'max_languages': ?instance.maxLanguages,
  'min_member_share': ?instance.minMemberShare,
};
