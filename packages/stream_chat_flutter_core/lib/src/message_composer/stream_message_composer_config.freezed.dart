// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stream_message_composer_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerValidationDetails {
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
    final _this = this as MessageComposerValidationDetails;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerValidationDetails &&
            (identical(other.value, _this.value) || other.value == _this.value));
  }

  @override
  int get hashCode {
    final _this = this as MessageComposerValidationDetails;
    return Object.hash(runtimeType, _this.value);
  }

  @override
  String toString() {
    final _this = this as MessageComposerValidationDetails;
    return 'MessageComposerValidationDetails(value: ${_this.value})';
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

  $MessageComposerValueCopyWith<$Res> get value;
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

  /// Create a copy of MessageComposerValidationDetails
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<$Res> get value {
    return $MessageComposerValueCopyWith<$Res>(_self.value, (value) {
      return _then(_self.copyWith(value: value));
    });
  }
}

/// @nodoc
mixin _$StreamMessageComposerConfig {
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
    final _this = this as StreamMessageComposerConfig;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is StreamMessageComposerConfig &&
            (identical(other.validator, _this.validator) || other.validator == _this.validator) &&
            (identical(other.draftsEnabled, _this.draftsEnabled) || other.draftsEnabled == _this.draftsEnabled) &&
            (identical(other.typingEventsEnabled, _this.typingEventsEnabled) ||
                other.typingEventsEnabled == _this.typingEventsEnabled) &&
            (identical(other.linkPreviews, _this.linkPreviews) || other.linkPreviews == _this.linkPreviews) &&
            (identical(other.attachmentValidator, _this.attachmentValidator) ||
                other.attachmentValidator == _this.attachmentValidator) &&
            (identical(other.fileStore, _this.fileStore) || other.fileStore == _this.fileStore) &&
            (identical(other.pollConfig, _this.pollConfig) || other.pollConfig == _this.pollConfig) &&
            const DeepCollectionEquality().equals(
              other.autocompleteTriggers,
              _this.autocompleteTriggers,
            ));
  }

  @override
  int get hashCode {
    final _this = this as StreamMessageComposerConfig;
    return Object.hash(
      runtimeType,
      _this.validator,
      _this.draftsEnabled,
      _this.typingEventsEnabled,
      _this.linkPreviews,
      _this.attachmentValidator,
      _this.fileStore,
      _this.pollConfig,
      const DeepCollectionEquality().hash(_this.autocompleteTriggers),
    );
  }

  @override
  String toString() {
    final _this = this as StreamMessageComposerConfig;
    return 'StreamMessageComposerConfig(validator: ${_this.validator}, draftsEnabled: ${_this.draftsEnabled}, typingEventsEnabled: ${_this.typingEventsEnabled}, linkPreviews: ${_this.linkPreviews}, attachmentValidator: ${_this.attachmentValidator}, fileStore: ${_this.fileStore}, pollConfig: ${_this.pollConfig}, autocompleteTriggers: ${_this.autocompleteTriggers})';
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
    MessageComposerValidator? validator,
    bool? draftsEnabled,
    bool? typingEventsEnabled,
    LinkPreviewConfig? linkPreviews,
    StreamAttachmentValidator? attachmentValidator,
    StreamMessageComposerFileStore? fileStore,
    PollConfig? pollConfig,
    List<StreamAutocompleteTrigger<Object>>? autocompleteTriggers,
  });

  $LinkPreviewConfigCopyWith<$Res>? get linkPreviews;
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
    Object? draftsEnabled = freezed,
    Object? typingEventsEnabled = freezed,
    Object? linkPreviews = freezed,
    Object? attachmentValidator = freezed,
    Object? fileStore = freezed,
    Object? pollConfig = freezed,
    Object? autocompleteTriggers = freezed,
  }) {
    return _then(
      StreamMessageComposerConfig(
        validator: freezed == validator
            ? _self.validator
            : validator // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValidator?,
        draftsEnabled: freezed == draftsEnabled
            ? _self.draftsEnabled
            : draftsEnabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
        typingEventsEnabled: freezed == typingEventsEnabled
            ? _self.typingEventsEnabled
            : typingEventsEnabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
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
        pollConfig: freezed == pollConfig
            ? _self.pollConfig
            : pollConfig // ignore: cast_nullable_to_non_nullable
                  as PollConfig?,
        autocompleteTriggers: freezed == autocompleteTriggers
            ? _self.autocompleteTriggers
            : autocompleteTriggers // ignore: cast_nullable_to_non_nullable
                  as List<StreamAutocompleteTrigger<Object>>?,
      ),
    );
  }

  /// Create a copy of StreamMessageComposerConfig
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LinkPreviewConfigCopyWith<$Res>? get linkPreviews {
    if (_self.linkPreviews == null) {
      return null;
    }

    return $LinkPreviewConfigCopyWith<$Res>(_self.linkPreviews!, (value) {
      return _then(_self.copyWith(linkPreviews: value));
    });
  }
}
