// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_transcript_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentTranscriptResponse _$AttachmentTranscriptResponseFromJson(
  Map<String, dynamic> json,
) => AttachmentTranscriptResponse(
  error: json['error'] as String?,
  languages: (json['languages'] as List<dynamic>?)
      ?.map(
        (e) => TranscriptLanguageResponse.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  status: json['status'] as String?,
  text: json['text'] as String?,
);

Map<String, dynamic> _$AttachmentTranscriptResponseToJson(
  AttachmentTranscriptResponse instance,
) => <String, dynamic>{
  'error': ?instance.error,
  'languages': ?instance.languages?.map((e) => e.toJson()).toList(),
  'status': ?instance.status,
  'text': ?instance.text,
};
