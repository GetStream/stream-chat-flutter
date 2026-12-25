// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keyframe_config_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KeyframeConfigResponse _$KeyframeConfigResponseFromJson(
  Map<String, dynamic> json,
) => KeyframeConfigResponse(
  earlyStop: json['early_stop'] as bool?,
  framesPerSecond: (json['frames_per_second'] as num?)?.toDouble(),
  strategy: json['strategy'] as KeyframeConfigResponseStrategy?,
);

Map<String, dynamic> _$KeyframeConfigResponseToJson(
  KeyframeConfigResponse instance,
) => <String, dynamic>{
  'early_stop': ?instance.earlyStop,
  'frames_per_second': ?instance.framesPerSecond,
  'strategy': ?instance.strategy,
};
