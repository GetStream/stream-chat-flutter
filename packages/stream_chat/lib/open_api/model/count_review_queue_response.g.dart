// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'count_review_queue_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CountReviewQueueResponse _$CountReviewQueueResponseFromJson(
  Map<String, dynamic> json,
) => CountReviewQueueResponse(
  capped: json['capped'] as bool,
  computedAt: _$JsonConverterFromJson<Object, DateTime>(
    json['computed_at'],
    const StreamDateTimeConverter().fromJson,
  ),
  duration: json['duration'] as String,
  pending: json['pending'] as bool,
  total: (json['total'] as num).toInt(),
);

Map<String, dynamic> _$CountReviewQueueResponseToJson(
  CountReviewQueueResponse instance,
) => <String, dynamic>{
  'capped': instance.capped,
  'computed_at': ?_$JsonConverterToJson<Object, DateTime>(
    instance.computedAt,
    const StreamDateTimeConverter().toJson,
  ),
  'duration': instance.duration,
  'pending': instance.pending,
  'total': instance.total,
};

Value? _$JsonConverterFromJson<Json, Value>(
  Object? json,
  Value? Function(Json json) fromJson,
) => json == null ? null : fromJson(json as Json);

Json? _$JsonConverterToJson<Json, Value>(
  Value? value,
  Json? Function(Value value) toJson,
) => value == null ? null : toJson(value);
