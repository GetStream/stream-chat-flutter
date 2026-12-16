// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'keyframe_config_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

KeyframeConfigRequest _$KeyframeConfigRequestFromJson(
  Map<String, dynamic> json,
) => KeyframeConfigRequest(
  earlyStop: json['early_stop'] as bool?,
  framesPerSecond: (json['frames_per_second'] as num?)?.toDouble(),
  strategy: json['strategy'] as KeyframeConfigRequestStrategy?,
);

Map<String, dynamic> _$KeyframeConfigRequestToJson(
  KeyframeConfigRequest instance,
) => <String, dynamic>{
  'early_stop': ?instance.earlyStop,
  'frames_per_second': ?instance.framesPerSecond,
  'strategy': ?instance.strategy,
};
