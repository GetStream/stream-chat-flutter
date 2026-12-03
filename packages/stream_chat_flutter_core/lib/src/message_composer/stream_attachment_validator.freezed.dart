// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_attachment_validator.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AttachmentsResult {
  List<Attachment> get accepted;
  List<RejectedAttachment> get rejected;

  /// Create a copy of AttachmentsResult
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $AttachmentsResultCopyWith<AttachmentsResult> get copyWith => _$AttachmentsResultCopyWithImpl<AttachmentsResult>(
    this as AttachmentsResult,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is AttachmentsResult &&
            const DeepCollectionEquality().equals(other.accepted, accepted) &&
            const DeepCollectionEquality().equals(other.rejected, rejected));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(accepted),
    const DeepCollectionEquality().hash(rejected),
  );

  @override
  String toString() {
    return 'AttachmentsResult(accepted: $accepted, rejected: $rejected)';
  }
}

/// @nodoc
abstract mixin class $AttachmentsResultCopyWith<$Res> {
  factory $AttachmentsResultCopyWith(
    AttachmentsResult value,
    $Res Function(AttachmentsResult) _then,
  ) = _$AttachmentsResultCopyWithImpl;
  @useResult
  $Res call({List<Attachment> accepted, List<RejectedAttachment> rejected});
}

/// @nodoc
class _$AttachmentsResultCopyWithImpl<$Res> implements $AttachmentsResultCopyWith<$Res> {
  _$AttachmentsResultCopyWithImpl(this._self, this._then);

  final AttachmentsResult _self;
  final $Res Function(AttachmentsResult) _then;

  /// Create a copy of AttachmentsResult
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? accepted = null, Object? rejected = null}) {
    return _then(
      AttachmentsResult(
        accepted: null == accepted
            ? _self.accepted
            : accepted // ignore: cast_nullable_to_non_nullable
                  as List<Attachment>,
        rejected: null == rejected
            ? _self.rejected
            : rejected // ignore: cast_nullable_to_non_nullable
                  as List<RejectedAttachment>,
      ),
    );
  }
}

/// @nodoc
mixin _$StreamAttachmentFileValidationDetails {
  Attachment get attachment;
  int get alreadyAttached;

  /// Create a copy of StreamAttachmentFileValidationDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamAttachmentFileValidationDetailsCopyWith<StreamAttachmentFileValidationDetails> get copyWith =>
      _$StreamAttachmentFileValidationDetailsCopyWithImpl<StreamAttachmentFileValidationDetails>(
        this as StreamAttachmentFileValidationDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamAttachmentFileValidationDetails &&
            (identical(other.attachment, attachment) || other.attachment == attachment) &&
            (identical(other.alreadyAttached, alreadyAttached) || other.alreadyAttached == alreadyAttached));
  }

  @override
  int get hashCode => Object.hash(runtimeType, attachment, alreadyAttached);

  @override
  String toString() {
    return 'StreamAttachmentFileValidationDetails(attachment: $attachment, alreadyAttached: $alreadyAttached)';
  }
}

/// @nodoc
abstract mixin class $StreamAttachmentFileValidationDetailsCopyWith<$Res> {
  factory $StreamAttachmentFileValidationDetailsCopyWith(
    StreamAttachmentFileValidationDetails value,
    $Res Function(StreamAttachmentFileValidationDetails) _then,
  ) = _$StreamAttachmentFileValidationDetailsCopyWithImpl;
  @useResult
  $Res call({Attachment attachment, int alreadyAttached});
}

/// @nodoc
class _$StreamAttachmentFileValidationDetailsCopyWithImpl<$Res>
    implements $StreamAttachmentFileValidationDetailsCopyWith<$Res> {
  _$StreamAttachmentFileValidationDetailsCopyWithImpl(this._self, this._then);

  final StreamAttachmentFileValidationDetails _self;
  final $Res Function(StreamAttachmentFileValidationDetails) _then;

  /// Create a copy of StreamAttachmentFileValidationDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? attachment = null, Object? alreadyAttached = null}) {
    return _then(
      StreamAttachmentFileValidationDetails(
        attachment: null == attachment
            ? _self.attachment
            : attachment // ignore: cast_nullable_to_non_nullable
                  as Attachment,
        alreadyAttached: null == alreadyAttached
            ? _self.alreadyAttached
            : alreadyAttached // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
mixin _$RejectedAttachment {
  Attachment get attachment;
  StreamAttachmentValidationError get reason;

  /// Create a copy of RejectedAttachment
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $RejectedAttachmentCopyWith<RejectedAttachment> get copyWith => _$RejectedAttachmentCopyWithImpl<RejectedAttachment>(
    this as RejectedAttachment,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is RejectedAttachment &&
            (identical(other.attachment, attachment) || other.attachment == attachment) &&
            (identical(other.reason, reason) || other.reason == reason));
  }

  @override
  int get hashCode => Object.hash(runtimeType, attachment, reason);

  @override
  String toString() {
    return 'RejectedAttachment(attachment: $attachment, reason: $reason)';
  }
}

/// @nodoc
abstract mixin class $RejectedAttachmentCopyWith<$Res> {
  factory $RejectedAttachmentCopyWith(
    RejectedAttachment value,
    $Res Function(RejectedAttachment) _then,
  ) = _$RejectedAttachmentCopyWithImpl;
  @useResult
  $Res call({Attachment attachment, StreamAttachmentValidationError reason});
}

/// @nodoc
class _$RejectedAttachmentCopyWithImpl<$Res> implements $RejectedAttachmentCopyWith<$Res> {
  _$RejectedAttachmentCopyWithImpl(this._self, this._then);

  final RejectedAttachment _self;
  final $Res Function(RejectedAttachment) _then;

  /// Create a copy of RejectedAttachment
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? attachment = null, Object? reason = null}) {
    return _then(
      RejectedAttachment(
        null == attachment
            ? _self.attachment
            : attachment // ignore: cast_nullable_to_non_nullable
                  as Attachment,
        null == reason
            ? _self.reason
            : reason // ignore: cast_nullable_to_non_nullable
                  as StreamAttachmentValidationError,
      ),
    );
  }
}
