// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_value.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerValue {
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
    final _this = this as MessageComposerValue;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerValue &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.text, _this.text) || other.text == _this.text) &&
            (identical(other.quotedMessage, _this.quotedMessage) || other.quotedMessage == _this.quotedMessage) &&
            (identical(other.command, _this.command) || other.command == _this.command) &&
            (identical(other.beforeCommand, _this.beforeCommand) || other.beforeCommand == _this.beforeCommand) &&
            (identical(other.mode, _this.mode) || other.mode == _this.mode) &&
            const DeepCollectionEquality().equals(
              other.attachments,
              _this.attachments,
            ) &&
            const DeepCollectionEquality().equals(
              other.mentions,
              _this.mentions,
            ) &&
            (identical(other.linkPreview, _this.linkPreview) || other.linkPreview == _this.linkPreview) &&
            (identical(other.skipLinkPreview, _this.skipLinkPreview) ||
                other.skipLinkPreview == _this.skipLinkPreview) &&
            (identical(other.sharedLocation, _this.sharedLocation) || other.sharedLocation == _this.sharedLocation) &&
            (identical(other.alsoSendToChannel, _this.alsoSendToChannel) ||
                other.alsoSendToChannel == _this.alsoSendToChannel) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom));
  }

  @override
  int get hashCode {
    final _this = this as MessageComposerValue;
    return Object.hash(
      runtimeType,
      _this.id,
      _this.text,
      _this.quotedMessage,
      _this.command,
      _this.beforeCommand,
      _this.mode,
      const DeepCollectionEquality().hash(_this.attachments),
      const DeepCollectionEquality().hash(_this.mentions),
      _this.linkPreview,
      _this.skipLinkPreview,
      _this.sharedLocation,
      _this.alsoSendToChannel,
      const DeepCollectionEquality().hash(_this.custom),
    );
  }

  @override
  String toString() {
    final _this = this as MessageComposerValue;
    return 'MessageComposerValue(id: ${_this.id}, text: ${_this.text}, quotedMessage: ${_this.quotedMessage}, command: ${_this.command}, beforeCommand: ${_this.beforeCommand}, mode: ${_this.mode}, attachments: ${_this.attachments}, mentions: ${_this.mentions}, linkPreview: ${_this.linkPreview}, skipLinkPreview: ${_this.skipLinkPreview}, sharedLocation: ${_this.sharedLocation}, alsoSendToChannel: ${_this.alsoSendToChannel}, custom: ${_this.custom})';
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

  $MessageComposerValueCopyWith<$Res>? get beforeCommand;
  $LocationCopyWith<$Res>? get sharedLocation;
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

  /// Create a copy of MessageComposerValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<$Res>? get beforeCommand {
    if (_self.beforeCommand == null) {
      return null;
    }

    return $MessageComposerValueCopyWith<$Res>(_self.beforeCommand!, (value) {
      return _then(_self.copyWith(beforeCommand: value));
    });
  }

  /// Create a copy of MessageComposerValue
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $LocationCopyWith<$Res>? get sharedLocation {
    if (_self.sharedLocation == null) {
      return null;
    }

    return $LocationCopyWith<$Res>(_self.sharedLocation!, (value) {
      return _then(_self.copyWith(sharedLocation: value));
    });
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
  /// Create a copy of EditingMode
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $EditingModeCopyWith<EditingMode> get copyWith =>
      _$EditingModeCopyWithImpl<EditingMode>(this as EditingMode, _$identity);

  @override
  bool operator ==(Object other) {
    final _this = this as EditingMode;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is EditingMode &&
            (identical(other.messageBeingEdited, _this.messageBeingEdited) ||
                other.messageBeingEdited == _this.messageBeingEdited) &&
            (identical(other.beforeEdit, _this.beforeEdit) || other.beforeEdit == _this.beforeEdit));
  }

  @override
  int get hashCode {
    final _this = this as EditingMode;
    return Object.hash(runtimeType, _this.messageBeingEdited, _this.beforeEdit);
  }

  @override
  String toString() {
    final _this = this as EditingMode;
    return 'EditingMode(messageBeingEdited: ${_this.messageBeingEdited}, beforeEdit: ${_this.beforeEdit})';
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

  $MessageComposerValueCopyWith<$Res> get beforeEdit;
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

  /// Create a copy of EditingMode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<$Res> get beforeEdit {
    return $MessageComposerValueCopyWith<$Res>(_self.beforeEdit, (value) {
      return _then(_self.copyWith(beforeEdit: value));
    });
  }
}

/// @nodoc
mixin _$ScheduledEditingMode {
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
    final _this = this as ScheduledEditingMode;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ScheduledEditingMode &&
            (identical(other.scheduledMessage, _this.scheduledMessage) ||
                other.scheduledMessage == _this.scheduledMessage) &&
            (identical(other.beforeEdit, _this.beforeEdit) || other.beforeEdit == _this.beforeEdit));
  }

  @override
  int get hashCode {
    final _this = this as ScheduledEditingMode;
    return Object.hash(runtimeType, _this.scheduledMessage, _this.beforeEdit);
  }

  @override
  String toString() {
    final _this = this as ScheduledEditingMode;
    return 'ScheduledEditingMode(scheduledMessage: ${_this.scheduledMessage}, beforeEdit: ${_this.beforeEdit})';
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
    MessageComposerValue beforeEdit,
  });

  $MessageComposerValueCopyWith<$Res> get beforeEdit;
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
  $Res call({Object? scheduledMessage = null, Object? beforeEdit = null}) {
    return _then(
      ScheduledEditingMode(
        null == scheduledMessage
            ? _self.scheduledMessage
            : scheduledMessage // ignore: cast_nullable_to_non_nullable
                  as ScheduledMessage,
        beforeEdit: null == beforeEdit
            ? _self.beforeEdit
            : beforeEdit // ignore: cast_nullable_to_non_nullable
                  as MessageComposerValue,
      ),
    );
  }

  /// Create a copy of ScheduledEditingMode
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $MessageComposerValueCopyWith<$Res> get beforeEdit {
    return $MessageComposerValueCopyWith<$Res>(_self.beforeEdit, (value) {
      return _then(_self.copyWith(beforeEdit: value));
    });
  }
}
