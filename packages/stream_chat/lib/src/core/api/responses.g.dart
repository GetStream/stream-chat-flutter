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
