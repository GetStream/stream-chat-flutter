// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_message_marks_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryMessageMarksRequest _$QueryMessageMarksRequestFromJson(
  Map<String, dynamic> json,
) => QueryMessageMarksRequest(
  filter: json['filter'] == null
      ? null
      : QueryMessageMarksFilter.fromJson(
          json['filter'] as Map<String, dynamic>,
        ),
  limit: (json['limit'] as num?)?.toInt(),
  next: json['next'] as String?,
);

Map<String, dynamic> _$QueryMessageMarksRequestToJson(
  QueryMessageMarksRequest instance,
) => <String, dynamic>{
  'filter': ?instance.filter?.toJson(),
  'limit': ?instance.limit,
  'next': ?instance.next,
};
