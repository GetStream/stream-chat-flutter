// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'restore_action_request_payload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

RestoreActionRequestPayload _$RestoreActionRequestPayloadFromJson(
  Map<String, dynamic> json,
) => RestoreActionRequestPayload(
  decisionReason: json['decision_reason'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$RestoreActionRequestPayloadToJson(
  RestoreActionRequestPayload instance,
) => <String, dynamic>{
  'decision_reason': ?instance.decisionReason,
  'reason': ?instance.reason,
};
