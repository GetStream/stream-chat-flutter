// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_message_composer_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerValidationDetails {
  MessageComposerValue get value;

  /// Create a copy of MessageComposerValidationDetails
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerValidationDetailsCopyWith<MessageComposerValidationDetails> get copyWith =>
      _$MessageComposerValidationDetailsCopyWithImpl<MessageComposerValidationDetails>(
        this as MessageComposerValidationDetails,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerValidationDetails &&
            (identical(other.value, value) || other.value == value));
  }

  @override
  int get hashCode => Object.hash(runtimeType, value);

  @override
  String toString() {
    return 'MessageComposerValidationDetails(value: $value)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerValidationDetailsCopyWith<$Res> {
  factory $MessageComposerValidationDetailsCopyWith(
    MessageComposerValidationDetails value,
    $Res Function(MessageComposerValidationDetails) _then,
  ) = _$MessageComposerValidationDetailsCopyWithImpl;
  @useResult
  $Res call({MessageComposerValue value});
}

/// @nodoc
class _$MessageComposerValidationDetailsCopyWithImpl<$Res> implements $MessageComposerValidationDetailsCopyWith<$Res> {
  _$MessageComposerValidationDetailsCopyWithImpl(this._self, this._then);

  final MessageComposerValidationDetails _self;
  final $Res Function(MessageComposerValidationDetails) _then;

  /// Create a copy of MessageComposerValidationDetails
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? value = null}) {
    return _then(
      MessageComposerValidationDetails(
        value: null == value
            ? _self.value
            : value // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }
}

/// @nodoc
mixin _$StreamMessageComposerConfig {
  MessageComposerValidator? get validator;
  bool get draftsEnabled;
  bool get typingEventsEnabled;
  LinkPreviewConfig? get linkPreviews;
  StreamAttachmentValidator? get attachmentValidator;
  StreamMessageComposerFileStore? get fileStore;
  PollConfig get pollConfig;
  List<StreamMessageComposerInterceptor> get interceptors;

  /// Create a copy of StreamMessageComposerConfig
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $StreamMessageComposerConfigCopyWith<StreamMessageComposerConfig> get copyWith =>
      _$StreamMessageComposerConfigCopyWithImpl<StreamMessageComposerConfig>(
        this as StreamMessageComposerConfig,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamMessageComposerConfig &&
            (identical(other.validator, validator) || other.validator == validator) &&
            (identical(other.draftsEnabled, draftsEnabled) || other.draftsEnabled == draftsEnabled) &&
            (identical(other.typingEventsEnabled, typingEventsEnabled) ||
                other.typingEventsEnabled == typingEventsEnabled) &&
            (identical(other.linkPreviews, linkPreviews) || other.linkPreviews == linkPreviews) &&
            (identical(other.attachmentValidator, attachmentValidator) ||
                other.attachmentValidator == attachmentValidator) &&
            (identical(other.fileStore, fileStore) || other.fileStore == fileStore) &&
            (identical(other.pollConfig, pollConfig) || other.pollConfig == pollConfig) &&
            const DeepCollectionEquality().equals(
              other.interceptors,
              interceptors,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    validator,
    draftsEnabled,
    typingEventsEnabled,
    linkPreviews,
    attachmentValidator,
    fileStore,
    pollConfig,
    const DeepCollectionEquality().hash(interceptors),
  );

  @override
  String toString() {
    return 'StreamMessageComposerConfig(validator: $validator, draftsEnabled: $draftsEnabled, typingEventsEnabled: $typingEventsEnabled, linkPreviews: $linkPreviews, attachmentValidator: $attachmentValidator, fileStore: $fileStore, pollConfig: $pollConfig, interceptors: $interceptors)';
  }
}

/// @nodoc
abstract mixin class $StreamMessageComposerConfigCopyWith<$Res> {
  factory $StreamMessageComposerConfigCopyWith(
    StreamMessageComposerConfig value,
    $Res Function(StreamMessageComposerConfig) _then,
  ) = _$StreamMessageComposerConfigCopyWithImpl;
  @useResult
  $Res call({
    SendBlockedReason? Function(MessageComposerValidationDetails)? validator,
    bool draftsEnabled,
    bool typingEventsEnabled,
    LinkPreviewConfig? linkPreviews,
    StreamAttachmentValidator? attachmentValidator,
    StreamMessageComposerFileStore? fileStore,
    PollConfig pollConfig,
    List<StreamMessageComposerInterceptor> interceptors,
  });
}

/// @nodoc
class _$StreamMessageComposerConfigCopyWithImpl<$Res> implements $StreamMessageComposerConfigCopyWith<$Res> {
  _$StreamMessageComposerConfigCopyWithImpl(this._self, this._then);

  final StreamMessageComposerConfig _self;
  final $Res Function(StreamMessageComposerConfig) _then;

  /// Create a copy of StreamMessageComposerConfig
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? validator = freezed,
    Object? draftsEnabled = null,
    Object? typingEventsEnabled = null,
    Object? linkPreviews = freezed,
    Object? attachmentValidator = freezed,
    Object? fileStore = freezed,
    Object? pollConfig = null,
    Object? interceptors = null,
  }) {
    return _then(
      StreamMessageComposerConfig(
        validator: freezed == validator
            ? _self.validator
            : validator // ignore: cast_nullable_to_non_nullable
                  as SendBlockedReason? Function(
                    MessageComposerValidationDetails,
                  )?,
        draftsEnabled: null == draftsEnabled
            ? _self.draftsEnabled
            : draftsEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        typingEventsEnabled: null == typingEventsEnabled
            ? _self.typingEventsEnabled
            : typingEventsEnabled // ignore: cast_nullable_to_non_nullable
                  as bool,
        linkPreviews: freezed == linkPreviews
            ? _self.linkPreviews
            : linkPreviews // ignore: cast_nullable_to_non_nullable
                  as LinkPreviewConfig?,
        attachmentValidator: freezed == attachmentValidator
            ? _self.attachmentValidator
            : attachmentValidator // ignore: cast_nullable_to_non_nullable
                  as StreamAttachmentValidator?,
        fileStore: freezed == fileStore
            ? _self.fileStore
            : fileStore // ignore: cast_nullable_to_non_nullable
                  as StreamMessageComposerFileStore?,
        pollConfig: null == pollConfig
            ? _self.pollConfig
            : pollConfig // ignore: cast_nullable_to_non_nullable
                  as PollConfig,
        interceptors: null == interceptors
            ? _self.interceptors
            : interceptors // ignore: cast_nullable_to_non_nullable
                  as List<StreamMessageComposerInterceptor>,
      ),
    );
  }
}
