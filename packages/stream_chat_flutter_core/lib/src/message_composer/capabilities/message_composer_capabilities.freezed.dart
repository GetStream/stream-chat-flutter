// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_capabilities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerCapabilities {
  /// Create a copy of MessageComposerCapabilities
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $MessageComposerCapabilitiesCopyWith<MessageComposerCapabilities> get copyWith =>
      _$MessageComposerCapabilitiesCopyWithImpl<MessageComposerCapabilities>(
        this as MessageComposerCapabilities,
        _$identity,
      );

  @override
  bool operator ==(Object other) {
    final _this = this as MessageComposerCapabilities;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerCapabilities &&
            (identical(other.isFrozen, _this.isFrozen) || other.isFrozen == _this.isFrozen) &&
            (identical(other.isBanned, _this.isBanned) || other.isBanned == _this.isBanned) &&
            (identical(other.canSendMessage, _this.canSendMessage) || other.canSendMessage == _this.canSendMessage) &&
            (identical(other.canUploadFile, _this.canUploadFile) || other.canUploadFile == _this.canUploadFile) &&
            (identical(other.canSendLinks, _this.canSendLinks) || other.canSendLinks == _this.canSendLinks) &&
            (identical(other.canPreviewLinks, _this.canPreviewLinks) ||
                other.canPreviewLinks == _this.canPreviewLinks) &&
            (identical(other.canSendPoll, _this.canSendPoll) || other.canSendPoll == _this.canSendPoll) &&
            (identical(other.canShareLocation, _this.canShareLocation) ||
                other.canShareLocation == _this.canShareLocation) &&
            (identical(other.canScheduleMessage, _this.canScheduleMessage) ||
                other.canScheduleMessage == _this.canScheduleMessage) &&
            (identical(other.slowModeDuration, _this.slowModeDuration) ||
                other.slowModeDuration == _this.slowModeDuration));
  }

  @override
  int get hashCode {
    final _this = this as MessageComposerCapabilities;
    return Object.hash(
      runtimeType,
      _this.isFrozen,
      _this.isBanned,
      _this.canSendMessage,
      _this.canUploadFile,
      _this.canSendLinks,
      _this.canPreviewLinks,
      _this.canSendPoll,
      _this.canShareLocation,
      _this.canScheduleMessage,
      _this.slowModeDuration,
    );
  }

  @override
  String toString() {
    final _this = this as MessageComposerCapabilities;
    return 'MessageComposerCapabilities(isFrozen: ${_this.isFrozen}, isBanned: ${_this.isBanned}, canSendMessage: ${_this.canSendMessage}, canUploadFile: ${_this.canUploadFile}, canSendLinks: ${_this.canSendLinks}, canPreviewLinks: ${_this.canPreviewLinks}, canSendPoll: ${_this.canSendPoll}, canShareLocation: ${_this.canShareLocation}, canScheduleMessage: ${_this.canScheduleMessage}, slowModeDuration: ${_this.slowModeDuration})';
  }
}

/// @nodoc
abstract mixin class $MessageComposerCapabilitiesCopyWith<$Res> {
  factory $MessageComposerCapabilitiesCopyWith(
    MessageComposerCapabilities value,
    $Res Function(MessageComposerCapabilities) _then,
  ) = _$MessageComposerCapabilitiesCopyWithImpl;
  @useResult
  $Res call({
    bool isFrozen,
    bool isBanned,
    bool canSendMessage,
    bool canUploadFile,
    bool canSendLinks,
    bool canPreviewLinks,
    bool canSendPoll,
    bool canShareLocation,
    bool canScheduleMessage,
    Duration slowModeDuration,
  });
}

/// @nodoc
class _$MessageComposerCapabilitiesCopyWithImpl<$Res> implements $MessageComposerCapabilitiesCopyWith<$Res> {
  _$MessageComposerCapabilitiesCopyWithImpl(this._self, this._then);

  final MessageComposerCapabilities _self;
  final $Res Function(MessageComposerCapabilities) _then;

  /// Create a copy of MessageComposerCapabilities
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isFrozen = null,
    Object? isBanned = null,
    Object? canSendMessage = null,
    Object? canUploadFile = null,
    Object? canSendLinks = null,
    Object? canPreviewLinks = null,
    Object? canSendPoll = null,
    Object? canShareLocation = null,
    Object? canScheduleMessage = null,
    Object? slowModeDuration = null,
  }) {
    return _then(
      MessageComposerCapabilities(
        isFrozen: null == isFrozen
            ? _self.isFrozen
            : isFrozen // ignore: cast_nullable_to_non_nullable
                  as bool,
        isBanned: null == isBanned
            ? _self.isBanned
            : isBanned // ignore: cast_nullable_to_non_nullable
                  as bool,
        canSendMessage: null == canSendMessage
            ? _self.canSendMessage
            : canSendMessage // ignore: cast_nullable_to_non_nullable
                  as bool,
        canUploadFile: null == canUploadFile
            ? _self.canUploadFile
            : canUploadFile // ignore: cast_nullable_to_non_nullable
                  as bool,
        canSendLinks: null == canSendLinks
            ? _self.canSendLinks
            : canSendLinks // ignore: cast_nullable_to_non_nullable
                  as bool,
        canPreviewLinks: null == canPreviewLinks
            ? _self.canPreviewLinks
            : canPreviewLinks // ignore: cast_nullable_to_non_nullable
                  as bool,
        canSendPoll: null == canSendPoll
            ? _self.canSendPoll
            : canSendPoll // ignore: cast_nullable_to_non_nullable
                  as bool,
        canShareLocation: null == canShareLocation
            ? _self.canShareLocation
            : canShareLocation // ignore: cast_nullable_to_non_nullable
                  as bool,
        canScheduleMessage: null == canScheduleMessage
            ? _self.canScheduleMessage
            : canScheduleMessage // ignore: cast_nullable_to_non_nullable
                  as bool,
        slowModeDuration: null == slowModeDuration
            ? _self.slowModeDuration
            : slowModeDuration // ignore: cast_nullable_to_non_nullable
                  as Duration,
      ),
    );
  }
}
