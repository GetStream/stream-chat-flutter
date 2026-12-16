// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'search_all_users_section.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SearchAllUsersSection _$SearchAllUsersSectionFromJson(
  Map<String, dynamic> json,
) => SearchAllUsersSection(
  error: json['error'] == null ? null : SearchAllSectionError.fromJson(json['error'] as Map<String, dynamic>),
  next: json['next'] as String?,
  users: (json['users'] as List<dynamic>?)?.map((e) => FullUserResponse.fromJson(e as Map<String, dynamic>)).toList(),
  warning: json['warning'] == null ? null : SearchAllWarning.fromJson(json['warning'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SearchAllUsersSectionToJson(
  SearchAllUsersSection instance,
) => <String, dynamic>{
  'error': ?instance.error?.toJson(),
  'next': ?instance.next,
  'users': ?instance.users?.map((e) => e.toJson()).toList(),
  'warning': ?instance.warning?.toJson(),
};
