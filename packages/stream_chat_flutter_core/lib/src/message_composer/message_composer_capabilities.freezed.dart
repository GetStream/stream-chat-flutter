// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_composer_capabilities.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

/// @nodoc
mixin _$MessageComposerCapabilities {
  bool get isFrozen;
  bool get isBanned;
  bool get canSendMessage;
  bool get canUploadFile;
  bool get canSendLinks;
  bool get canPreviewLinks;
  bool get canSendPoll;
  bool get canShareLocation;
  bool get canScheduleMessage;
  Duration get slowModeDuration;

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
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MessageComposerCapabilities &&
            (identical(other.isFrozen, isFrozen) || other.isFrozen == isFrozen) &&
            (identical(other.isBanned, isBanned) || other.isBanned == isBanned) &&
            (identical(other.canSendMessage, canSendMessage) || other.canSendMessage == canSendMessage) &&
            (identical(other.canUploadFile, canUploadFile) || other.canUploadFile == canUploadFile) &&
            (identical(other.canSendLinks, canSendLinks) || other.canSendLinks == canSendLinks) &&
            (identical(other.canPreviewLinks, canPreviewLinks) || other.canPreviewLinks == canPreviewLinks) &&
            (identical(other.canSendPoll, canSendPoll) || other.canSendPoll == canSendPoll) &&
            (identical(other.canShareLocation, canShareLocation) || other.canShareLocation == canShareLocation) &&
            (identical(other.canScheduleMessage, canScheduleMessage) ||
                other.canScheduleMessage == canScheduleMessage) &&
            (identical(other.slowModeDuration, slowModeDuration) || other.slowModeDuration == slowModeDuration));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    isFrozen,
    isBanned,
    canSendMessage,
    canUploadFile,
    canSendLinks,
    canPreviewLinks,
    canSendPoll,
    canShareLocation,
    canScheduleMessage,
    slowModeDuration,
  );

  @override
  String toString() {
    return 'MessageComposerCapabilities(isFrozen: $isFrozen, isBanned: $isBanned, canSendMessage: $canSendMessage, canUploadFile: $canUploadFile, canSendLinks: $canSendLinks, canPreviewLinks: $canPreviewLinks, canSendPoll: $canSendPoll, canShareLocation: $canShareLocation, canScheduleMessage: $canScheduleMessage, slowModeDuration: $slowModeDuration)';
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
