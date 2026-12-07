// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attachment_transcript.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttachmentTranscript _$AttachmentTranscriptFromJson(
  Map<String, dynamic> json,
) => AttachmentTranscript(
  status: AttachmentTranscript._statusReadValue(json, 'status') as TranscriptStatus,
  text: json['text'] as String?,
  languages:
      (json['languages'] as List<dynamic>?)
          ?.map((e) => TranscriptLanguage.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  error: json['error'] as TranscriptError?,
);

Map<String, dynamic> _$AttachmentTranscriptToJson(
  AttachmentTranscript instance,
) => <String, dynamic>{
  'status': instance.status,
  'text': ?instance.text,
  'languages': instance.languages.map((e) => e.toJson()).toList(),
  'error': ?instance.error,
};

TranscriptLanguage _$TranscriptLanguageFromJson(Map<String, dynamic> json) =>
    TranscriptLanguage(code: json['code'] as String);

Map<String, dynamic> _$TranscriptLanguageToJson(TranscriptLanguage instance) => <String, dynamic>{
  'code': instance.code,
};
