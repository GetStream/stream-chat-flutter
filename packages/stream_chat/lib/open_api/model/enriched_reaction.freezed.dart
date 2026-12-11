// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enriched_reaction.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnrichedReaction {
  @override
  bool operator ==(Object other) {
    final _this = this as EnrichedReaction;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EnrichedReaction &&
            (identical(other.activityId, _this.activityId) || other.activityId == _this.activityId) &&
            const DeepCollectionEquality().equals(
              other.childrenCounts,
              _this.childrenCounts,
            ) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            const DeepCollectionEquality().equals(other.data, _this.data) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.kind, _this.kind) || other.kind == _this.kind) &&
            const DeepCollectionEquality().equals(
              other.latestChildren,
              _this.latestChildren,
            ) &&
            const DeepCollectionEquality().equals(
              other.ownChildren,
              _this.ownChildren,
            ) &&
            (identical(other.parent, _this.parent) || other.parent == _this.parent) &&
            const DeepCollectionEquality().equals(
              other.targetFeeds,
              _this.targetFeeds,
            ) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.user, _this.user) || other.user == _this.user) &&
            (identical(other.userId, _this.userId) || other.userId == _this.userId));
  }

  @override
  int get hashCode {
    final _this = this as EnrichedReaction;
    return Object.hash(
      runtimeType,
      _this.activityId,
      const DeepCollectionEquality().hash(_this.childrenCounts),
      _this.createdAt,
      const DeepCollectionEquality().hash(_this.data),
      _this.id,
      _this.kind,
      const DeepCollectionEquality().hash(_this.latestChildren),
      const DeepCollectionEquality().hash(_this.ownChildren),
      _this.parent,
      const DeepCollectionEquality().hash(_this.targetFeeds),
      _this.updatedAt,
      _this.user,
      _this.userId,
    );
  }

  @override
  String toString() {
    final _this = this as EnrichedReaction;
    return 'EnrichedReaction(activityId: ${_this.activityId}, childrenCounts: ${_this.childrenCounts}, createdAt: ${_this.createdAt}, data: ${_this.data}, id: ${_this.id}, kind: ${_this.kind}, latestChildren: ${_this.latestChildren}, ownChildren: ${_this.ownChildren}, parent: ${_this.parent}, targetFeeds: ${_this.targetFeeds}, updatedAt: ${_this.updatedAt}, user: ${_this.user}, userId: ${_this.userId})';
  }
}
