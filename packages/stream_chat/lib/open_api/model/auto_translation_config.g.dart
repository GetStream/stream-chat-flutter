// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auto_translation_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AutoTranslationConfig _$AutoTranslationConfigFromJson(
  Map<String, dynamic> json,
) => AutoTranslationConfig(
  detectMemberLanguages: json['detect_member_languages'] == null
      ? null
      : DetectMemberLanguagesConfig.fromJson(
          json['detect_member_languages'] as Map<String, dynamic>,
        ),
);

Map<String, dynamic> _$AutoTranslationConfigToJson(
  AutoTranslationConfig instance,
) => <String, dynamic>{
  'detect_member_languages': ?instance.detectMemberLanguages?.toJson(),
};
