// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'velocity_filter_config_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VelocityFilterConfigRule {
  VelocityFilterConfigRuleAction get action;
  int get banDuration;
  VelocityFilterConfigRuleCascadingAction get cascadingAction;
  int get cascadingThreshold;
  bool get checkMessageContext;
  int get fastSpamThreshold;
  int get fastSpamTtl;
  bool get ipBan;
  int get probationPeriod;
  bool get shadowBan;
  int? get slowSpamBanDuration;
  int get slowSpamThreshold;
  int get slowSpamTtl;
  bool get urlOnly;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is VelocityFilterConfigRule &&
            (identical(other.action, action) || other.action == action) &&
            (identical(other.banDuration, banDuration) || other.banDuration == banDuration) &&
            (identical(other.cascadingAction, cascadingAction) || other.cascadingAction == cascadingAction) &&
            (identical(other.cascadingThreshold, cascadingThreshold) ||
                other.cascadingThreshold == cascadingThreshold) &&
            (identical(other.checkMessageContext, checkMessageContext) ||
                other.checkMessageContext == checkMessageContext) &&
            (identical(other.fastSpamThreshold, fastSpamThreshold) || other.fastSpamThreshold == fastSpamThreshold) &&
            (identical(other.fastSpamTtl, fastSpamTtl) || other.fastSpamTtl == fastSpamTtl) &&
            (identical(other.ipBan, ipBan) || other.ipBan == ipBan) &&
            (identical(other.probationPeriod, probationPeriod) || other.probationPeriod == probationPeriod) &&
            (identical(other.shadowBan, shadowBan) || other.shadowBan == shadowBan) &&
            (identical(other.slowSpamBanDuration, slowSpamBanDuration) ||
                other.slowSpamBanDuration == slowSpamBanDuration) &&
            (identical(other.slowSpamThreshold, slowSpamThreshold) || other.slowSpamThreshold == slowSpamThreshold) &&
            (identical(other.slowSpamTtl, slowSpamTtl) || other.slowSpamTtl == slowSpamTtl) &&
            (identical(other.urlOnly, urlOnly) || other.urlOnly == urlOnly));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    action,
    banDuration,
    cascadingAction,
    cascadingThreshold,
    checkMessageContext,
    fastSpamThreshold,
    fastSpamTtl,
    ipBan,
    probationPeriod,
    shadowBan,
    slowSpamBanDuration,
    slowSpamThreshold,
    slowSpamTtl,
    urlOnly,
  );

  @override
  String toString() {
    return 'VelocityFilterConfigRule(action: $action, banDuration: $banDuration, cascadingAction: $cascadingAction, cascadingThreshold: $cascadingThreshold, checkMessageContext: $checkMessageContext, fastSpamThreshold: $fastSpamThreshold, fastSpamTtl: $fastSpamTtl, ipBan: $ipBan, probationPeriod: $probationPeriod, shadowBan: $shadowBan, slowSpamBanDuration: $slowSpamBanDuration, slowSpamThreshold: $slowSpamThreshold, slowSpamTtl: $slowSpamTtl, urlOnly: $urlOnly)';
  }
}
