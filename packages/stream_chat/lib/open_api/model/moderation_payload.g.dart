// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'moderation_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ModerationPayload _$ModerationPayloadFromJson(
  Map<String, dynamic> json,
) => ModerationPayload(
  audios: (json['audios'] as List<dynamic>?)?.map((e) => e as String).toList(),
  countryCode: json['country_code'] as String?,
  countryCodes: (json['country_codes'] as List<dynamic>?)?.map((e) => e as String).toList(),
  custom: json['custom'] as Map<String, dynamic>?,
  imageIds: (json['image_ids'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  imageOrderedKeys: (json['image_ordered_keys'] as List<dynamic>?)?.map((e) => e as String).toList(),
  images: (json['images'] as List<dynamic>?)?.map((e) => e as String).toList(),
  otherMedia: (json['other_media'] as List<dynamic>?)?.map((e) => e as String).toList(),
  textIds: (json['text_ids'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  textOrderedKeys: (json['text_ordered_keys'] as List<dynamic>?)?.map((e) => e as String).toList(),
  texts: (json['texts'] as List<dynamic>?)?.map((e) => e as String).toList(),
  videos: (json['videos'] as List<dynamic>?)?.map((e) => e as String).toList(),
);

Map<String, dynamic> _$ModerationPayloadToJson(ModerationPayload instance) => <String, dynamic>{
  'audios': ?instance.audios,
  'country_code': ?instance.countryCode,
  'country_codes': ?instance.countryCodes,
  'custom': ?instance.custom,
  'image_ids': ?instance.imageIds,
  'image_ordered_keys': ?instance.imageOrderedKeys,
  'images': ?instance.images,
  'other_media': ?instance.otherMedia,
  'text_ids': ?instance.textIds,
  'text_ordered_keys': ?instance.textOrderedKeys,
  'texts': ?instance.texts,
  'videos': ?instance.videos,
};
