// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_reviewed_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReviewedRequestPayload {
  int? get contentToMarkAsReviewedLimit;
  String? get decisionReason;
  bool? get disableMarkingContentAsReviewed;
  String? get reason;

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReviewedRequestPayload &&
            (identical(
                  other.contentToMarkAsReviewedLimit,
                  contentToMarkAsReviewedLimit,
                ) ||
                other.contentToMarkAsReviewedLimit == contentToMarkAsReviewedLimit) &&
            (identical(other.decisionReason, decisionReason) || other.decisionReason == decisionReason) &&
            (identical(
                  other.disableMarkingContentAsReviewed,
                  disableMarkingContentAsReviewed,
                ) ||
                other.disableMarkingContentAsReviewed == disableMarkingContentAsReviewed) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    contentToMarkAsReviewedLimit,
    decisionReason,
    disableMarkingContentAsReviewed,
    reason,
  );

  @override
  String toString() {
    return 'MarkReviewedRequestPayload(contentToMarkAsReviewedLimit: $contentToMarkAsReviewedLimit, decisionReason: $decisionReason, disableMarkingContentAsReviewed: $disableMarkingContentAsReviewed, reason: $reason)';
  }
}
