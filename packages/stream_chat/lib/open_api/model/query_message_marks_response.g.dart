// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_message_marks_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryMessageMarksResponse _$QueryMessageMarksResponseFromJson(
  Map<String, dynamic> json,
) => QueryMessageMarksResponse(
  duration: json['duration'] as String,
  marks: (json['marks'] as List<dynamic>)
      .map(
        (e) => MessageMarkWithUserResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  next: json['next'] as String?,
);

Map<String, dynamic> _$QueryMessageMarksResponseToJson(
  QueryMessageMarksResponse instance,
) => <String, dynamic>{
  'duration': instance.duration,
  'marks': instance.marks.map((e) => e.toJson()).toList(),
  'next': ?instance.next,
};
