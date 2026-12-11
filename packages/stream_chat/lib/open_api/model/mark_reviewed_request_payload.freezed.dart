// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mark_reviewed_request_payload.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MarkReviewedRequestPayload {
  @override
  bool operator ==(Object other) {
    final _this = this as MarkReviewedRequestPayload;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MarkReviewedRequestPayload &&
            (identical(
                  other.contentToMarkAsReviewedLimit,
                  _this.contentToMarkAsReviewedLimit,
                ) ||
                other.contentToMarkAsReviewedLimit == _this.contentToMarkAsReviewedLimit) &&
            (identical(other.decisionReason, _this.decisionReason) || other.decisionReason == _this.decisionReason) &&
            (identical(
                  other.disableMarkingContentAsReviewed,
                  _this.disableMarkingContentAsReviewed,
                ) ||
                other.disableMarkingContentAsReviewed == _this.disableMarkingContentAsReviewed) &&
            (identical(other.reason, _this.reason) || other.reason == _this.reason));
  }

  @override
  int get hashCode {
    final _this = this as MarkReviewedRequestPayload;
    return Object.hash(
      runtimeType,
      _this.contentToMarkAsReviewedLimit,
      _this.decisionReason,
      _this.disableMarkingContentAsReviewed,
      _this.reason,
    );
  }

  @override
  String toString() {
    final _this = this as MarkReviewedRequestPayload;
    return 'MarkReviewedRequestPayload(contentToMarkAsReviewedLimit: ${_this.contentToMarkAsReviewedLimit}, decisionReason: ${_this.decisionReason}, disableMarkingContentAsReviewed: ${_this.disableMarkingContentAsReviewed}, reason: ${_this.reason})';
  }
}
