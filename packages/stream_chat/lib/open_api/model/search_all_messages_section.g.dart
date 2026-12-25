// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_messages_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllMessagesSection _$SearchAllMessagesSectionFromJson(
  Map<String, dynamic> json,
) => SearchAllMessagesSection(
  error: json['error'] == null ? null : SearchAllSectionError.fromJson(json['error'] as Map<String, dynamic>),
  next: json['next'] as String?,
  results: (json['results'] as List<dynamic>?)?.map((e) => SearchResult.fromJson(e as Map<String, dynamic>)).toList(),
  resultsWarning: json['results_warning'] == null
      ? null
      : SearchWarning.fromJson(json['results_warning'] as Map<String, dynamic>),
  warning: json['warning'] == null ? null : SearchAllWarning.fromJson(json['warning'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SearchAllMessagesSectionToJson(
  SearchAllMessagesSection instance,
) => <String, dynamic>{
  'error': ?instance.error?.toJson(),
  'next': ?instance.next,
  'results': ?instance.results?.map((e) => e.toJson()).toList(),
  'results_warning': ?instance.resultsWarning?.toJson(),
  'warning': ?instance.warning?.toJson(),
};
