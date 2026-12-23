// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'channel_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ChannelModel {
  /// Create a copy of ChannelModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @pragma('vm:prefer-inline')
  $ChannelModelCopyWith<ChannelModel> get copyWith => _$ChannelModelCopyWithImpl<ChannelModel>(
    this as ChannelModel,
    _$identity,
  );

  @override
  bool operator ==(Object other) {
    final _this = this as ChannelModel;
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is ChannelModel &&
            (identical(other.id, _this.id) || other.id == _this.id) &&
            (identical(other.type, _this.type) || other.type == _this.type) &&
            (identical(other.cid, _this.cid) || other.cid == _this.cid) &&
            const DeepCollectionEquality().equals(
              other.ownCapabilities,
              _this.ownCapabilities,
            ) &&
            (identical(other.config, _this.config) || other.config == _this.config) &&
            (identical(other.createdBy, _this.createdBy) || other.createdBy == _this.createdBy) &&
            (identical(other.frozen, _this.frozen) || other.frozen == _this.frozen) &&
            (identical(other.lastMessageAt, _this.lastMessageAt) || other.lastMessageAt == _this.lastMessageAt) &&
            (identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt) &&
            (identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt) &&
            (identical(other.deletedAt, _this.deletedAt) || other.deletedAt == _this.deletedAt) &&
            (identical(other.memberCount, _this.memberCount) || other.memberCount == _this.memberCount) &&
            const DeepCollectionEquality().equals(
              other.members,
              _this.members,
            ) &&
            (identical(other.cooldown, _this.cooldown) || other.cooldown == _this.cooldown) &&
            (identical(other.disabled, _this.disabled) || other.disabled == _this.disabled) &&
            (identical(other.hidden, _this.hidden) || other.hidden == _this.hidden) &&
            (identical(other.muted, _this.muted) || other.muted == _this.muted) &&
            (identical(other.blocked, _this.blocked) || other.blocked == _this.blocked) &&
            (identical(other.truncatedAt, _this.truncatedAt) || other.truncatedAt == _this.truncatedAt) &&
            (identical(other.truncatedBy, _this.truncatedBy) || other.truncatedBy == _this.truncatedBy) &&
            (identical(
                  other.autoTranslationEnabled,
                  _this.autoTranslationEnabled,
                ) ||
                other.autoTranslationEnabled == _this.autoTranslationEnabled) &&
            (identical(
                  other.autoTranslationLanguage,
                  _this.autoTranslationLanguage,
                ) ||
                other.autoTranslationLanguage == _this.autoTranslationLanguage) &&
            const DeepCollectionEquality().equals(other.custom, _this.custom) &&
            (identical(other.team, _this.team) || other.team == _this.team) &&
            (identical(other.messageCount, _this.messageCount) || other.messageCount == _this.messageCount) &&
            (identical(other.activeMemberCount, _this.activeMemberCount) ||
                other.activeMemberCount == _this.activeMemberCount) &&
            const DeepCollectionEquality().equals(
              other.filterTags,
              _this.filterTags,
            ));
  }

  @override
  int get hashCode {
    final _this = this as ChannelModel;
    return Object.hashAll([
      runtimeType,
      _this.id,
      _this.type,
      _this.cid,
      const DeepCollectionEquality().hash(_this.ownCapabilities),
      _this.config,
      _this.createdBy,
      _this.frozen,
      _this.lastMessageAt,
      _this.createdAt,
      _this.updatedAt,
      _this.deletedAt,
      _this.memberCount,
      const DeepCollectionEquality().hash(_this.members),
      _this.cooldown,
      _this.disabled,
      _this.hidden,
      _this.muted,
      _this.blocked,
      _this.truncatedAt,
      _this.truncatedBy,
      _this.autoTranslationEnabled,
      _this.autoTranslationLanguage,
      const DeepCollectionEquality().hash(_this.custom),
      _this.team,
      _this.messageCount,
      _this.activeMemberCount,
      const DeepCollectionEquality().hash(_this.filterTags),
    ]);
  }

  @override
  String toString() {
    final _this = this as ChannelModel;
    return 'ChannelModel(id: ${_this.id}, type: ${_this.type}, cid: ${_this.cid}, ownCapabilities: ${_this.ownCapabilities}, config: ${_this.config}, createdBy: ${_this.createdBy}, frozen: ${_this.frozen}, lastMessageAt: ${_this.lastMessageAt}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt}, deletedAt: ${_this.deletedAt}, memberCount: ${_this.memberCount}, members: ${_this.members}, cooldown: ${_this.cooldown}, disabled: ${_this.disabled}, hidden: ${_this.hidden}, muted: ${_this.muted}, blocked: ${_this.blocked}, truncatedAt: ${_this.truncatedAt}, truncatedBy: ${_this.truncatedBy}, autoTranslationEnabled: ${_this.autoTranslationEnabled}, autoTranslationLanguage: ${_this.autoTranslationLanguage}, custom: ${_this.custom}, team: ${_this.team}, messageCount: ${_this.messageCount}, activeMemberCount: ${_this.activeMemberCount}, filterTags: ${_this.filterTags})';
  }
}

/// @nodoc
abstract mixin class $ChannelModelCopyWith<$Res> {
  factory $ChannelModelCopyWith(
    ChannelModel value,
    $Res Function(ChannelModel) _then,
  ) = _$ChannelModelCopyWithImpl;
  @useResult
  $Res call({
    String? id,
    String? type,
    String? cid,
    List<ChannelCapability>? ownCapabilities,
    ChannelConfig? config,
    User? createdBy,
    bool frozen,
    DateTime? lastMessageAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    DateTime? deletedAt,
    int memberCount,
    List<Member>? members,
    Map<String, Object?> custom,
    String? team,
    int cooldown,
    bool? disabled,
    bool? hidden,
    bool? muted,
    bool? blocked,
    DateTime? truncatedAt,
    int? messageCount,
    int? activeMemberCount,
    List<String>? filterTags,
    User? truncatedBy,
    bool? autoTranslationEnabled,
    String? autoTranslationLanguage,
  });

  $ChannelConfigCopyWith<$Res>? get config;
}

/// @nodoc
class _$ChannelModelCopyWithImpl<$Res> implements $ChannelModelCopyWith<$Res> {
  _$ChannelModelCopyWithImpl(this._self, this._then);

  final ChannelModel _self;
  final $Res Function(ChannelModel) _then;

  /// Create a copy of ChannelModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? type = freezed,
    Object? cid = freezed,
    Object? ownCapabilities = freezed,
    Object? config = freezed,
    Object? createdBy = freezed,
    Object? frozen = null,
    Object? lastMessageAt = freezed,
    Object? createdAt = freezed,
    Object? updatedAt = freezed,
    Object? deletedAt = freezed,
    Object? memberCount = null,
    Object? members = freezed,
    Object? custom = null,
    Object? team = freezed,
    Object? cooldown = null,
    Object? disabled = freezed,
    Object? hidden = freezed,
    Object? muted = freezed,
    Object? blocked = freezed,
    Object? truncatedAt = freezed,
    Object? messageCount = freezed,
    Object? activeMemberCount = freezed,
    Object? filterTags = freezed,
    Object? truncatedBy = freezed,
    Object? autoTranslationEnabled = freezed,
    Object? autoTranslationLanguage = freezed,
  }) {
    return _then(
      ChannelModel(
        id: freezed == id
            ? _self.id!
            : id // ignore: cast_nullable_to_non_nullable
                  as String?,
        type: freezed == type
            ? _self.type!
            : type // ignore: cast_nullable_to_non_nullable
                  as String?,
        cid: freezed == cid
            ? _self.cid!
            : cid // ignore: cast_nullable_to_non_nullable
                  as String?,
        ownCapabilities: freezed == ownCapabilities
            ? _self.ownCapabilities
            : ownCapabilities // ignore: cast_nullable_to_non_nullable
                  as List<ChannelCapability>?,
        config: freezed == config
            ? _self.config!
            : config // ignore: cast_nullable_to_non_nullable
                  as ChannelConfig?,
        createdBy: freezed == createdBy
            ? _self.createdBy
            : createdBy // ignore: cast_nullable_to_non_nullable
                  as User?,
        frozen: null == frozen
            ? _self.frozen
            : frozen // ignore: cast_nullable_to_non_nullable
                  as bool,
        lastMessageAt: freezed == lastMessageAt
            ? _self.lastMessageAt
            : lastMessageAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        createdAt: freezed == createdAt
            ? _self.createdAt!
            : createdAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        updatedAt: freezed == updatedAt
            ? _self.updatedAt!
            : updatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        deletedAt: freezed == deletedAt
            ? _self.deletedAt
            : deletedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        memberCount: null == memberCount
            ? _self.memberCount
            : memberCount // ignore: cast_nullable_to_non_nullable
                  as int,
        members: freezed == members
            ? _self.members
            : members // ignore: cast_nullable_to_non_nullable
                  as List<Member>?,
        custom: null == custom
            ? _self.custom
            : custom // ignore: cast_nullable_to_non_nullable
                  as Map<String, Object?>,
        team: freezed == team
            ? _self.team
            : team // ignore: cast_nullable_to_non_nullable
                  as String?,
        cooldown: null == cooldown
            ? _self.cooldown
            : cooldown // ignore: cast_nullable_to_non_nullable
                  as int,
        disabled: freezed == disabled
            ? _self.disabled
            : disabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
        hidden: freezed == hidden
            ? _self.hidden
            : hidden // ignore: cast_nullable_to_non_nullable
                  as bool?,
        muted: freezed == muted
            ? _self.muted
            : muted // ignore: cast_nullable_to_non_nullable
                  as bool?,
        blocked: freezed == blocked
            ? _self.blocked
            : blocked // ignore: cast_nullable_to_non_nullable
                  as bool?,
        truncatedAt: freezed == truncatedAt
            ? _self.truncatedAt
            : truncatedAt // ignore: cast_nullable_to_non_nullable
                  as DateTime?,
        messageCount: freezed == messageCount
            ? _self.messageCount
            : messageCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        activeMemberCount: freezed == activeMemberCount
            ? _self.activeMemberCount
            : activeMemberCount // ignore: cast_nullable_to_non_nullable
                  as int?,
        filterTags: freezed == filterTags
            ? _self.filterTags
            : filterTags // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        truncatedBy: freezed == truncatedBy
            ? _self.truncatedBy
            : truncatedBy // ignore: cast_nullable_to_non_nullable
                  as User?,
        autoTranslationEnabled: freezed == autoTranslationEnabled
            ? _self.autoTranslationEnabled
            : autoTranslationEnabled // ignore: cast_nullable_to_non_nullable
                  as bool?,
        autoTranslationLanguage: freezed == autoTranslationLanguage
            ? _self.autoTranslationLanguage
            : autoTranslationLanguage // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }

  /// Create a copy of ChannelModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $ChannelConfigCopyWith<$Res>? get config {
    if (_self.config == null) {
      return null;
    }

    return $ChannelConfigCopyWith<$Res>(_self.config!, (value) {
      return _then(_self.copyWith(config: value));
    });
  }
}
