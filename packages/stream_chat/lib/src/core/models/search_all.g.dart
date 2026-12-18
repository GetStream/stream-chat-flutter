// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllSection<T> _$SearchAllSectionFromJson<T>(
  Map<String, dynamic> json,
  T Function(Object? json) fromJsonT,
) => SearchAllSection<T>(
  items: (SearchAllSection._readItems(json, 'items') as List<dynamic>?)?.map(fromJsonT).toList() ?? const [],
  next: json['next'] as String?,
  error: json['error'] == null ? null : SearchAllSectionError.fromJson(json['error'] as Map<String, dynamic>),
  isCursorRejected: SearchAllSection._readIsCursorRejected(json, 'is_cursor_rejected') as bool? ?? false,
);

SearchAllSectionError _$SearchAllSectionErrorFromJson(
  Map<String, dynamic> json,
) => SearchAllSectionError(
  code: json['code'] as SearchAllErrorCode? ?? SearchAllErrorCode.internalError,
  message: json['message'] as String? ?? '',
);
