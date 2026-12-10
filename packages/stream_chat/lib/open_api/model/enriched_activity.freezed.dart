// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'enriched_activity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$EnrichedActivity {
  Data? get actor;
  String? get foreignId;
  String? get id;
  Map<String, List<EnrichedReaction>>? get latestReactions;
  Data? get object;
  Data? get origin;
  Map<String, List<EnrichedReaction>>? get ownReactions;
  Map<String, int>? get reactionCounts;
  double? get score;
  Data? get target;
  String? get time;
  List<String>? get to;
  String? get verb;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EnrichedActivity &&
            (identical(other.actor, actor) || other.actor == actor) &&
            (identical(other.foreignId, foreignId) || other.foreignId == foreignId) &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(
              other.latestReactions,
              latestReactions,
            ) &&
            (identical(other.object, object) || other.object == object) &&
            (identical(other.origin, origin) || other.origin == origin) &&
            const DeepCollectionEquality().equals(
              other.ownReactions,
              ownReactions,
            ) &&
            const DeepCollectionEquality().equals(
              other.reactionCounts,
              reactionCounts,
            ) &&
            (identical(other.score, score) || other.score == score) &&
            (identical(other.target, target) || other.target == target) &&
            (identical(other.time, time) || other.time == time) &&
            const DeepCollectionEquality().equals(other.to, to) &&
            (identical(other.verb, verb) || other.verb == verb));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    actor,
    foreignId,
    id,
    const DeepCollectionEquality().hash(latestReactions),
    object,
    origin,
    const DeepCollectionEquality().hash(ownReactions),
    const DeepCollectionEquality().hash(reactionCounts),
    score,
    target,
    time,
    const DeepCollectionEquality().hash(to),
    verb,
  );

  @override
  String toString() {
    return 'EnrichedActivity(actor: $actor, foreignId: $foreignId, id: $id, latestReactions: $latestReactions, object: $object, origin: $origin, ownReactions: $ownReactions, reactionCounts: $reactionCounts, score: $score, target: $target, time: $time, to: $to, verb: $verb)';
  }
}
