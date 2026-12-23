// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enriched_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnrichedActivity {
  @override
  bool operator ==(Object other) {
    final _this = this as EnrichedActivity;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EnrichedActivity &&
            (identical(other.actor, _this.actor) || other.actor == _this.actor) &&
            (identical(other.foreignId, _this.foreignId) || other.foreignId == _this.foreignId) &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              _this.latestReactions,
            ) &&
            (identical(other.object, _this.object) || other.object == _this.object) &&
            (identical(other.origin, _this.origin) || other.origin == _this.origin) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              _this.ownReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionCounts,
              _this.reactionCounts,
            ) &&
            (identical(other.score, _this.score) || other.score == _this.score) &&
            (identical(other.target, _this.target) || other.target == _this.target) &&
            (identical(other.time, _this.time) || other.time == _this.time) &&
            const DeepCollectionEquality().equals(other.to, _this.to) &&
            (identical(other.verb, _this.verb) || other.verb == _this.verb));
  }

  @override
  int get hashCode {
    final _this = this as EnrichedActivity;
    return Object.hash(
      runtimeType,
      _this.actor,
      _this.foreignId,
      _this.id,
      const DeepCollectionEquality().hash(_this.latestReactions),
      _this.object,
      _this.origin,
      const DeepCollectionEquality().hash(_this.ownReactions),
      const DeepCollectionEquality().hash(_this.reactionCounts),
      _this.score,
      _this.target,
      _this.time,
      const DeepCollectionEquality().hash(_this.to),
      _this.verb,
    );
  }

  @override
  String toString() {
    final _this = this as EnrichedActivity;
    return 'EnrichedActivity(actor: ${_this.actor}, foreignId: ${_this.foreignId}, id: ${_this.id}, latestReactions: ${_this.latestReactions}, object: ${_this.object}, origin: ${_this.origin}, ownReactions: ${_this.ownReactions}, reactionCounts: ${_this.reactionCounts}, score: ${_this.score}, target: ${_this.target}, time: ${_this.time}, to: ${_this.to}, verb: ${_this.verb})';
  }
}
