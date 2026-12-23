// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'responses.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ErrorResponse _$ErrorResponseFromJson(Map<String, dynamic> json) => ErrorResponse()
  ..duration = json['duration'] as String?
  ..code = (json['code'] as num?)?.toInt()
  ..message = json['message'] as String?
  ..statusCode = (json['StatusCode'] as num?)?.toInt()
  ..moreInfo = json['more_info'] as String?;

Map<String, dynamic> _$ErrorResponseToJson(ErrorResponse instance) => <String, dynamic>{
  'duration': instance.duration,
  'code': instance.code,
  'message': instance.message,
  'StatusCode': instance.statusCode,
  'more_info': instance.moreInfo,
};

EmptyResponse _$EmptyResponseFromJson(Map<String, dynamic> json) =>
    EmptyResponse()..duration = json['duration'] as String?;

UpsertPushPreferencesResponse _$UpsertPushPreferencesResponseFromJson(
  Map<String, dynamic> json,
) => UpsertPushPreferencesResponse()
  ..duration = json['duration'] as String?
  ..userPreferences = _userPreferencesFromJson(
    json['user_preferences'] as Map<String, dynamic>?,
  )
  ..userChannelPreferences =
      (json['user_channel_preferences'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(
          k,
          (e as Map<String, dynamic>).map(
            (k, e) => MapEntry(
              k,
              ChannelPushPreference.fromJson(e as Map<String, dynamic>),
            ),
          ),
        ),
      ) ??
      {};
