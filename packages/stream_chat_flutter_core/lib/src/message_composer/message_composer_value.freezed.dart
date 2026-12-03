// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_value.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerValue {
  String? get id;
  String get text;
  Message? get quotedMessage;
  Command? get command;
  MessageComposerValue? get beforeCommand;
  MessageComposerMode get mode;
  List<Attachment> get attachments;
  List<StreamMention> get mentions;
  Attachment? get linkPreview;
  bool get skipLinkPreview;
  Location? get sharedLocation;
  bool get alsoSendToChannel;
  Map<String, Object?> get custom;

  /// Create a copy of MessageComposerValue
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<MessageComposerValue> get copyWith =>
      _$MessageComposerValueCopyWithImpl<MessageComposerValue>(
        this as MessageComposerValue,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerValue &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.text, text) || other.text == text) &&
            (identical(other.quotedMessage, quotedMessage) || other.quotedMessage == quotedMessage) &&
            (identical(other.command, command) || other.command == command) &&
            (identical(other.beforeCommand, beforeCommand) || other.beforeCommand == beforeCommand) &&
            (identical(other.mode, mode) || other.mode == mode) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              attachments,
            ) &&
            const DeepCollectionEquality().equals(other.mentions, mentions) &&
            (identical(other.linkPreview, linkPreview) || other.linkPreview == linkPreview) &&
            (identical(other.skipLinkPreview, skipLinkPreview) || other.skipLinkPreview == skipLinkPreview) &&
            (identical(other.sharedLocation, sharedLocation) || other.sharedLocation == sharedLocation) &&
            (identical(other.alsoSendToChannel, alsoSendToChannel) || other.alsoSendToChannel == alsoSendToChannel) &&
            const DeepCollectionEquality().equals(other.custom, custom));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    text,
    quotedMessage,
    command,
    beforeCommand,
    mode,
    const DeepCollectionEquality().hash(attachments),
    const DeepCollectionEquality().hash(mentions),
    linkPreview,
    skipLinkPreview,
    sharedLocation,
    alsoSendToChannel,
    const DeepCollectionEquality().hash(custom),
  );

  @override
  String toString() {
    return 'MessageComposerValue(id: $id, text: $text, quotedMessage: $quotedMessage, command: $command, beforeCommand: $beforeCommand, mode: $mode, attachments: $attachments, mentions: $mentions, linkPreview: $linkPreview, skipLinkPreview: $skipLinkPreview, sharedLocation: $sharedLocation, alsoSendToChannel: $alsoSendToChannel, custom: $custom)';
  }
}

/// @nodoc
abstract mixin class $MessageComposerValueCopyWith<$Res> {
  factory $MessageComposerValueCopyWith(
    MessageComposerValue value,
    $Res Function(MessageComposerValue) _then,
  ) = _$MessageComposerValueCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String text,
    Message? quotedMessage,
    Command? command,
    MessageComposerValue? beforeCommand,
    MessageComposerMode mode,
    List<Attachment> attachments,
    List<StreamMention> mentions,
    Attachment? linkPreview,
    bool skipLinkPreview,
    Location? sharedLocation,
    bool alsoSendToChannel,
    Map<String, Object?> custom,
  });
}

/// @nodoc
class _$MessageComposerValueCopyWithImpl<$Res> implements $MessageComposerValueCopyWith<$Res> {
  _$MessageComposerValueCopyWithImpl(this._self, this._then);

  final MessageComposerValue _self;
  final $Res Function(MessageComposerValue) _then;

  /// Create a copy of MessageComposerValue
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? text = null,
    Object? quotedMessage = freezed,
    Object? command = freezed,
    Object? beforeCommand = freezed,
    Object? mode = null,
    Object? attachments = null,
    Object? mentions = null,
    Object? linkPreview = freezed,
    Object? skipLinkPreview = null,
    Object? sharedLocation = freezed,
    Object? alsoSendToChannel = null,
    Object? custom = null,
  }) {
    return _then(
      MessageComposerValue(
        id: freezed == id
            ? _self.id
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        text: null == text
            ? _self.text
            : text // ignore: cast_nullable_to_non_nullable
                  as String,
        quotedMessage: freezed == quotedMessage
            ? _self.quotedMessage
            : quotedMessage // ignore: cast_nullable_to_non_nullable
                  as Message?,
        command: freezed == command
            ? _self.command
            : command // ignore: cast_nullable_to_non_nullable
                  as Command?,
        beforeCommand: freezed == beforeCommand
            ? _self.beforeCommand
            : beforeCommand // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue?,
        mode: null == mode
            ? _self.mode
            : mode // ignore: cast_nullable_to_non_nullable
                  as MessageComposerMode,
        attachments: null == attachments
            ? _self.attachments
            : attachments // ignore: cast_nullable_to_non_nullable
                  as List<Attachment>,
        mentions: null == mentions
            ? _self.mentions
            : mentions // ignore: cast_nullable_to_non_nullable
                  as List<StreamMention>,
        linkPreview: freezed == linkPreview
            ? _self.linkPreview
            : linkPreview // ignore: cast_nullable_to_non_nullable
                  as Attachment?,
        skipLinkPreview: null == skipLinkPreview
            ? _self.skipLinkPreview
            : skipLinkPreview // ignore: cast_nullable_to_non_nullable
                  as bool,
        sharedLocation: freezed == sharedLocation
            ? _self.sharedLocation
            : sharedLocation // ignore: cast_nullable_to_non_nullable
                  as Location?,
        alsoSendToChannel: null == alsoSendToChannel
            ? _self.alsoSendToChannel
            : alsoSendToChannel // ignore: cast_nullable_to_non_nullable
                  as bool,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
      ),
    );
  }
}

/// @nodoc
mixin _$ComposingMode {
  @override
  bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType && other is ComposingMode);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  String toString() {
    return 'ComposingMode()';
  }
}

/// @nodoc
class $ComposingModeCopyWith<$Res> {
  $ComposingModeCopyWith(ComposingMode _, $Res Function(ComposingMode) __);
}

/// @nodoc
mixin _$EditingMode {
  Message get messageBeingEdited;
  MessageComposerValue get beforeEdit;

  /// Create a copy of EditingMode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditingModeCopyWith<EditingMode> get copyWith =>
      _$EditingModeCopyWithImpl<EditingMode>(this as EditingMode, _$identity);

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditingMode &&
            (identical(other.messageBeingEdited, messageBeingEdited) ||
                other.messageBeingEdited == messageBeingEdited) &&
            (identical(other.beforeEdit, beforeEdit) || other.beforeEdit == beforeEdit));
  }

  @override
  int get hashCode => Object.hash(runtimeType, messageBeingEdited, beforeEdit);

  @override
  String toString() {
    return 'EditingMode(messageBeingEdited: $messageBeingEdited, beforeEdit: $beforeEdit)';
  }
}

/// @nodoc
abstract mixin class $EditingModeCopyWith<$Res> {
  factory $EditingModeCopyWith(
    EditingMode value,
    $Res Function(EditingMode) _then,
  ) = _$EditingModeCopyWithImpl;
  @useResult
  $Res call({Message messageBeingEdited, MessageComposerValue beforeEdit});
}

/// @nodoc
class _$EditingModeCopyWithImpl<$Res> implements $EditingModeCopyWith<$Res> {
  _$EditingModeCopyWithImpl(this._self, this._then);

  final EditingMode _self;
  final $Res Function(EditingMode) _then;

  /// Create a copy of EditingMode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? messageBeingEdited = null, Object? beforeEdit = null}) {
    return _then(
      EditingMode(
        null == messageBeingEdited
            ? _self.messageBeingEdited
            : messageBeingEdited // ignore: cast_nullable_to_non_nullable
                  as Message,
        beforeEdit: null == beforeEdit
            ? _self.beforeEdit
            : beforeEdit // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }
}

/// @nodoc
mixin _$ScheduledEditingMode {
  ScheduledMessage get scheduledMessage;
  Message get messageBeingEdited;
  MessageComposerValue get beforeEdit;

  /// Create a copy of ScheduledEditingMode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ScheduledEditingModeCopyWith<ScheduledEditingMode> get copyWith =>
      _$ScheduledEditingModeCopyWithImpl<ScheduledEditingMode>(
        this as ScheduledEditingMode,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledEditingMode &&
            (identical(other.scheduledMessage, scheduledMessage) || other.scheduledMessage == scheduledMessage) &&
            (identical(other.messageBeingEdited, messageBeingEdited) ||
                other.messageBeingEdited == messageBeingEdited) &&
            (identical(other.beforeEdit, beforeEdit) || other.beforeEdit == beforeEdit));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    scheduledMessage,
    messageBeingEdited,
    beforeEdit,
  );

  @override
  String toString() {
    return 'ScheduledEditingMode(scheduledMessage: $scheduledMessage, messageBeingEdited: $messageBeingEdited, beforeEdit: $beforeEdit)';
  }
}

/// @nodoc
abstract mixin class $ScheduledEditingModeCopyWith<$Res> {
  factory $ScheduledEditingModeCopyWith(
    ScheduledEditingMode value,
    $Res Function(ScheduledEditingMode) _then,
  ) = _$ScheduledEditingModeCopyWithImpl;
  @useResult
  $Res call({
    ScheduledMessage scheduledMessage,
    Message messageBeingEdited,
    MessageComposerValue beforeEdit,
  });
}

/// @nodoc
class _$ScheduledEditingModeCopyWithImpl<$Res> implements $ScheduledEditingModeCopyWith<$Res> {
  _$ScheduledEditingModeCopyWithImpl(this._self, this._then);

  final ScheduledEditingMode _self;
  final $Res Function(ScheduledEditingMode) _then;

  /// Create a copy of ScheduledEditingMode
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? scheduledMessage = null,
    Object? messageBeingEdited = null,
    Object? beforeEdit = null,
  }) {
    return _then(
      ScheduledEditingMode(
        null == scheduledMessage
            ? _self.scheduledMessage
            : scheduledMessage // ignore: cast_nullable_to_non_nullable
                  as ScheduledMessage,
        messageBeingEdited: null == messageBeingEdited
            ? _self.messageBeingEdited
            : messageBeingEdited // ignore: cast_nullable_to_non_nullable
                  as Message,
        beforeEdit: null == beforeEdit
            ? _self.beforeEdit
            : beforeEdit // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }
}
