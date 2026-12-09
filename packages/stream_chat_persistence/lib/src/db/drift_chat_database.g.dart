// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'drift_chat_database.dart';

// ignore_for_file: type=lint
class $ChannelsTable extends Channels with TableInfo<$ChannelsTable, ChannelEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChannelsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cidMeta = const VerificationMeta('cid');
  @override
  late final GeneratedColumn<String> cid = GeneratedColumn<String>(
    'cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> ownCapabilities = GeneratedColumn<String>(
    'own_capabilities',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($ChannelsTable.$converterownCapabilitiesn);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String> config = GeneratedColumn<String>(
    'config',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, dynamic>>($ChannelsTable.$converterconfig);
  static const VerificationMeta _frozenMeta = const VerificationMeta('frozen');
  @override
  late final GeneratedColumn<bool> frozen = GeneratedColumn<bool>(
    'frozen',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("frozen" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _lastMessageAtMeta = const VerificationMeta(
    'lastMessageAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastMessageAt = GeneratedColumn<DateTime>(
    'last_message_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _memberCountMeta = const VerificationMeta(
    'memberCount',
  );
  @override
  late final GeneratedColumn<int> memberCount = GeneratedColumn<int>(
    'member_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _messageCountMeta = const VerificationMeta(
    'messageCount',
  );
  @override
  late final GeneratedColumn<int> messageCount = GeneratedColumn<int>(
    'message_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _activeMemberCountMeta = const VerificationMeta(
    'activeMemberCount',
  );
  @override
  late final GeneratedColumn<int> activeMemberCount = GeneratedColumn<int>(
    'active_member_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdByIdMeta = const VerificationMeta(
    'createdById',
  );
  @override
  late final GeneratedColumn<String> createdById = GeneratedColumn<String>(
    'created_by_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> filterTags = GeneratedColumn<String>(
    'filter_tags',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($ChannelsTable.$converterfilterTagsn);
  static const VerificationMeta _teamMeta = const VerificationMeta('team');
  @override
  late final GeneratedColumn<String> team = GeneratedColumn<String>(
    'team',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _disabledMeta = const VerificationMeta(
    'disabled',
  );
  @override
  late final GeneratedColumn<bool> disabled = GeneratedColumn<bool>(
    'disabled',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("disabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _hiddenMeta = const VerificationMeta('hidden');
  @override
  late final GeneratedColumn<bool> hidden = GeneratedColumn<bool>(
    'hidden',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("hidden" IN (0, 1))',
    ),
  );
  static const VerificationMeta _mutedMeta = const VerificationMeta('muted');
  @override
  late final GeneratedColumn<bool> muted = GeneratedColumn<bool>(
    'muted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("muted" IN (0, 1))',
    ),
  );
  static const VerificationMeta _blockedMeta = const VerificationMeta(
    'blocked',
  );
  @override
  late final GeneratedColumn<bool> blocked = GeneratedColumn<bool>(
    'blocked',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("blocked" IN (0, 1))',
    ),
  );
  static const VerificationMeta _truncatedAtMeta = const VerificationMeta(
    'truncatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> truncatedAt = GeneratedColumn<DateTime>(
    'truncated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _truncatedByIdMeta = const VerificationMeta(
    'truncatedById',
  );
  @override
  late final GeneratedColumn<String> truncatedById = GeneratedColumn<String>(
    'truncated_by_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _autoTranslationEnabledMeta = const VerificationMeta('autoTranslationEnabled');
  @override
  late final GeneratedColumn<bool> autoTranslationEnabled = GeneratedColumn<bool>(
    'auto_translation_enabled',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("auto_translation_enabled" IN (0, 1))',
    ),
  );
  static const VerificationMeta _autoTranslationLanguageMeta = const VerificationMeta('autoTranslationLanguage');
  @override
  late final GeneratedColumn<String> autoTranslationLanguage = GeneratedColumn<String>(
    'auto_translation_language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($ChannelsTable.$convertercustomn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    cid,
    ownCapabilities,
    config,
    frozen,
    lastMessageAt,
    createdAt,
    updatedAt,
    deletedAt,
    memberCount,
    messageCount,
    activeMemberCount,
    createdById,
    filterTags,
    team,
    disabled,
    hidden,
    muted,
    blocked,
    truncatedAt,
    truncatedById,
    autoTranslationEnabled,
    autoTranslationLanguage,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channels';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('cid')) {
      context.handle(
        _cidMeta,
        cid.isAcceptableOrUnknown(data['cid']!, _cidMeta),
      );
    } else if (isInserting) {
      context.missing(_cidMeta);
    }
    if (data.containsKey('frozen')) {
      context.handle(
        _frozenMeta,
        frozen.isAcceptableOrUnknown(data['frozen']!, _frozenMeta),
      );
    }
    if (data.containsKey('last_message_at')) {
      context.handle(
        _lastMessageAtMeta,
        lastMessageAt.isAcceptableOrUnknown(
          data['last_message_at']!,
          _lastMessageAtMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('member_count')) {
      context.handle(
        _memberCountMeta,
        memberCount.isAcceptableOrUnknown(
          data['member_count']!,
          _memberCountMeta,
        ),
      );
    }
    if (data.containsKey('message_count')) {
      context.handle(
        _messageCountMeta,
        messageCount.isAcceptableOrUnknown(
          data['message_count']!,
          _messageCountMeta,
        ),
      );
    }
    if (data.containsKey('active_member_count')) {
      context.handle(
        _activeMemberCountMeta,
        activeMemberCount.isAcceptableOrUnknown(
          data['active_member_count']!,
          _activeMemberCountMeta,
        ),
      );
    }
    if (data.containsKey('created_by_id')) {
      context.handle(
        _createdByIdMeta,
        createdById.isAcceptableOrUnknown(
          data['created_by_id']!,
          _createdByIdMeta,
        ),
      );
    }
    if (data.containsKey('team')) {
      context.handle(
        _teamMeta,
        team.isAcceptableOrUnknown(data['team']!, _teamMeta),
      );
    }
    if (data.containsKey('disabled')) {
      context.handle(
        _disabledMeta,
        disabled.isAcceptableOrUnknown(data['disabled']!, _disabledMeta),
      );
    }
    if (data.containsKey('hidden')) {
      context.handle(
        _hiddenMeta,
        hidden.isAcceptableOrUnknown(data['hidden']!, _hiddenMeta),
      );
    }
    if (data.containsKey('muted')) {
      context.handle(
        _mutedMeta,
        muted.isAcceptableOrUnknown(data['muted']!, _mutedMeta),
      );
    }
    if (data.containsKey('blocked')) {
      context.handle(
        _blockedMeta,
        blocked.isAcceptableOrUnknown(data['blocked']!, _blockedMeta),
      );
    }
    if (data.containsKey('truncated_at')) {
      context.handle(
        _truncatedAtMeta,
        truncatedAt.isAcceptableOrUnknown(
          data['truncated_at']!,
          _truncatedAtMeta,
        ),
      );
    }
    if (data.containsKey('truncated_by_id')) {
      context.handle(
        _truncatedByIdMeta,
        truncatedById.isAcceptableOrUnknown(
          data['truncated_by_id']!,
          _truncatedByIdMeta,
        ),
      );
    }
    if (data.containsKey('auto_translation_enabled')) {
      context.handle(
        _autoTranslationEnabledMeta,
        autoTranslationEnabled.isAcceptableOrUnknown(
          data['auto_translation_enabled']!,
          _autoTranslationEnabledMeta,
        ),
      );
    }
    if (data.containsKey('auto_translation_language')) {
      context.handle(
        _autoTranslationLanguageMeta,
        autoTranslationLanguage.isAcceptableOrUnknown(
          data['auto_translation_language']!,
          _autoTranslationLanguageMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {cid};
  @override
  ChannelEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      cid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}cid'],
      )!,
      ownCapabilities: $ChannelsTable.$converterownCapabilitiesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}own_capabilities'],
        ),
      ),
      config: $ChannelsTable.$converterconfig.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}config'],
        )!,
      ),
      frozen: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}frozen'],
      )!,
      lastMessageAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_message_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      memberCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}member_count'],
      )!,
      messageCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}message_count'],
      ),
      activeMemberCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}active_member_count'],
      ),
      createdById: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_id'],
      ),
      filterTags: $ChannelsTable.$converterfilterTagsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}filter_tags'],
        ),
      ),
      team: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}team'],
      ),
      disabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}disabled'],
      ),
      hidden: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}hidden'],
      ),
      muted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}muted'],
      ),
      blocked: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}blocked'],
      ),
      truncatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}truncated_at'],
      ),
      truncatedById: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}truncated_by_id'],
      ),
      autoTranslationEnabled: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}auto_translation_enabled'],
      ),
      autoTranslationLanguage: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}auto_translation_language'],
      ),
      custom: $ChannelsTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $ChannelsTable createAlias(String alias) {
    return $ChannelsTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterownCapabilities = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterownCapabilitiesn = NullAwareTypeConverter.wrap(
    $converterownCapabilities,
  );
  static TypeConverter<Map<String, dynamic>, String> $converterconfig = MapConverter();
  static TypeConverter<List<String>, String> $converterfilterTags = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterfilterTagsn = NullAwareTypeConverter.wrap(
    $converterfilterTags,
  );
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class ChannelEntity extends DataClass implements Insertable<ChannelEntity> {
  /// The id of this channel
  final String id;

  /// The type of this channel
  final String type;

  /// The cid of this channel
  final String cid;

  /// List of user permissions on this channel
  final List<String>? ownCapabilities;

  /// The channel configuration data
  final Map<String, dynamic> config;

  /// True if this channel entity is frozen
  final bool frozen;

  /// The date of the last message
  final DateTime? lastMessageAt;

  /// The date of channel creation
  final DateTime createdAt;

  /// The date of the last channel update
  final DateTime updatedAt;

  /// The date of channel deletion
  final DateTime? deletedAt;

  /// The count of this channel members
  final int memberCount;

  /// The count of messages in this channel
  final int? messageCount;

  /// The number of members whose users are neither deactivated nor deleted.
  final int? activeMemberCount;

  /// The id of the user that created this channel
  final String? createdById;

  /// List of filter tags for this channel
  final List<String>? filterTags;

  /// The team the channel belongs to
  final String? team;

  /// Whether the channel is disabled.
  final bool? disabled;

  /// Whether the channel is hidden.
  final bool? hidden;

  /// Whether the current user muted the channel.
  final bool? muted;

  /// Whether the current user blocked the channel.
  final bool? blocked;

  /// The date the channel was last truncated.
  final DateTime? truncatedAt;

  /// The id of the user that last truncated the channel.
  final String? truncatedById;

  /// Whether messages in the channel are translated automatically.
  final bool? autoTranslationEnabled;

  /// The language the channel's messages are translated into automatically.
  final String? autoTranslationLanguage;

  /// Custom data attached to the channel.
  final Map<String, dynamic>? custom;
  const ChannelEntity({
    required this.id,
    required this.type,
    required this.cid,
    this.ownCapabilities,
    required this.config,
    required this.frozen,
    this.lastMessageAt,
    required this.createdAt,
    required this.updatedAt,
    this.deletedAt,
    required this.memberCount,
    this.messageCount,
    this.activeMemberCount,
    this.createdById,
    this.filterTags,
    this.team,
    this.disabled,
    this.hidden,
    this.muted,
    this.blocked,
    this.truncatedAt,
    this.truncatedById,
    this.autoTranslationEnabled,
    this.autoTranslationLanguage,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['type'] = Variable<String>(type);
    map['cid'] = Variable<String>(cid);
    if (!nullToAbsent || ownCapabilities != null) {
      map['own_capabilities'] = Variable<String>(
        $ChannelsTable.$converterownCapabilitiesn.toSql(ownCapabilities),
      );
    }
    {
      map['config'] = Variable<String>(
        $ChannelsTable.$converterconfig.toSql(config),
      );
    }
    map['frozen'] = Variable<bool>(frozen);
    if (!nullToAbsent || lastMessageAt != null) {
      map['last_message_at'] = Variable<DateTime>(lastMessageAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['member_count'] = Variable<int>(memberCount);
    if (!nullToAbsent || messageCount != null) {
      map['message_count'] = Variable<int>(messageCount);
    }
    if (!nullToAbsent || activeMemberCount != null) {
      map['active_member_count'] = Variable<int>(activeMemberCount);
    }
    if (!nullToAbsent || createdById != null) {
      map['created_by_id'] = Variable<String>(createdById);
    }
    if (!nullToAbsent || filterTags != null) {
      map['filter_tags'] = Variable<String>(
        $ChannelsTable.$converterfilterTagsn.toSql(filterTags),
      );
    }
    if (!nullToAbsent || team != null) {
      map['team'] = Variable<String>(team);
    }
    if (!nullToAbsent || disabled != null) {
      map['disabled'] = Variable<bool>(disabled);
    }
    if (!nullToAbsent || hidden != null) {
      map['hidden'] = Variable<bool>(hidden);
    }
    if (!nullToAbsent || muted != null) {
      map['muted'] = Variable<bool>(muted);
    }
    if (!nullToAbsent || blocked != null) {
      map['blocked'] = Variable<bool>(blocked);
    }
    if (!nullToAbsent || truncatedAt != null) {
      map['truncated_at'] = Variable<DateTime>(truncatedAt);
    }
    if (!nullToAbsent || truncatedById != null) {
      map['truncated_by_id'] = Variable<String>(truncatedById);
    }
    if (!nullToAbsent || autoTranslationEnabled != null) {
      map['auto_translation_enabled'] = Variable<bool>(autoTranslationEnabled);
    }
    if (!nullToAbsent || autoTranslationLanguage != null) {
      map['auto_translation_language'] = Variable<String>(
        autoTranslationLanguage,
      );
    }
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $ChannelsTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory ChannelEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelEntity(
      id: serializer.fromJson<String>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      cid: serializer.fromJson<String>(json['cid']),
      ownCapabilities: serializer.fromJson<List<String>?>(
        json['ownCapabilities'],
      ),
      config: serializer.fromJson<Map<String, dynamic>>(json['config']),
      frozen: serializer.fromJson<bool>(json['frozen']),
      lastMessageAt: serializer.fromJson<DateTime?>(json['lastMessageAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      memberCount: serializer.fromJson<int>(json['memberCount']),
      messageCount: serializer.fromJson<int?>(json['messageCount']),
      activeMemberCount: serializer.fromJson<int?>(json['activeMemberCount']),
      createdById: serializer.fromJson<String?>(json['createdById']),
      filterTags: serializer.fromJson<List<String>?>(json['filterTags']),
      team: serializer.fromJson<String?>(json['team']),
      disabled: serializer.fromJson<bool?>(json['disabled']),
      hidden: serializer.fromJson<bool?>(json['hidden']),
      muted: serializer.fromJson<bool?>(json['muted']),
      blocked: serializer.fromJson<bool?>(json['blocked']),
      truncatedAt: serializer.fromJson<DateTime?>(json['truncatedAt']),
      truncatedById: serializer.fromJson<String?>(json['truncatedById']),
      autoTranslationEnabled: serializer.fromJson<bool?>(
        json['autoTranslationEnabled'],
      ),
      autoTranslationLanguage: serializer.fromJson<String?>(
        json['autoTranslationLanguage'],
      ),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'type': serializer.toJson<String>(type),
      'cid': serializer.toJson<String>(cid),
      'ownCapabilities': serializer.toJson<List<String>?>(ownCapabilities),
      'config': serializer.toJson<Map<String, dynamic>>(config),
      'frozen': serializer.toJson<bool>(frozen),
      'lastMessageAt': serializer.toJson<DateTime?>(lastMessageAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'memberCount': serializer.toJson<int>(memberCount),
      'messageCount': serializer.toJson<int?>(messageCount),
      'activeMemberCount': serializer.toJson<int?>(activeMemberCount),
      'createdById': serializer.toJson<String?>(createdById),
      'filterTags': serializer.toJson<List<String>?>(filterTags),
      'team': serializer.toJson<String?>(team),
      'disabled': serializer.toJson<bool?>(disabled),
      'hidden': serializer.toJson<bool?>(hidden),
      'muted': serializer.toJson<bool?>(muted),
      'blocked': serializer.toJson<bool?>(blocked),
      'truncatedAt': serializer.toJson<DateTime?>(truncatedAt),
      'truncatedById': serializer.toJson<String?>(truncatedById),
      'autoTranslationEnabled': serializer.toJson<bool?>(
        autoTranslationEnabled,
      ),
      'autoTranslationLanguage': serializer.toJson<String?>(
        autoTranslationLanguage,
      ),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  ChannelEntity copyWith({
    String? id,
    String? type,
    String? cid,
    Value<List<String>?> ownCapabilities = const Value.absent(),
    Map<String, dynamic>? config,
    bool? frozen,
    Value<DateTime?> lastMessageAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<DateTime?> deletedAt = const Value.absent(),
    int? memberCount,
    Value<int?> messageCount = const Value.absent(),
    Value<int?> activeMemberCount = const Value.absent(),
    Value<String?> createdById = const Value.absent(),
    Value<List<String>?> filterTags = const Value.absent(),
    Value<String?> team = const Value.absent(),
    Value<bool?> disabled = const Value.absent(),
    Value<bool?> hidden = const Value.absent(),
    Value<bool?> muted = const Value.absent(),
    Value<bool?> blocked = const Value.absent(),
    Value<DateTime?> truncatedAt = const Value.absent(),
    Value<String?> truncatedById = const Value.absent(),
    Value<bool?> autoTranslationEnabled = const Value.absent(),
    Value<String?> autoTranslationLanguage = const Value.absent(),
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => ChannelEntity(
    id: id ?? this.id,
    type: type ?? this.type,
    cid: cid ?? this.cid,
    ownCapabilities: ownCapabilities.present ? ownCapabilities.value : this.ownCapabilities,
    config: config ?? this.config,
    frozen: frozen ?? this.frozen,
    lastMessageAt: lastMessageAt.present ? lastMessageAt.value : this.lastMessageAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    memberCount: memberCount ?? this.memberCount,
    messageCount: messageCount.present ? messageCount.value : this.messageCount,
    activeMemberCount: activeMemberCount.present ? activeMemberCount.value : this.activeMemberCount,
    createdById: createdById.present ? createdById.value : this.createdById,
    filterTags: filterTags.present ? filterTags.value : this.filterTags,
    team: team.present ? team.value : this.team,
    disabled: disabled.present ? disabled.value : this.disabled,
    hidden: hidden.present ? hidden.value : this.hidden,
    muted: muted.present ? muted.value : this.muted,
    blocked: blocked.present ? blocked.value : this.blocked,
    truncatedAt: truncatedAt.present ? truncatedAt.value : this.truncatedAt,
    truncatedById: truncatedById.present ? truncatedById.value : this.truncatedById,
    autoTranslationEnabled: autoTranslationEnabled.present ? autoTranslationEnabled.value : this.autoTranslationEnabled,
    autoTranslationLanguage: autoTranslationLanguage.present
        ? autoTranslationLanguage.value
        : this.autoTranslationLanguage,
    custom: custom.present ? custom.value : this.custom,
  );
  ChannelEntity copyWithCompanion(ChannelsCompanion data) {
    return ChannelEntity(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      cid: data.cid.present ? data.cid.value : this.cid,
      ownCapabilities: data.ownCapabilities.present ? data.ownCapabilities.value : this.ownCapabilities,
      config: data.config.present ? data.config.value : this.config,
      frozen: data.frozen.present ? data.frozen.value : this.frozen,
      lastMessageAt: data.lastMessageAt.present ? data.lastMessageAt.value : this.lastMessageAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      memberCount: data.memberCount.present ? data.memberCount.value : this.memberCount,
      messageCount: data.messageCount.present ? data.messageCount.value : this.messageCount,
      activeMemberCount: data.activeMemberCount.present ? data.activeMemberCount.value : this.activeMemberCount,
      createdById: data.createdById.present ? data.createdById.value : this.createdById,
      filterTags: data.filterTags.present ? data.filterTags.value : this.filterTags,
      team: data.team.present ? data.team.value : this.team,
      disabled: data.disabled.present ? data.disabled.value : this.disabled,
      hidden: data.hidden.present ? data.hidden.value : this.hidden,
      muted: data.muted.present ? data.muted.value : this.muted,
      blocked: data.blocked.present ? data.blocked.value : this.blocked,
      truncatedAt: data.truncatedAt.present ? data.truncatedAt.value : this.truncatedAt,
      truncatedById: data.truncatedById.present ? data.truncatedById.value : this.truncatedById,
      autoTranslationEnabled: data.autoTranslationEnabled.present
          ? data.autoTranslationEnabled.value
          : this.autoTranslationEnabled,
      autoTranslationLanguage: data.autoTranslationLanguage.present
          ? data.autoTranslationLanguage.value
          : this.autoTranslationLanguage,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelEntity(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('cid: $cid, ')
          ..write('ownCapabilities: $ownCapabilities, ')
          ..write('config: $config, ')
          ..write('frozen: $frozen, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('memberCount: $memberCount, ')
          ..write('messageCount: $messageCount, ')
          ..write('activeMemberCount: $activeMemberCount, ')
          ..write('createdById: $createdById, ')
          ..write('filterTags: $filterTags, ')
          ..write('team: $team, ')
          ..write('disabled: $disabled, ')
          ..write('hidden: $hidden, ')
          ..write('muted: $muted, ')
          ..write('blocked: $blocked, ')
          ..write('truncatedAt: $truncatedAt, ')
          ..write('truncatedById: $truncatedById, ')
          ..write('autoTranslationEnabled: $autoTranslationEnabled, ')
          ..write('autoTranslationLanguage: $autoTranslationLanguage, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    type,
    cid,
    ownCapabilities,
    config,
    frozen,
    lastMessageAt,
    createdAt,
    updatedAt,
    deletedAt,
    memberCount,
    messageCount,
    activeMemberCount,
    createdById,
    filterTags,
    team,
    disabled,
    hidden,
    muted,
    blocked,
    truncatedAt,
    truncatedById,
    autoTranslationEnabled,
    autoTranslationLanguage,
    custom,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelEntity &&
          other.id == this.id &&
          other.type == this.type &&
          other.cid == this.cid &&
          other.ownCapabilities == this.ownCapabilities &&
          other.config == this.config &&
          other.frozen == this.frozen &&
          other.lastMessageAt == this.lastMessageAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedAt == this.deletedAt &&
          other.memberCount == this.memberCount &&
          other.messageCount == this.messageCount &&
          other.activeMemberCount == this.activeMemberCount &&
          other.createdById == this.createdById &&
          other.filterTags == this.filterTags &&
          other.team == this.team &&
          other.disabled == this.disabled &&
          other.hidden == this.hidden &&
          other.muted == this.muted &&
          other.blocked == this.blocked &&
          other.truncatedAt == this.truncatedAt &&
          other.truncatedById == this.truncatedById &&
          other.autoTranslationEnabled == this.autoTranslationEnabled &&
          other.autoTranslationLanguage == this.autoTranslationLanguage &&
          other.custom == this.custom);
}

class ChannelsCompanion extends UpdateCompanion<ChannelEntity> {
  final Value<String> id;
  final Value<String> type;
  final Value<String> cid;
  final Value<List<String>?> ownCapabilities;
  final Value<Map<String, dynamic>> config;
  final Value<bool> frozen;
  final Value<DateTime?> lastMessageAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<DateTime?> deletedAt;
  final Value<int> memberCount;
  final Value<int?> messageCount;
  final Value<int?> activeMemberCount;
  final Value<String?> createdById;
  final Value<List<String>?> filterTags;
  final Value<String?> team;
  final Value<bool?> disabled;
  final Value<bool?> hidden;
  final Value<bool?> muted;
  final Value<bool?> blocked;
  final Value<DateTime?> truncatedAt;
  final Value<String?> truncatedById;
  final Value<bool?> autoTranslationEnabled;
  final Value<String?> autoTranslationLanguage;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const ChannelsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.cid = const Value.absent(),
    this.ownCapabilities = const Value.absent(),
    this.config = const Value.absent(),
    this.frozen = const Value.absent(),
    this.lastMessageAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.memberCount = const Value.absent(),
    this.messageCount = const Value.absent(),
    this.activeMemberCount = const Value.absent(),
    this.createdById = const Value.absent(),
    this.filterTags = const Value.absent(),
    this.team = const Value.absent(),
    this.disabled = const Value.absent(),
    this.hidden = const Value.absent(),
    this.muted = const Value.absent(),
    this.blocked = const Value.absent(),
    this.truncatedAt = const Value.absent(),
    this.truncatedById = const Value.absent(),
    this.autoTranslationEnabled = const Value.absent(),
    this.autoTranslationLanguage = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChannelsCompanion.insert({
    required String id,
    required String type,
    required String cid,
    this.ownCapabilities = const Value.absent(),
    required Map<String, dynamic> config,
    this.frozen = const Value.absent(),
    this.lastMessageAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.memberCount = const Value.absent(),
    this.messageCount = const Value.absent(),
    this.activeMemberCount = const Value.absent(),
    this.createdById = const Value.absent(),
    this.filterTags = const Value.absent(),
    this.team = const Value.absent(),
    this.disabled = const Value.absent(),
    this.hidden = const Value.absent(),
    this.muted = const Value.absent(),
    this.blocked = const Value.absent(),
    this.truncatedAt = const Value.absent(),
    this.truncatedById = const Value.absent(),
    this.autoTranslationEnabled = const Value.absent(),
    this.autoTranslationLanguage = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       type = Value(type),
       cid = Value(cid),
       config = Value(config);
  static Insertable<ChannelEntity> createCustom({
    Expression<String>? id,
    Expression<String>? type,
    Expression<String>? cid,
    Expression<String>? ownCapabilities,
    Expression<String>? config,
    Expression<bool>? frozen,
    Expression<DateTime>? lastMessageAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? deletedAt,
    Expression<int>? memberCount,
    Expression<int>? messageCount,
    Expression<int>? activeMemberCount,
    Expression<String>? createdById,
    Expression<String>? filterTags,
    Expression<String>? team,
    Expression<bool>? disabled,
    Expression<bool>? hidden,
    Expression<bool>? muted,
    Expression<bool>? blocked,
    Expression<DateTime>? truncatedAt,
    Expression<String>? truncatedById,
    Expression<bool>? autoTranslationEnabled,
    Expression<String>? autoTranslationLanguage,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (cid != null) 'cid': cid,
      if (ownCapabilities != null) 'own_capabilities': ownCapabilities,
      if (config != null) 'config': config,
      if (frozen != null) 'frozen': frozen,
      if (lastMessageAt != null) 'last_message_at': lastMessageAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (memberCount != null) 'member_count': memberCount,
      if (messageCount != null) 'message_count': messageCount,
      if (activeMemberCount != null) 'active_member_count': activeMemberCount,
      if (createdById != null) 'created_by_id': createdById,
      if (filterTags != null) 'filter_tags': filterTags,
      if (team != null) 'team': team,
      if (disabled != null) 'disabled': disabled,
      if (hidden != null) 'hidden': hidden,
      if (muted != null) 'muted': muted,
      if (blocked != null) 'blocked': blocked,
      if (truncatedAt != null) 'truncated_at': truncatedAt,
      if (truncatedById != null) 'truncated_by_id': truncatedById,
      if (autoTranslationEnabled != null) 'auto_translation_enabled': autoTranslationEnabled,
      if (autoTranslationLanguage != null) 'auto_translation_language': autoTranslationLanguage,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChannelsCompanion copyWith({
    Value<String>? id,
    Value<String>? type,
    Value<String>? cid,
    Value<List<String>?>? ownCapabilities,
    Value<Map<String, dynamic>>? config,
    Value<bool>? frozen,
    Value<DateTime?>? lastMessageAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<DateTime?>? deletedAt,
    Value<int>? memberCount,
    Value<int?>? messageCount,
    Value<int?>? activeMemberCount,
    Value<String?>? createdById,
    Value<List<String>?>? filterTags,
    Value<String?>? team,
    Value<bool?>? disabled,
    Value<bool?>? hidden,
    Value<bool?>? muted,
    Value<bool?>? blocked,
    Value<DateTime?>? truncatedAt,
    Value<String?>? truncatedById,
    Value<bool?>? autoTranslationEnabled,
    Value<String?>? autoTranslationLanguage,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return ChannelsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      cid: cid ?? this.cid,
      ownCapabilities: ownCapabilities ?? this.ownCapabilities,
      config: config ?? this.config,
      frozen: frozen ?? this.frozen,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      memberCount: memberCount ?? this.memberCount,
      messageCount: messageCount ?? this.messageCount,
      activeMemberCount: activeMemberCount ?? this.activeMemberCount,
      createdById: createdById ?? this.createdById,
      filterTags: filterTags ?? this.filterTags,
      team: team ?? this.team,
      disabled: disabled ?? this.disabled,
      hidden: hidden ?? this.hidden,
      muted: muted ?? this.muted,
      blocked: blocked ?? this.blocked,
      truncatedAt: truncatedAt ?? this.truncatedAt,
      truncatedById: truncatedById ?? this.truncatedById,
      autoTranslationEnabled: autoTranslationEnabled ?? this.autoTranslationEnabled,
      autoTranslationLanguage: autoTranslationLanguage ?? this.autoTranslationLanguage,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (cid.present) {
      map['cid'] = Variable<String>(cid.value);
    }
    if (ownCapabilities.present) {
      map['own_capabilities'] = Variable<String>(
        $ChannelsTable.$converterownCapabilitiesn.toSql(ownCapabilities.value),
      );
    }
    if (config.present) {
      map['config'] = Variable<String>(
        $ChannelsTable.$converterconfig.toSql(config.value),
      );
    }
    if (frozen.present) {
      map['frozen'] = Variable<bool>(frozen.value);
    }
    if (lastMessageAt.present) {
      map['last_message_at'] = Variable<DateTime>(lastMessageAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (memberCount.present) {
      map['member_count'] = Variable<int>(memberCount.value);
    }
    if (messageCount.present) {
      map['message_count'] = Variable<int>(messageCount.value);
    }
    if (activeMemberCount.present) {
      map['active_member_count'] = Variable<int>(activeMemberCount.value);
    }
    if (createdById.present) {
      map['created_by_id'] = Variable<String>(createdById.value);
    }
    if (filterTags.present) {
      map['filter_tags'] = Variable<String>(
        $ChannelsTable.$converterfilterTagsn.toSql(filterTags.value),
      );
    }
    if (team.present) {
      map['team'] = Variable<String>(team.value);
    }
    if (disabled.present) {
      map['disabled'] = Variable<bool>(disabled.value);
    }
    if (hidden.present) {
      map['hidden'] = Variable<bool>(hidden.value);
    }
    if (muted.present) {
      map['muted'] = Variable<bool>(muted.value);
    }
    if (blocked.present) {
      map['blocked'] = Variable<bool>(blocked.value);
    }
    if (truncatedAt.present) {
      map['truncated_at'] = Variable<DateTime>(truncatedAt.value);
    }
    if (truncatedById.present) {
      map['truncated_by_id'] = Variable<String>(truncatedById.value);
    }
    if (autoTranslationEnabled.present) {
      map['auto_translation_enabled'] = Variable<bool>(
        autoTranslationEnabled.value,
      );
    }
    if (autoTranslationLanguage.present) {
      map['auto_translation_language'] = Variable<String>(
        autoTranslationLanguage.value,
      );
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $ChannelsTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('cid: $cid, ')
          ..write('ownCapabilities: $ownCapabilities, ')
          ..write('config: $config, ')
          ..write('frozen: $frozen, ')
          ..write('lastMessageAt: $lastMessageAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('memberCount: $memberCount, ')
          ..write('messageCount: $messageCount, ')
          ..write('activeMemberCount: $activeMemberCount, ')
          ..write('createdById: $createdById, ')
          ..write('filterTags: $filterTags, ')
          ..write('team: $team, ')
          ..write('disabled: $disabled, ')
          ..write('hidden: $hidden, ')
          ..write('muted: $muted, ')
          ..write('blocked: $blocked, ')
          ..write('truncatedAt: $truncatedAt, ')
          ..write('truncatedById: $truncatedById, ')
          ..write('autoTranslationEnabled: $autoTranslationEnabled, ')
          ..write('autoTranslationLanguage: $autoTranslationLanguage, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MessagesTable extends Messages with TableInfo<$MessagesTable, MessageEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageTextMeta = const VerificationMeta(
    'messageText',
  );
  @override
  late final GeneratedColumn<String> messageText = GeneratedColumn<String>(
    'message_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> attachments = GeneratedColumn<String>(
    'attachments',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($MessagesTable.$converterattachments);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('regular'),
  );
  static const VerificationMeta _mentionedChannelMeta = const VerificationMeta(
    'mentionedChannel',
  );
  @override
  late final GeneratedColumn<bool> mentionedChannel = GeneratedColumn<bool>(
    'mentioned_channel',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mentioned_channel" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedGroupIds = GeneratedColumn<String>(
    'mentioned_group_ids',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($MessagesTable.$convertermentionedGroupIdsn);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedGroups = GeneratedColumn<String>(
    'mentioned_groups',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($MessagesTable.$convertermentionedGroupsn);
  static const VerificationMeta _mentionedHereMeta = const VerificationMeta(
    'mentionedHere',
  );
  @override
  late final GeneratedColumn<bool> mentionedHere = GeneratedColumn<bool>(
    'mentioned_here',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mentioned_here" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedRoles = GeneratedColumn<String>(
    'mentioned_roles',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($MessagesTable.$convertermentionedRolesn);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> mentionedUsers = GeneratedColumn<String>(
    'mentioned_users',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($MessagesTable.$convertermentionedUsers);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, ReactionGroup>?, String> reactionGroups =
      GeneratedColumn<String>(
        'reaction_groups',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, ReactionGroup>?>(
        $MessagesTable.$converterreactionGroupsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<MessageMarkType, MarkGroup>?, String> markGroups =
      GeneratedColumn<String>(
        'mark_groups',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<MessageMarkType, MarkGroup>?>(
        $MessagesTable.$convertermarkGroupsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> ownMarks = GeneratedColumn<String>(
    'own_marks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($MessagesTable.$converterownMarksn);
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quotedMessageIdMeta = const VerificationMeta(
    'quotedMessageId',
  );
  @override
  late final GeneratedColumn<String> quotedMessageId = GeneratedColumn<String>(
    'quoted_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollIdMeta = const VerificationMeta('pollId');
  @override
  late final GeneratedColumn<String> pollId = GeneratedColumn<String>(
    'poll_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _replyCountMeta = const VerificationMeta(
    'replyCount',
  );
  @override
  late final GeneratedColumn<int> replyCount = GeneratedColumn<int>(
    'reply_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _showInChannelMeta = const VerificationMeta(
    'showInChannel',
  );
  @override
  late final GeneratedColumn<bool> showInChannel = GeneratedColumn<bool>(
    'show_in_channel',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_in_channel" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shadowedMeta = const VerificationMeta(
    'shadowed',
  );
  @override
  late final GeneratedColumn<bool> shadowed = GeneratedColumn<bool>(
    'shadowed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shadowed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _silentMeta = const VerificationMeta('silent');
  @override
  late final GeneratedColumn<bool> silent = GeneratedColumn<bool>(
    'silent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("silent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localCreatedAtMeta = const VerificationMeta(
    'localCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localCreatedAt = GeneratedColumn<DateTime>(
    'local_created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteCreatedAtMeta = const VerificationMeta(
    'remoteCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteCreatedAt = GeneratedColumn<DateTime>(
    'remote_created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt = GeneratedColumn<DateTime>(
    'local_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteUpdatedAtMeta = const VerificationMeta(
    'remoteUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteUpdatedAt = GeneratedColumn<DateTime>(
    'remote_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localDeletedAtMeta = const VerificationMeta(
    'localDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localDeletedAt = GeneratedColumn<DateTime>(
    'local_deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteDeletedAtMeta = const VerificationMeta(
    'remoteDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteDeletedAt = GeneratedColumn<DateTime>(
    'remote_deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedForMeMeta = const VerificationMeta(
    'deletedForMe',
  );
  @override
  late final GeneratedColumn<bool> deletedForMe = GeneratedColumn<bool>(
    'deleted_for_me',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted_for_me" IN (0, 1))',
    ),
  );
  static const VerificationMeta _messageTextUpdatedAtMeta = const VerificationMeta('messageTextUpdatedAt');
  @override
  late final GeneratedColumn<DateTime> messageTextUpdatedAt = GeneratedColumn<DateTime>(
    'message_text_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _channelRoleMeta = const VerificationMeta(
    'channelRole',
  );
  @override
  late final GeneratedColumn<String> channelRole = GeneratedColumn<String>(
    'channel_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedMeta = const VerificationMeta('pinned');
  @override
  late final GeneratedColumn<bool> pinned = GeneratedColumn<bool>(
    'pinned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pinnedAtMeta = const VerificationMeta(
    'pinnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pinnedAt = GeneratedColumn<DateTime>(
    'pinned_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinExpiresMeta = const VerificationMeta(
    'pinExpires',
  );
  @override
  late final GeneratedColumn<DateTime> pinExpires = GeneratedColumn<DateTime>(
    'pin_expires',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedByUserIdMeta = const VerificationMeta(
    'pinnedByUserId',
  );
  @override
  late final GeneratedColumn<String> pinnedByUserId = GeneratedColumn<String>(
    'pinned_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (cid) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> i18n = GeneratedColumn<String>(
    'i18n',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, String>?>($MessagesTable.$converteri18n);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> restrictedVisibility =
      GeneratedColumn<String>(
        'restricted_visibility',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $MessagesTable.$converterrestrictedVisibilityn,
      );
  static const VerificationMeta _htmlMeta = const VerificationMeta('html');
  @override
  late final GeneratedColumn<String> html = GeneratedColumn<String>(
    'html',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mmlMeta = const VerificationMeta('mml');
  @override
  late final GeneratedColumn<String> mml = GeneratedColumn<String>(
    'mml',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedReplyCountMeta = const VerificationMeta(
    'deletedReplyCount',
  );
  @override
  late final GeneratedColumn<int> deletedReplyCount = GeneratedColumn<int>(
    'deleted_reply_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($MessagesTable.$convertercustomn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageText,
    attachments,
    state,
    type,
    mentionedChannel,
    mentionedGroupIds,
    mentionedGroups,
    mentionedHere,
    mentionedRoles,
    mentionedUsers,
    reactionGroups,
    markGroups,
    ownMarks,
    parentId,
    quotedMessageId,
    pollId,
    replyCount,
    showInChannel,
    shadowed,
    silent,
    command,
    localCreatedAt,
    remoteCreatedAt,
    localUpdatedAt,
    remoteUpdatedAt,
    localDeletedAt,
    remoteDeletedAt,
    deletedForMe,
    messageTextUpdatedAt,
    userId,
    channelRole,
    pinned,
    pinnedAt,
    pinExpires,
    pinnedByUserId,
    channelCid,
    i18n,
    restrictedVisibility,
    html,
    mml,
    deletedReplyCount,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<MessageEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('message_text')) {
      context.handle(
        _messageTextMeta,
        messageText.isAcceptableOrUnknown(
          data['message_text']!,
          _messageTextMeta,
        ),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('mentioned_channel')) {
      context.handle(
        _mentionedChannelMeta,
        mentionedChannel.isAcceptableOrUnknown(
          data['mentioned_channel']!,
          _mentionedChannelMeta,
        ),
      );
    }
    if (data.containsKey('mentioned_here')) {
      context.handle(
        _mentionedHereMeta,
        mentionedHere.isAcceptableOrUnknown(
          data['mentioned_here']!,
          _mentionedHereMeta,
        ),
      );
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('quoted_message_id')) {
      context.handle(
        _quotedMessageIdMeta,
        quotedMessageId.isAcceptableOrUnknown(
          data['quoted_message_id']!,
          _quotedMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('poll_id')) {
      context.handle(
        _pollIdMeta,
        pollId.isAcceptableOrUnknown(data['poll_id']!, _pollIdMeta),
      );
    }
    if (data.containsKey('reply_count')) {
      context.handle(
        _replyCountMeta,
        replyCount.isAcceptableOrUnknown(data['reply_count']!, _replyCountMeta),
      );
    }
    if (data.containsKey('show_in_channel')) {
      context.handle(
        _showInChannelMeta,
        showInChannel.isAcceptableOrUnknown(
          data['show_in_channel']!,
          _showInChannelMeta,
        ),
      );
    }
    if (data.containsKey('shadowed')) {
      context.handle(
        _shadowedMeta,
        shadowed.isAcceptableOrUnknown(data['shadowed']!, _shadowedMeta),
      );
    }
    if (data.containsKey('silent')) {
      context.handle(
        _silentMeta,
        silent.isAcceptableOrUnknown(data['silent']!, _silentMeta),
      );
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    }
    if (data.containsKey('local_created_at')) {
      context.handle(
        _localCreatedAtMeta,
        localCreatedAt.isAcceptableOrUnknown(
          data['local_created_at']!,
          _localCreatedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_created_at')) {
      context.handle(
        _remoteCreatedAtMeta,
        remoteCreatedAt.isAcceptableOrUnknown(
          data['remote_created_at']!,
          _remoteCreatedAtMeta,
        ),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_updated_at')) {
      context.handle(
        _remoteUpdatedAtMeta,
        remoteUpdatedAt.isAcceptableOrUnknown(
          data['remote_updated_at']!,
          _remoteUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('local_deleted_at')) {
      context.handle(
        _localDeletedAtMeta,
        localDeletedAt.isAcceptableOrUnknown(
          data['local_deleted_at']!,
          _localDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_deleted_at')) {
      context.handle(
        _remoteDeletedAtMeta,
        remoteDeletedAt.isAcceptableOrUnknown(
          data['remote_deleted_at']!,
          _remoteDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_for_me')) {
      context.handle(
        _deletedForMeMeta,
        deletedForMe.isAcceptableOrUnknown(
          data['deleted_for_me']!,
          _deletedForMeMeta,
        ),
      );
    }
    if (data.containsKey('message_text_updated_at')) {
      context.handle(
        _messageTextUpdatedAtMeta,
        messageTextUpdatedAt.isAcceptableOrUnknown(
          data['message_text_updated_at']!,
          _messageTextUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('channel_role')) {
      context.handle(
        _channelRoleMeta,
        channelRole.isAcceptableOrUnknown(
          data['channel_role']!,
          _channelRoleMeta,
        ),
      );
    }
    if (data.containsKey('pinned')) {
      context.handle(
        _pinnedMeta,
        pinned.isAcceptableOrUnknown(data['pinned']!, _pinnedMeta),
      );
    }
    if (data.containsKey('pinned_at')) {
      context.handle(
        _pinnedAtMeta,
        pinnedAt.isAcceptableOrUnknown(data['pinned_at']!, _pinnedAtMeta),
      );
    }
    if (data.containsKey('pin_expires')) {
      context.handle(
        _pinExpiresMeta,
        pinExpires.isAcceptableOrUnknown(data['pin_expires']!, _pinExpiresMeta),
      );
    }
    if (data.containsKey('pinned_by_user_id')) {
      context.handle(
        _pinnedByUserIdMeta,
        pinnedByUserId.isAcceptableOrUnknown(
          data['pinned_by_user_id']!,
          _pinnedByUserIdMeta,
        ),
      );
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    if (data.containsKey('html')) {
      context.handle(
        _htmlMeta,
        html.isAcceptableOrUnknown(data['html']!, _htmlMeta),
      );
    }
    if (data.containsKey('mml')) {
      context.handle(
        _mmlMeta,
        mml.isAcceptableOrUnknown(data['mml']!, _mmlMeta),
      );
    }
    if (data.containsKey('deleted_reply_count')) {
      context.handle(
        _deletedReplyCountMeta,
        deletedReplyCount.isAcceptableOrUnknown(
          data['deleted_reply_count']!,
          _deletedReplyCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  MessageEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MessageEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messageText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_text'],
      ),
      attachments: $MessagesTable.$converterattachments.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attachments'],
        )!,
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      mentionedChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mentioned_channel'],
      ),
      mentionedGroupIds: $MessagesTable.$convertermentionedGroupIdsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_group_ids'],
        ),
      ),
      mentionedGroups: $MessagesTable.$convertermentionedGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_groups'],
        ),
      ),
      mentionedHere: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mentioned_here'],
      ),
      mentionedRoles: $MessagesTable.$convertermentionedRolesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_roles'],
        ),
      ),
      mentionedUsers: $MessagesTable.$convertermentionedUsers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_users'],
        )!,
      ),
      reactionGroups: $MessagesTable.$converterreactionGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}reaction_groups'],
        ),
      ),
      markGroups: $MessagesTable.$convertermarkGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mark_groups'],
        ),
      ),
      ownMarks: $MessagesTable.$converterownMarksn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}own_marks'],
        ),
      ),
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      quotedMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quoted_message_id'],
      ),
      pollId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_id'],
      ),
      replyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reply_count'],
      ),
      showInChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_in_channel'],
      ),
      shadowed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shadowed'],
      )!,
      silent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}silent'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      ),
      localCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_created_at'],
      ),
      remoteCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_created_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      ),
      remoteUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_updated_at'],
      ),
      localDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_deleted_at'],
      ),
      remoteDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_deleted_at'],
      ),
      deletedForMe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted_for_me'],
      ),
      messageTextUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}message_text_updated_at'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      channelRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_role'],
      ),
      pinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned'],
      )!,
      pinnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pinned_at'],
      ),
      pinExpires: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pin_expires'],
      ),
      pinnedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pinned_by_user_id'],
      ),
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
      i18n: $MessagesTable.$converteri18n.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}i18n'],
        ),
      ),
      restrictedVisibility: $MessagesTable.$converterrestrictedVisibilityn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}restricted_visibility'],
        ),
      ),
      html: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}html'],
      ),
      mml: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mml'],
      ),
      deletedReplyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_reply_count'],
      ),
      custom: $MessagesTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $MessagesTable createAlias(String alias) {
    return $MessagesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterattachments = ListConverter<String>();
  static TypeConverter<List<String>, String> $convertermentionedGroupIds = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedGroupIdsn = NullAwareTypeConverter.wrap(
    $convertermentionedGroupIds,
  );
  static TypeConverter<List<String>, String> $convertermentionedGroups = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedGroupsn = NullAwareTypeConverter.wrap(
    $convertermentionedGroups,
  );
  static TypeConverter<List<String>, String> $convertermentionedRoles = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedRolesn = NullAwareTypeConverter.wrap(
    $convertermentionedRoles,
  );
  static TypeConverter<List<String>, String> $convertermentionedUsers = ListConverter<String>();
  static TypeConverter<Map<String, ReactionGroup>, String> $converterreactionGroups = ReactionGroupsConverter();
  static TypeConverter<Map<String, ReactionGroup>?, String?> $converterreactionGroupsn = NullAwareTypeConverter.wrap(
    $converterreactionGroups,
  );
  static TypeConverter<Map<MessageMarkType, MarkGroup>, String> $convertermarkGroups = MarkGroupsConverter();
  static TypeConverter<Map<MessageMarkType, MarkGroup>?, String?> $convertermarkGroupsn = NullAwareTypeConverter.wrap(
    $convertermarkGroups,
  );
  static TypeConverter<List<String>, String> $converterownMarks = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterownMarksn = NullAwareTypeConverter.wrap($converterownMarks);
  static TypeConverter<Map<String, String>?, String?> $converteri18n = NullableMapConverter<String>();
  static TypeConverter<List<String>, String> $converterrestrictedVisibility = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterrestrictedVisibilityn = NullAwareTypeConverter.wrap(
    $converterrestrictedVisibility,
  );
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class MessageEntity extends DataClass implements Insertable<MessageEntity> {
  /// The message id
  final String id;

  /// The text of this message
  final String? messageText;

  /// The list of attachments, either provided by the user
  /// or generated from a command or as a result of URL scraping.
  final List<String> attachments;

  /// The current state of the message.
  final String state;

  /// The message type
  final String type;

  /// True if the message contains a "@channel" mention.
  final bool? mentionedChannel;

  /// The list of group ids mentioned in the message.
  final List<String>? mentionedGroupIds;

  /// The list of groups mentioned in the message,
  /// hydrated by the server from [mentionedGroupIds].
  final List<String>? mentionedGroups;

  /// True if the message contains a "@here" mention.
  final bool? mentionedHere;

  /// The list of roles mentioned in the message.
  final List<String>? mentionedRoles;

  /// The list of user mentioned in the message
  final List<String> mentionedUsers;

  /// A map describing the reaction group for every reaction
  final Map<String, ReactionGroup>? reactionGroups;

  /// The users who marked the message, by mark type.
  final Map<MessageMarkType, MarkGroup>? markGroups;

  /// The marks the current user put on the message.
  final List<String>? ownMarks;

  /// The ID of the parent message, if the message is a thread reply.
  final String? parentId;

  /// The ID of the quoted message, if the message is a quoted reply.
  final String? quotedMessageId;

  /// The ID of the poll, if the message is a poll.
  final String? pollId;

  /// Number of replies for this message.
  final int? replyCount;

  /// Check if this message needs to show in the channel.
  final bool? showInChannel;

  /// If true the message is shadowed
  final bool shadowed;

  /// If true the message is silent
  final bool silent;

  /// A used command name.
  final String? command;

  /// The DateTime on which the message was created on the client.
  final DateTime? localCreatedAt;

  /// The DateTime on which the message was created on the server.
  final DateTime? remoteCreatedAt;

  /// The DateTime on which the message was updated on the client.
  final DateTime? localUpdatedAt;

  /// The DateTime on which the message was updated on the server.
  final DateTime? remoteUpdatedAt;

  /// The DateTime on which the message was deleted on the client.
  final DateTime? localDeletedAt;

  /// The DateTime on which the message was deleted on the server.
  final DateTime? remoteDeletedAt;

  /// Whether the message was deleted only for the current user.
  final bool? deletedForMe;

  /// The DateTime at which the message text was edited
  final DateTime? messageTextUpdatedAt;

  /// Id of the User who sent the message
  final String? userId;

  /// The channel role of the user who sent the message
  final String? channelRole;

  /// Whether the message is pinned or not
  final bool pinned;

  /// The DateTime at which the message was pinned
  final DateTime? pinnedAt;

  /// The DateTime on which the message pin expires
  final DateTime? pinExpires;

  /// Id of the User who pinned the message
  final String? pinnedByUserId;

  /// The channel cid of which this message is part of
  final String channelCid;

  /// A Map of [messageText] translations.
  final Map<String, String>? i18n;

  /// The list of user ids that should be able to see the message.
  final List<String>? restrictedVisibility;

  /// The message rendered as HTML.
  final String? html;

  /// The message markup language (MML) source of the message.
  final String? mml;

  /// The number of replies to the message that were deleted.
  final int? deletedReplyCount;

  /// Custom data attached to the message.
  final Map<String, dynamic>? custom;
  const MessageEntity({
    required this.id,
    this.messageText,
    required this.attachments,
    required this.state,
    required this.type,
    this.mentionedChannel,
    this.mentionedGroupIds,
    this.mentionedGroups,
    this.mentionedHere,
    this.mentionedRoles,
    required this.mentionedUsers,
    this.reactionGroups,
    this.markGroups,
    this.ownMarks,
    this.parentId,
    this.quotedMessageId,
    this.pollId,
    this.replyCount,
    this.showInChannel,
    required this.shadowed,
    required this.silent,
    this.command,
    this.localCreatedAt,
    this.remoteCreatedAt,
    this.localUpdatedAt,
    this.remoteUpdatedAt,
    this.localDeletedAt,
    this.remoteDeletedAt,
    this.deletedForMe,
    this.messageTextUpdatedAt,
    this.userId,
    this.channelRole,
    required this.pinned,
    this.pinnedAt,
    this.pinExpires,
    this.pinnedByUserId,
    required this.channelCid,
    this.i18n,
    this.restrictedVisibility,
    this.html,
    this.mml,
    this.deletedReplyCount,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || messageText != null) {
      map['message_text'] = Variable<String>(messageText);
    }
    {
      map['attachments'] = Variable<String>(
        $MessagesTable.$converterattachments.toSql(attachments),
      );
    }
    map['state'] = Variable<String>(state);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || mentionedChannel != null) {
      map['mentioned_channel'] = Variable<bool>(mentionedChannel);
    }
    if (!nullToAbsent || mentionedGroupIds != null) {
      map['mentioned_group_ids'] = Variable<String>(
        $MessagesTable.$convertermentionedGroupIdsn.toSql(mentionedGroupIds),
      );
    }
    if (!nullToAbsent || mentionedGroups != null) {
      map['mentioned_groups'] = Variable<String>(
        $MessagesTable.$convertermentionedGroupsn.toSql(mentionedGroups),
      );
    }
    if (!nullToAbsent || mentionedHere != null) {
      map['mentioned_here'] = Variable<bool>(mentionedHere);
    }
    if (!nullToAbsent || mentionedRoles != null) {
      map['mentioned_roles'] = Variable<String>(
        $MessagesTable.$convertermentionedRolesn.toSql(mentionedRoles),
      );
    }
    {
      map['mentioned_users'] = Variable<String>(
        $MessagesTable.$convertermentionedUsers.toSql(mentionedUsers),
      );
    }
    if (!nullToAbsent || reactionGroups != null) {
      map['reaction_groups'] = Variable<String>(
        $MessagesTable.$converterreactionGroupsn.toSql(reactionGroups),
      );
    }
    if (!nullToAbsent || markGroups != null) {
      map['mark_groups'] = Variable<String>(
        $MessagesTable.$convertermarkGroupsn.toSql(markGroups),
      );
    }
    if (!nullToAbsent || ownMarks != null) {
      map['own_marks'] = Variable<String>(
        $MessagesTable.$converterownMarksn.toSql(ownMarks),
      );
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || quotedMessageId != null) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId);
    }
    if (!nullToAbsent || pollId != null) {
      map['poll_id'] = Variable<String>(pollId);
    }
    if (!nullToAbsent || replyCount != null) {
      map['reply_count'] = Variable<int>(replyCount);
    }
    if (!nullToAbsent || showInChannel != null) {
      map['show_in_channel'] = Variable<bool>(showInChannel);
    }
    map['shadowed'] = Variable<bool>(shadowed);
    map['silent'] = Variable<bool>(silent);
    if (!nullToAbsent || command != null) {
      map['command'] = Variable<String>(command);
    }
    if (!nullToAbsent || localCreatedAt != null) {
      map['local_created_at'] = Variable<DateTime>(localCreatedAt);
    }
    if (!nullToAbsent || remoteCreatedAt != null) {
      map['remote_created_at'] = Variable<DateTime>(remoteCreatedAt);
    }
    if (!nullToAbsent || localUpdatedAt != null) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    }
    if (!nullToAbsent || remoteUpdatedAt != null) {
      map['remote_updated_at'] = Variable<DateTime>(remoteUpdatedAt);
    }
    if (!nullToAbsent || localDeletedAt != null) {
      map['local_deleted_at'] = Variable<DateTime>(localDeletedAt);
    }
    if (!nullToAbsent || remoteDeletedAt != null) {
      map['remote_deleted_at'] = Variable<DateTime>(remoteDeletedAt);
    }
    if (!nullToAbsent || deletedForMe != null) {
      map['deleted_for_me'] = Variable<bool>(deletedForMe);
    }
    if (!nullToAbsent || messageTextUpdatedAt != null) {
      map['message_text_updated_at'] = Variable<DateTime>(messageTextUpdatedAt);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || channelRole != null) {
      map['channel_role'] = Variable<String>(channelRole);
    }
    map['pinned'] = Variable<bool>(pinned);
    if (!nullToAbsent || pinnedAt != null) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt);
    }
    if (!nullToAbsent || pinExpires != null) {
      map['pin_expires'] = Variable<DateTime>(pinExpires);
    }
    if (!nullToAbsent || pinnedByUserId != null) {
      map['pinned_by_user_id'] = Variable<String>(pinnedByUserId);
    }
    map['channel_cid'] = Variable<String>(channelCid);
    if (!nullToAbsent || i18n != null) {
      map['i18n'] = Variable<String>($MessagesTable.$converteri18n.toSql(i18n));
    }
    if (!nullToAbsent || restrictedVisibility != null) {
      map['restricted_visibility'] = Variable<String>(
        $MessagesTable.$converterrestrictedVisibilityn.toSql(
          restrictedVisibility,
        ),
      );
    }
    if (!nullToAbsent || html != null) {
      map['html'] = Variable<String>(html);
    }
    if (!nullToAbsent || mml != null) {
      map['mml'] = Variable<String>(mml);
    }
    if (!nullToAbsent || deletedReplyCount != null) {
      map['deleted_reply_count'] = Variable<int>(deletedReplyCount);
    }
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $MessagesTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory MessageEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MessageEntity(
      id: serializer.fromJson<String>(json['id']),
      messageText: serializer.fromJson<String?>(json['messageText']),
      attachments: serializer.fromJson<List<String>>(json['attachments']),
      state: serializer.fromJson<String>(json['state']),
      type: serializer.fromJson<String>(json['type']),
      mentionedChannel: serializer.fromJson<bool?>(json['mentionedChannel']),
      mentionedGroupIds: serializer.fromJson<List<String>?>(
        json['mentionedGroupIds'],
      ),
      mentionedGroups: serializer.fromJson<List<String>?>(
        json['mentionedGroups'],
      ),
      mentionedHere: serializer.fromJson<bool?>(json['mentionedHere']),
      mentionedRoles: serializer.fromJson<List<String>?>(
        json['mentionedRoles'],
      ),
      mentionedUsers: serializer.fromJson<List<String>>(json['mentionedUsers']),
      reactionGroups: serializer.fromJson<Map<String, ReactionGroup>?>(
        json['reactionGroups'],
      ),
      markGroups: serializer.fromJson<Map<MessageMarkType, MarkGroup>?>(
        json['markGroups'],
      ),
      ownMarks: serializer.fromJson<List<String>?>(json['ownMarks']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      quotedMessageId: serializer.fromJson<String?>(json['quotedMessageId']),
      pollId: serializer.fromJson<String?>(json['pollId']),
      replyCount: serializer.fromJson<int?>(json['replyCount']),
      showInChannel: serializer.fromJson<bool?>(json['showInChannel']),
      shadowed: serializer.fromJson<bool>(json['shadowed']),
      silent: serializer.fromJson<bool>(json['silent']),
      command: serializer.fromJson<String?>(json['command']),
      localCreatedAt: serializer.fromJson<DateTime?>(json['localCreatedAt']),
      remoteCreatedAt: serializer.fromJson<DateTime?>(json['remoteCreatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime?>(json['localUpdatedAt']),
      remoteUpdatedAt: serializer.fromJson<DateTime?>(json['remoteUpdatedAt']),
      localDeletedAt: serializer.fromJson<DateTime?>(json['localDeletedAt']),
      remoteDeletedAt: serializer.fromJson<DateTime?>(json['remoteDeletedAt']),
      deletedForMe: serializer.fromJson<bool?>(json['deletedForMe']),
      messageTextUpdatedAt: serializer.fromJson<DateTime?>(
        json['messageTextUpdatedAt'],
      ),
      userId: serializer.fromJson<String?>(json['userId']),
      channelRole: serializer.fromJson<String?>(json['channelRole']),
      pinned: serializer.fromJson<bool>(json['pinned']),
      pinnedAt: serializer.fromJson<DateTime?>(json['pinnedAt']),
      pinExpires: serializer.fromJson<DateTime?>(json['pinExpires']),
      pinnedByUserId: serializer.fromJson<String?>(json['pinnedByUserId']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
      i18n: serializer.fromJson<Map<String, String>?>(json['i18n']),
      restrictedVisibility: serializer.fromJson<List<String>?>(
        json['restrictedVisibility'],
      ),
      html: serializer.fromJson<String?>(json['html']),
      mml: serializer.fromJson<String?>(json['mml']),
      deletedReplyCount: serializer.fromJson<int?>(json['deletedReplyCount']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messageText': serializer.toJson<String?>(messageText),
      'attachments': serializer.toJson<List<String>>(attachments),
      'state': serializer.toJson<String>(state),
      'type': serializer.toJson<String>(type),
      'mentionedChannel': serializer.toJson<bool?>(mentionedChannel),
      'mentionedGroupIds': serializer.toJson<List<String>?>(mentionedGroupIds),
      'mentionedGroups': serializer.toJson<List<String>?>(mentionedGroups),
      'mentionedHere': serializer.toJson<bool?>(mentionedHere),
      'mentionedRoles': serializer.toJson<List<String>?>(mentionedRoles),
      'mentionedUsers': serializer.toJson<List<String>>(mentionedUsers),
      'reactionGroups': serializer.toJson<Map<String, ReactionGroup>?>(
        reactionGroups,
      ),
      'markGroups': serializer.toJson<Map<MessageMarkType, MarkGroup>?>(
        markGroups,
      ),
      'ownMarks': serializer.toJson<List<String>?>(ownMarks),
      'parentId': serializer.toJson<String?>(parentId),
      'quotedMessageId': serializer.toJson<String?>(quotedMessageId),
      'pollId': serializer.toJson<String?>(pollId),
      'replyCount': serializer.toJson<int?>(replyCount),
      'showInChannel': serializer.toJson<bool?>(showInChannel),
      'shadowed': serializer.toJson<bool>(shadowed),
      'silent': serializer.toJson<bool>(silent),
      'command': serializer.toJson<String?>(command),
      'localCreatedAt': serializer.toJson<DateTime?>(localCreatedAt),
      'remoteCreatedAt': serializer.toJson<DateTime?>(remoteCreatedAt),
      'localUpdatedAt': serializer.toJson<DateTime?>(localUpdatedAt),
      'remoteUpdatedAt': serializer.toJson<DateTime?>(remoteUpdatedAt),
      'localDeletedAt': serializer.toJson<DateTime?>(localDeletedAt),
      'remoteDeletedAt': serializer.toJson<DateTime?>(remoteDeletedAt),
      'deletedForMe': serializer.toJson<bool?>(deletedForMe),
      'messageTextUpdatedAt': serializer.toJson<DateTime?>(
        messageTextUpdatedAt,
      ),
      'userId': serializer.toJson<String?>(userId),
      'channelRole': serializer.toJson<String?>(channelRole),
      'pinned': serializer.toJson<bool>(pinned),
      'pinnedAt': serializer.toJson<DateTime?>(pinnedAt),
      'pinExpires': serializer.toJson<DateTime?>(pinExpires),
      'pinnedByUserId': serializer.toJson<String?>(pinnedByUserId),
      'channelCid': serializer.toJson<String>(channelCid),
      'i18n': serializer.toJson<Map<String, String>?>(i18n),
      'restrictedVisibility': serializer.toJson<List<String>?>(
        restrictedVisibility,
      ),
      'html': serializer.toJson<String?>(html),
      'mml': serializer.toJson<String?>(mml),
      'deletedReplyCount': serializer.toJson<int?>(deletedReplyCount),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  MessageEntity copyWith({
    String? id,
    Value<String?> messageText = const Value.absent(),
    List<String>? attachments,
    String? state,
    String? type,
    Value<bool?> mentionedChannel = const Value.absent(),
    Value<List<String>?> mentionedGroupIds = const Value.absent(),
    Value<List<String>?> mentionedGroups = const Value.absent(),
    Value<bool?> mentionedHere = const Value.absent(),
    Value<List<String>?> mentionedRoles = const Value.absent(),
    List<String>? mentionedUsers,
    Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
    Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
    Value<List<String>?> ownMarks = const Value.absent(),
    Value<String?> parentId = const Value.absent(),
    Value<String?> quotedMessageId = const Value.absent(),
    Value<String?> pollId = const Value.absent(),
    Value<int?> replyCount = const Value.absent(),
    Value<bool?> showInChannel = const Value.absent(),
    bool? shadowed,
    bool? silent,
    Value<String?> command = const Value.absent(),
    Value<DateTime?> localCreatedAt = const Value.absent(),
    Value<DateTime?> remoteCreatedAt = const Value.absent(),
    Value<DateTime?> localUpdatedAt = const Value.absent(),
    Value<DateTime?> remoteUpdatedAt = const Value.absent(),
    Value<DateTime?> localDeletedAt = const Value.absent(),
    Value<DateTime?> remoteDeletedAt = const Value.absent(),
    Value<bool?> deletedForMe = const Value.absent(),
    Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    Value<String?> channelRole = const Value.absent(),
    bool? pinned,
    Value<DateTime?> pinnedAt = const Value.absent(),
    Value<DateTime?> pinExpires = const Value.absent(),
    Value<String?> pinnedByUserId = const Value.absent(),
    String? channelCid,
    Value<Map<String, String>?> i18n = const Value.absent(),
    Value<List<String>?> restrictedVisibility = const Value.absent(),
    Value<String?> html = const Value.absent(),
    Value<String?> mml = const Value.absent(),
    Value<int?> deletedReplyCount = const Value.absent(),
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => MessageEntity(
    id: id ?? this.id,
    messageText: messageText.present ? messageText.value : this.messageText,
    attachments: attachments ?? this.attachments,
    state: state ?? this.state,
    type: type ?? this.type,
    mentionedChannel: mentionedChannel.present ? mentionedChannel.value : this.mentionedChannel,
    mentionedGroupIds: mentionedGroupIds.present ? mentionedGroupIds.value : this.mentionedGroupIds,
    mentionedGroups: mentionedGroups.present ? mentionedGroups.value : this.mentionedGroups,
    mentionedHere: mentionedHere.present ? mentionedHere.value : this.mentionedHere,
    mentionedRoles: mentionedRoles.present ? mentionedRoles.value : this.mentionedRoles,
    mentionedUsers: mentionedUsers ?? this.mentionedUsers,
    reactionGroups: reactionGroups.present ? reactionGroups.value : this.reactionGroups,
    markGroups: markGroups.present ? markGroups.value : this.markGroups,
    ownMarks: ownMarks.present ? ownMarks.value : this.ownMarks,
    parentId: parentId.present ? parentId.value : this.parentId,
    quotedMessageId: quotedMessageId.present ? quotedMessageId.value : this.quotedMessageId,
    pollId: pollId.present ? pollId.value : this.pollId,
    replyCount: replyCount.present ? replyCount.value : this.replyCount,
    showInChannel: showInChannel.present ? showInChannel.value : this.showInChannel,
    shadowed: shadowed ?? this.shadowed,
    silent: silent ?? this.silent,
    command: command.present ? command.value : this.command,
    localCreatedAt: localCreatedAt.present ? localCreatedAt.value : this.localCreatedAt,
    remoteCreatedAt: remoteCreatedAt.present ? remoteCreatedAt.value : this.remoteCreatedAt,
    localUpdatedAt: localUpdatedAt.present ? localUpdatedAt.value : this.localUpdatedAt,
    remoteUpdatedAt: remoteUpdatedAt.present ? remoteUpdatedAt.value : this.remoteUpdatedAt,
    localDeletedAt: localDeletedAt.present ? localDeletedAt.value : this.localDeletedAt,
    remoteDeletedAt: remoteDeletedAt.present ? remoteDeletedAt.value : this.remoteDeletedAt,
    deletedForMe: deletedForMe.present ? deletedForMe.value : this.deletedForMe,
    messageTextUpdatedAt: messageTextUpdatedAt.present ? messageTextUpdatedAt.value : this.messageTextUpdatedAt,
    userId: userId.present ? userId.value : this.userId,
    channelRole: channelRole.present ? channelRole.value : this.channelRole,
    pinned: pinned ?? this.pinned,
    pinnedAt: pinnedAt.present ? pinnedAt.value : this.pinnedAt,
    pinExpires: pinExpires.present ? pinExpires.value : this.pinExpires,
    pinnedByUserId: pinnedByUserId.present ? pinnedByUserId.value : this.pinnedByUserId,
    channelCid: channelCid ?? this.channelCid,
    i18n: i18n.present ? i18n.value : this.i18n,
    restrictedVisibility: restrictedVisibility.present ? restrictedVisibility.value : this.restrictedVisibility,
    html: html.present ? html.value : this.html,
    mml: mml.present ? mml.value : this.mml,
    deletedReplyCount: deletedReplyCount.present ? deletedReplyCount.value : this.deletedReplyCount,
    custom: custom.present ? custom.value : this.custom,
  );
  MessageEntity copyWithCompanion(MessagesCompanion data) {
    return MessageEntity(
      id: data.id.present ? data.id.value : this.id,
      messageText: data.messageText.present ? data.messageText.value : this.messageText,
      attachments: data.attachments.present ? data.attachments.value : this.attachments,
      state: data.state.present ? data.state.value : this.state,
      type: data.type.present ? data.type.value : this.type,
      mentionedChannel: data.mentionedChannel.present ? data.mentionedChannel.value : this.mentionedChannel,
      mentionedGroupIds: data.mentionedGroupIds.present ? data.mentionedGroupIds.value : this.mentionedGroupIds,
      mentionedGroups: data.mentionedGroups.present ? data.mentionedGroups.value : this.mentionedGroups,
      mentionedHere: data.mentionedHere.present ? data.mentionedHere.value : this.mentionedHere,
      mentionedRoles: data.mentionedRoles.present ? data.mentionedRoles.value : this.mentionedRoles,
      mentionedUsers: data.mentionedUsers.present ? data.mentionedUsers.value : this.mentionedUsers,
      reactionGroups: data.reactionGroups.present ? data.reactionGroups.value : this.reactionGroups,
      markGroups: data.markGroups.present ? data.markGroups.value : this.markGroups,
      ownMarks: data.ownMarks.present ? data.ownMarks.value : this.ownMarks,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      quotedMessageId: data.quotedMessageId.present ? data.quotedMessageId.value : this.quotedMessageId,
      pollId: data.pollId.present ? data.pollId.value : this.pollId,
      replyCount: data.replyCount.present ? data.replyCount.value : this.replyCount,
      showInChannel: data.showInChannel.present ? data.showInChannel.value : this.showInChannel,
      shadowed: data.shadowed.present ? data.shadowed.value : this.shadowed,
      silent: data.silent.present ? data.silent.value : this.silent,
      command: data.command.present ? data.command.value : this.command,
      localCreatedAt: data.localCreatedAt.present ? data.localCreatedAt.value : this.localCreatedAt,
      remoteCreatedAt: data.remoteCreatedAt.present ? data.remoteCreatedAt.value : this.remoteCreatedAt,
      localUpdatedAt: data.localUpdatedAt.present ? data.localUpdatedAt.value : this.localUpdatedAt,
      remoteUpdatedAt: data.remoteUpdatedAt.present ? data.remoteUpdatedAt.value : this.remoteUpdatedAt,
      localDeletedAt: data.localDeletedAt.present ? data.localDeletedAt.value : this.localDeletedAt,
      remoteDeletedAt: data.remoteDeletedAt.present ? data.remoteDeletedAt.value : this.remoteDeletedAt,
      deletedForMe: data.deletedForMe.present ? data.deletedForMe.value : this.deletedForMe,
      messageTextUpdatedAt: data.messageTextUpdatedAt.present
          ? data.messageTextUpdatedAt.value
          : this.messageTextUpdatedAt,
      userId: data.userId.present ? data.userId.value : this.userId,
      channelRole: data.channelRole.present ? data.channelRole.value : this.channelRole,
      pinned: data.pinned.present ? data.pinned.value : this.pinned,
      pinnedAt: data.pinnedAt.present ? data.pinnedAt.value : this.pinnedAt,
      pinExpires: data.pinExpires.present ? data.pinExpires.value : this.pinExpires,
      pinnedByUserId: data.pinnedByUserId.present ? data.pinnedByUserId.value : this.pinnedByUserId,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      i18n: data.i18n.present ? data.i18n.value : this.i18n,
      restrictedVisibility: data.restrictedVisibility.present
          ? data.restrictedVisibility.value
          : this.restrictedVisibility,
      html: data.html.present ? data.html.value : this.html,
      mml: data.mml.present ? data.mml.value : this.mml,
      deletedReplyCount: data.deletedReplyCount.present ? data.deletedReplyCount.value : this.deletedReplyCount,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MessageEntity(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('state: $state, ')
          ..write('type: $type, ')
          ..write('mentionedChannel: $mentionedChannel, ')
          ..write('mentionedGroupIds: $mentionedGroupIds, ')
          ..write('mentionedGroups: $mentionedGroups, ')
          ..write('mentionedHere: $mentionedHere, ')
          ..write('mentionedRoles: $mentionedRoles, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('reactionGroups: $reactionGroups, ')
          ..write('markGroups: $markGroups, ')
          ..write('ownMarks: $ownMarks, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('replyCount: $replyCount, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('shadowed: $shadowed, ')
          ..write('silent: $silent, ')
          ..write('command: $command, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('remoteCreatedAt: $remoteCreatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('remoteUpdatedAt: $remoteUpdatedAt, ')
          ..write('localDeletedAt: $localDeletedAt, ')
          ..write('remoteDeletedAt: $remoteDeletedAt, ')
          ..write('deletedForMe: $deletedForMe, ')
          ..write('messageTextUpdatedAt: $messageTextUpdatedAt, ')
          ..write('userId: $userId, ')
          ..write('channelRole: $channelRole, ')
          ..write('pinned: $pinned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('pinExpires: $pinExpires, ')
          ..write('pinnedByUserId: $pinnedByUserId, ')
          ..write('channelCid: $channelCid, ')
          ..write('i18n: $i18n, ')
          ..write('restrictedVisibility: $restrictedVisibility, ')
          ..write('html: $html, ')
          ..write('mml: $mml, ')
          ..write('deletedReplyCount: $deletedReplyCount, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    messageText,
    attachments,
    state,
    type,
    mentionedChannel,
    mentionedGroupIds,
    mentionedGroups,
    mentionedHere,
    mentionedRoles,
    mentionedUsers,
    reactionGroups,
    markGroups,
    ownMarks,
    parentId,
    quotedMessageId,
    pollId,
    replyCount,
    showInChannel,
    shadowed,
    silent,
    command,
    localCreatedAt,
    remoteCreatedAt,
    localUpdatedAt,
    remoteUpdatedAt,
    localDeletedAt,
    remoteDeletedAt,
    deletedForMe,
    messageTextUpdatedAt,
    userId,
    channelRole,
    pinned,
    pinnedAt,
    pinExpires,
    pinnedByUserId,
    channelCid,
    i18n,
    restrictedVisibility,
    html,
    mml,
    deletedReplyCount,
    custom,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MessageEntity &&
          other.id == this.id &&
          other.messageText == this.messageText &&
          other.attachments == this.attachments &&
          other.state == this.state &&
          other.type == this.type &&
          other.mentionedChannel == this.mentionedChannel &&
          other.mentionedGroupIds == this.mentionedGroupIds &&
          other.mentionedGroups == this.mentionedGroups &&
          other.mentionedHere == this.mentionedHere &&
          other.mentionedRoles == this.mentionedRoles &&
          other.mentionedUsers == this.mentionedUsers &&
          other.reactionGroups == this.reactionGroups &&
          other.markGroups == this.markGroups &&
          other.ownMarks == this.ownMarks &&
          other.parentId == this.parentId &&
          other.quotedMessageId == this.quotedMessageId &&
          other.pollId == this.pollId &&
          other.replyCount == this.replyCount &&
          other.showInChannel == this.showInChannel &&
          other.shadowed == this.shadowed &&
          other.silent == this.silent &&
          other.command == this.command &&
          other.localCreatedAt == this.localCreatedAt &&
          other.remoteCreatedAt == this.remoteCreatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.remoteUpdatedAt == this.remoteUpdatedAt &&
          other.localDeletedAt == this.localDeletedAt &&
          other.remoteDeletedAt == this.remoteDeletedAt &&
          other.deletedForMe == this.deletedForMe &&
          other.messageTextUpdatedAt == this.messageTextUpdatedAt &&
          other.userId == this.userId &&
          other.channelRole == this.channelRole &&
          other.pinned == this.pinned &&
          other.pinnedAt == this.pinnedAt &&
          other.pinExpires == this.pinExpires &&
          other.pinnedByUserId == this.pinnedByUserId &&
          other.channelCid == this.channelCid &&
          other.i18n == this.i18n &&
          other.restrictedVisibility == this.restrictedVisibility &&
          other.html == this.html &&
          other.mml == this.mml &&
          other.deletedReplyCount == this.deletedReplyCount &&
          other.custom == this.custom);
}

class MessagesCompanion extends UpdateCompanion<MessageEntity> {
  final Value<String> id;
  final Value<String?> messageText;
  final Value<List<String>> attachments;
  final Value<String> state;
  final Value<String> type;
  final Value<bool?> mentionedChannel;
  final Value<List<String>?> mentionedGroupIds;
  final Value<List<String>?> mentionedGroups;
  final Value<bool?> mentionedHere;
  final Value<List<String>?> mentionedRoles;
  final Value<List<String>> mentionedUsers;
  final Value<Map<String, ReactionGroup>?> reactionGroups;
  final Value<Map<MessageMarkType, MarkGroup>?> markGroups;
  final Value<List<String>?> ownMarks;
  final Value<String?> parentId;
  final Value<String?> quotedMessageId;
  final Value<String?> pollId;
  final Value<int?> replyCount;
  final Value<bool?> showInChannel;
  final Value<bool> shadowed;
  final Value<bool> silent;
  final Value<String?> command;
  final Value<DateTime?> localCreatedAt;
  final Value<DateTime?> remoteCreatedAt;
  final Value<DateTime?> localUpdatedAt;
  final Value<DateTime?> remoteUpdatedAt;
  final Value<DateTime?> localDeletedAt;
  final Value<DateTime?> remoteDeletedAt;
  final Value<bool?> deletedForMe;
  final Value<DateTime?> messageTextUpdatedAt;
  final Value<String?> userId;
  final Value<String?> channelRole;
  final Value<bool> pinned;
  final Value<DateTime?> pinnedAt;
  final Value<DateTime?> pinExpires;
  final Value<String?> pinnedByUserId;
  final Value<String> channelCid;
  final Value<Map<String, String>?> i18n;
  final Value<List<String>?> restrictedVisibility;
  final Value<String?> html;
  final Value<String?> mml;
  final Value<int?> deletedReplyCount;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const MessagesCompanion({
    this.id = const Value.absent(),
    this.messageText = const Value.absent(),
    this.attachments = const Value.absent(),
    this.state = const Value.absent(),
    this.type = const Value.absent(),
    this.mentionedChannel = const Value.absent(),
    this.mentionedGroupIds = const Value.absent(),
    this.mentionedGroups = const Value.absent(),
    this.mentionedHere = const Value.absent(),
    this.mentionedRoles = const Value.absent(),
    this.mentionedUsers = const Value.absent(),
    this.reactionGroups = const Value.absent(),
    this.markGroups = const Value.absent(),
    this.ownMarks = const Value.absent(),
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.replyCount = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.shadowed = const Value.absent(),
    this.silent = const Value.absent(),
    this.command = const Value.absent(),
    this.localCreatedAt = const Value.absent(),
    this.remoteCreatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.remoteUpdatedAt = const Value.absent(),
    this.localDeletedAt = const Value.absent(),
    this.remoteDeletedAt = const Value.absent(),
    this.deletedForMe = const Value.absent(),
    this.messageTextUpdatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelRole = const Value.absent(),
    this.pinned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.pinExpires = const Value.absent(),
    this.pinnedByUserId = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.i18n = const Value.absent(),
    this.restrictedVisibility = const Value.absent(),
    this.html = const Value.absent(),
    this.mml = const Value.absent(),
    this.deletedReplyCount = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MessagesCompanion.insert({
    required String id,
    this.messageText = const Value.absent(),
    required List<String> attachments,
    required String state,
    this.type = const Value.absent(),
    this.mentionedChannel = const Value.absent(),
    this.mentionedGroupIds = const Value.absent(),
    this.mentionedGroups = const Value.absent(),
    this.mentionedHere = const Value.absent(),
    this.mentionedRoles = const Value.absent(),
    required List<String> mentionedUsers,
    this.reactionGroups = const Value.absent(),
    this.markGroups = const Value.absent(),
    this.ownMarks = const Value.absent(),
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.replyCount = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.shadowed = const Value.absent(),
    this.silent = const Value.absent(),
    this.command = const Value.absent(),
    this.localCreatedAt = const Value.absent(),
    this.remoteCreatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.remoteUpdatedAt = const Value.absent(),
    this.localDeletedAt = const Value.absent(),
    this.remoteDeletedAt = const Value.absent(),
    this.deletedForMe = const Value.absent(),
    this.messageTextUpdatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelRole = const Value.absent(),
    this.pinned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.pinExpires = const Value.absent(),
    this.pinnedByUserId = const Value.absent(),
    required String channelCid,
    this.i18n = const Value.absent(),
    this.restrictedVisibility = const Value.absent(),
    this.html = const Value.absent(),
    this.mml = const Value.absent(),
    this.deletedReplyCount = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       attachments = Value(attachments),
       state = Value(state),
       mentionedUsers = Value(mentionedUsers),
       channelCid = Value(channelCid);
  static Insertable<MessageEntity> createCustom({
    Expression<String>? id,
    Expression<String>? messageText,
    Expression<String>? attachments,
    Expression<String>? state,
    Expression<String>? type,
    Expression<bool>? mentionedChannel,
    Expression<String>? mentionedGroupIds,
    Expression<String>? mentionedGroups,
    Expression<bool>? mentionedHere,
    Expression<String>? mentionedRoles,
    Expression<String>? mentionedUsers,
    Expression<String>? reactionGroups,
    Expression<String>? markGroups,
    Expression<String>? ownMarks,
    Expression<String>? parentId,
    Expression<String>? quotedMessageId,
    Expression<String>? pollId,
    Expression<int>? replyCount,
    Expression<bool>? showInChannel,
    Expression<bool>? shadowed,
    Expression<bool>? silent,
    Expression<String>? command,
    Expression<DateTime>? localCreatedAt,
    Expression<DateTime>? remoteCreatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? remoteUpdatedAt,
    Expression<DateTime>? localDeletedAt,
    Expression<DateTime>? remoteDeletedAt,
    Expression<bool>? deletedForMe,
    Expression<DateTime>? messageTextUpdatedAt,
    Expression<String>? userId,
    Expression<String>? channelRole,
    Expression<bool>? pinned,
    Expression<DateTime>? pinnedAt,
    Expression<DateTime>? pinExpires,
    Expression<String>? pinnedByUserId,
    Expression<String>? channelCid,
    Expression<String>? i18n,
    Expression<String>? restrictedVisibility,
    Expression<String>? html,
    Expression<String>? mml,
    Expression<int>? deletedReplyCount,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageText != null) 'message_text': messageText,
      if (attachments != null) 'attachments': attachments,
      if (state != null) 'state': state,
      if (type != null) 'type': type,
      if (mentionedChannel != null) 'mentioned_channel': mentionedChannel,
      if (mentionedGroupIds != null) 'mentioned_group_ids': mentionedGroupIds,
      if (mentionedGroups != null) 'mentioned_groups': mentionedGroups,
      if (mentionedHere != null) 'mentioned_here': mentionedHere,
      if (mentionedRoles != null) 'mentioned_roles': mentionedRoles,
      if (mentionedUsers != null) 'mentioned_users': mentionedUsers,
      if (reactionGroups != null) 'reaction_groups': reactionGroups,
      if (markGroups != null) 'mark_groups': markGroups,
      if (ownMarks != null) 'own_marks': ownMarks,
      if (parentId != null) 'parent_id': parentId,
      if (quotedMessageId != null) 'quoted_message_id': quotedMessageId,
      if (pollId != null) 'poll_id': pollId,
      if (replyCount != null) 'reply_count': replyCount,
      if (showInChannel != null) 'show_in_channel': showInChannel,
      if (shadowed != null) 'shadowed': shadowed,
      if (silent != null) 'silent': silent,
      if (command != null) 'command': command,
      if (localCreatedAt != null) 'local_created_at': localCreatedAt,
      if (remoteCreatedAt != null) 'remote_created_at': remoteCreatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (remoteUpdatedAt != null) 'remote_updated_at': remoteUpdatedAt,
      if (localDeletedAt != null) 'local_deleted_at': localDeletedAt,
      if (remoteDeletedAt != null) 'remote_deleted_at': remoteDeletedAt,
      if (deletedForMe != null) 'deleted_for_me': deletedForMe,
      if (messageTextUpdatedAt != null) 'message_text_updated_at': messageTextUpdatedAt,
      if (userId != null) 'user_id': userId,
      if (channelRole != null) 'channel_role': channelRole,
      if (pinned != null) 'pinned': pinned,
      if (pinnedAt != null) 'pinned_at': pinnedAt,
      if (pinExpires != null) 'pin_expires': pinExpires,
      if (pinnedByUserId != null) 'pinned_by_user_id': pinnedByUserId,
      if (channelCid != null) 'channel_cid': channelCid,
      if (i18n != null) 'i18n': i18n,
      if (restrictedVisibility != null) 'restricted_visibility': restrictedVisibility,
      if (html != null) 'html': html,
      if (mml != null) 'mml': mml,
      if (deletedReplyCount != null) 'deleted_reply_count': deletedReplyCount,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MessagesCompanion copyWith({
    Value<String>? id,
    Value<String?>? messageText,
    Value<List<String>>? attachments,
    Value<String>? state,
    Value<String>? type,
    Value<bool?>? mentionedChannel,
    Value<List<String>?>? mentionedGroupIds,
    Value<List<String>?>? mentionedGroups,
    Value<bool?>? mentionedHere,
    Value<List<String>?>? mentionedRoles,
    Value<List<String>>? mentionedUsers,
    Value<Map<String, ReactionGroup>?>? reactionGroups,
    Value<Map<MessageMarkType, MarkGroup>?>? markGroups,
    Value<List<String>?>? ownMarks,
    Value<String?>? parentId,
    Value<String?>? quotedMessageId,
    Value<String?>? pollId,
    Value<int?>? replyCount,
    Value<bool?>? showInChannel,
    Value<bool>? shadowed,
    Value<bool>? silent,
    Value<String?>? command,
    Value<DateTime?>? localCreatedAt,
    Value<DateTime?>? remoteCreatedAt,
    Value<DateTime?>? localUpdatedAt,
    Value<DateTime?>? remoteUpdatedAt,
    Value<DateTime?>? localDeletedAt,
    Value<DateTime?>? remoteDeletedAt,
    Value<bool?>? deletedForMe,
    Value<DateTime?>? messageTextUpdatedAt,
    Value<String?>? userId,
    Value<String?>? channelRole,
    Value<bool>? pinned,
    Value<DateTime?>? pinnedAt,
    Value<DateTime?>? pinExpires,
    Value<String?>? pinnedByUserId,
    Value<String>? channelCid,
    Value<Map<String, String>?>? i18n,
    Value<List<String>?>? restrictedVisibility,
    Value<String?>? html,
    Value<String?>? mml,
    Value<int?>? deletedReplyCount,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return MessagesCompanion(
      id: id ?? this.id,
      messageText: messageText ?? this.messageText,
      attachments: attachments ?? this.attachments,
      state: state ?? this.state,
      type: type ?? this.type,
      mentionedChannel: mentionedChannel ?? this.mentionedChannel,
      mentionedGroupIds: mentionedGroupIds ?? this.mentionedGroupIds,
      mentionedGroups: mentionedGroups ?? this.mentionedGroups,
      mentionedHere: mentionedHere ?? this.mentionedHere,
      mentionedRoles: mentionedRoles ?? this.mentionedRoles,
      mentionedUsers: mentionedUsers ?? this.mentionedUsers,
      reactionGroups: reactionGroups ?? this.reactionGroups,
      markGroups: markGroups ?? this.markGroups,
      ownMarks: ownMarks ?? this.ownMarks,
      parentId: parentId ?? this.parentId,
      quotedMessageId: quotedMessageId ?? this.quotedMessageId,
      pollId: pollId ?? this.pollId,
      replyCount: replyCount ?? this.replyCount,
      showInChannel: showInChannel ?? this.showInChannel,
      shadowed: shadowed ?? this.shadowed,
      silent: silent ?? this.silent,
      command: command ?? this.command,
      localCreatedAt: localCreatedAt ?? this.localCreatedAt,
      remoteCreatedAt: remoteCreatedAt ?? this.remoteCreatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      remoteUpdatedAt: remoteUpdatedAt ?? this.remoteUpdatedAt,
      localDeletedAt: localDeletedAt ?? this.localDeletedAt,
      remoteDeletedAt: remoteDeletedAt ?? this.remoteDeletedAt,
      deletedForMe: deletedForMe ?? this.deletedForMe,
      messageTextUpdatedAt: messageTextUpdatedAt ?? this.messageTextUpdatedAt,
      userId: userId ?? this.userId,
      channelRole: channelRole ?? this.channelRole,
      pinned: pinned ?? this.pinned,
      pinnedAt: pinnedAt ?? this.pinnedAt,
      pinExpires: pinExpires ?? this.pinExpires,
      pinnedByUserId: pinnedByUserId ?? this.pinnedByUserId,
      channelCid: channelCid ?? this.channelCid,
      i18n: i18n ?? this.i18n,
      restrictedVisibility: restrictedVisibility ?? this.restrictedVisibility,
      html: html ?? this.html,
      mml: mml ?? this.mml,
      deletedReplyCount: deletedReplyCount ?? this.deletedReplyCount,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messageText.present) {
      map['message_text'] = Variable<String>(messageText.value);
    }
    if (attachments.present) {
      map['attachments'] = Variable<String>(
        $MessagesTable.$converterattachments.toSql(attachments.value),
      );
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (mentionedChannel.present) {
      map['mentioned_channel'] = Variable<bool>(mentionedChannel.value);
    }
    if (mentionedGroupIds.present) {
      map['mentioned_group_ids'] = Variable<String>(
        $MessagesTable.$convertermentionedGroupIdsn.toSql(
          mentionedGroupIds.value,
        ),
      );
    }
    if (mentionedGroups.present) {
      map['mentioned_groups'] = Variable<String>(
        $MessagesTable.$convertermentionedGroupsn.toSql(mentionedGroups.value),
      );
    }
    if (mentionedHere.present) {
      map['mentioned_here'] = Variable<bool>(mentionedHere.value);
    }
    if (mentionedRoles.present) {
      map['mentioned_roles'] = Variable<String>(
        $MessagesTable.$convertermentionedRolesn.toSql(mentionedRoles.value),
      );
    }
    if (mentionedUsers.present) {
      map['mentioned_users'] = Variable<String>(
        $MessagesTable.$convertermentionedUsers.toSql(mentionedUsers.value),
      );
    }
    if (reactionGroups.present) {
      map['reaction_groups'] = Variable<String>(
        $MessagesTable.$converterreactionGroupsn.toSql(reactionGroups.value),
      );
    }
    if (markGroups.present) {
      map['mark_groups'] = Variable<String>(
        $MessagesTable.$convertermarkGroupsn.toSql(markGroups.value),
      );
    }
    if (ownMarks.present) {
      map['own_marks'] = Variable<String>(
        $MessagesTable.$converterownMarksn.toSql(ownMarks.value),
      );
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (quotedMessageId.present) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId.value);
    }
    if (pollId.present) {
      map['poll_id'] = Variable<String>(pollId.value);
    }
    if (replyCount.present) {
      map['reply_count'] = Variable<int>(replyCount.value);
    }
    if (showInChannel.present) {
      map['show_in_channel'] = Variable<bool>(showInChannel.value);
    }
    if (shadowed.present) {
      map['shadowed'] = Variable<bool>(shadowed.value);
    }
    if (silent.present) {
      map['silent'] = Variable<bool>(silent.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (localCreatedAt.present) {
      map['local_created_at'] = Variable<DateTime>(localCreatedAt.value);
    }
    if (remoteCreatedAt.present) {
      map['remote_created_at'] = Variable<DateTime>(remoteCreatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (remoteUpdatedAt.present) {
      map['remote_updated_at'] = Variable<DateTime>(remoteUpdatedAt.value);
    }
    if (localDeletedAt.present) {
      map['local_deleted_at'] = Variable<DateTime>(localDeletedAt.value);
    }
    if (remoteDeletedAt.present) {
      map['remote_deleted_at'] = Variable<DateTime>(remoteDeletedAt.value);
    }
    if (deletedForMe.present) {
      map['deleted_for_me'] = Variable<bool>(deletedForMe.value);
    }
    if (messageTextUpdatedAt.present) {
      map['message_text_updated_at'] = Variable<DateTime>(
        messageTextUpdatedAt.value,
      );
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (channelRole.present) {
      map['channel_role'] = Variable<String>(channelRole.value);
    }
    if (pinned.present) {
      map['pinned'] = Variable<bool>(pinned.value);
    }
    if (pinnedAt.present) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt.value);
    }
    if (pinExpires.present) {
      map['pin_expires'] = Variable<DateTime>(pinExpires.value);
    }
    if (pinnedByUserId.present) {
      map['pinned_by_user_id'] = Variable<String>(pinnedByUserId.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (i18n.present) {
      map['i18n'] = Variable<String>(
        $MessagesTable.$converteri18n.toSql(i18n.value),
      );
    }
    if (restrictedVisibility.present) {
      map['restricted_visibility'] = Variable<String>(
        $MessagesTable.$converterrestrictedVisibilityn.toSql(
          restrictedVisibility.value,
        ),
      );
    }
    if (html.present) {
      map['html'] = Variable<String>(html.value);
    }
    if (mml.present) {
      map['mml'] = Variable<String>(mml.value);
    }
    if (deletedReplyCount.present) {
      map['deleted_reply_count'] = Variable<int>(deletedReplyCount.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $MessagesTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MessagesCompanion(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('state: $state, ')
          ..write('type: $type, ')
          ..write('mentionedChannel: $mentionedChannel, ')
          ..write('mentionedGroupIds: $mentionedGroupIds, ')
          ..write('mentionedGroups: $mentionedGroups, ')
          ..write('mentionedHere: $mentionedHere, ')
          ..write('mentionedRoles: $mentionedRoles, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('reactionGroups: $reactionGroups, ')
          ..write('markGroups: $markGroups, ')
          ..write('ownMarks: $ownMarks, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('replyCount: $replyCount, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('shadowed: $shadowed, ')
          ..write('silent: $silent, ')
          ..write('command: $command, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('remoteCreatedAt: $remoteCreatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('remoteUpdatedAt: $remoteUpdatedAt, ')
          ..write('localDeletedAt: $localDeletedAt, ')
          ..write('remoteDeletedAt: $remoteDeletedAt, ')
          ..write('deletedForMe: $deletedForMe, ')
          ..write('messageTextUpdatedAt: $messageTextUpdatedAt, ')
          ..write('userId: $userId, ')
          ..write('channelRole: $channelRole, ')
          ..write('pinned: $pinned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('pinExpires: $pinExpires, ')
          ..write('pinnedByUserId: $pinnedByUserId, ')
          ..write('channelCid: $channelCid, ')
          ..write('i18n: $i18n, ')
          ..write('restrictedVisibility: $restrictedVisibility, ')
          ..write('html: $html, ')
          ..write('mml: $mml, ')
          ..write('deletedReplyCount: $deletedReplyCount, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $DraftMessagesTable extends DraftMessages with TableInfo<$DraftMessagesTable, DraftMessageEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $DraftMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageTextMeta = const VerificationMeta(
    'messageText',
  );
  @override
  late final GeneratedColumn<String> messageText = GeneratedColumn<String>(
    'message_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> attachments = GeneratedColumn<String>(
    'attachments',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($DraftMessagesTable.$converterattachments);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('regular'),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> mentionedUsers = GeneratedColumn<String>(
    'mentioned_users',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($DraftMessagesTable.$convertermentionedUsers);
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messages (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _quotedMessageIdMeta = const VerificationMeta(
    'quotedMessageId',
  );
  @override
  late final GeneratedColumn<String> quotedMessageId = GeneratedColumn<String>(
    'quoted_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollIdMeta = const VerificationMeta('pollId');
  @override
  late final GeneratedColumn<String> pollId = GeneratedColumn<String>(
    'poll_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _showInChannelMeta = const VerificationMeta(
    'showInChannel',
  );
  @override
  late final GeneratedColumn<bool> showInChannel = GeneratedColumn<bool>(
    'show_in_channel',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_in_channel" IN (0, 1))',
    ),
  );
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _silentMeta = const VerificationMeta('silent');
  @override
  late final GeneratedColumn<bool> silent = GeneratedColumn<bool>(
    'silent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("silent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (cid) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($DraftMessagesTable.$convertercustomn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageText,
    attachments,
    type,
    mentionedUsers,
    parentId,
    quotedMessageId,
    pollId,
    showInChannel,
    command,
    silent,
    createdAt,
    channelCid,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'draft_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<DraftMessageEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('message_text')) {
      context.handle(
        _messageTextMeta,
        messageText.isAcceptableOrUnknown(
          data['message_text']!,
          _messageTextMeta,
        ),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('quoted_message_id')) {
      context.handle(
        _quotedMessageIdMeta,
        quotedMessageId.isAcceptableOrUnknown(
          data['quoted_message_id']!,
          _quotedMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('poll_id')) {
      context.handle(
        _pollIdMeta,
        pollId.isAcceptableOrUnknown(data['poll_id']!, _pollIdMeta),
      );
    }
    if (data.containsKey('show_in_channel')) {
      context.handle(
        _showInChannelMeta,
        showInChannel.isAcceptableOrUnknown(
          data['show_in_channel']!,
          _showInChannelMeta,
        ),
      );
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    }
    if (data.containsKey('silent')) {
      context.handle(
        _silentMeta,
        silent.isAcceptableOrUnknown(data['silent']!, _silentMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  DraftMessageEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return DraftMessageEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messageText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_text'],
      ),
      attachments: $DraftMessagesTable.$converterattachments.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attachments'],
        )!,
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      mentionedUsers: $DraftMessagesTable.$convertermentionedUsers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_users'],
        )!,
      ),
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      quotedMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quoted_message_id'],
      ),
      pollId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_id'],
      ),
      showInChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_in_channel'],
      ),
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      ),
      silent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}silent'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
      custom: $DraftMessagesTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $DraftMessagesTable createAlias(String alias) {
    return $DraftMessagesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterattachments = ListConverter<String>();
  static TypeConverter<List<String>, String> $convertermentionedUsers = ListConverter<String>();
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class DraftMessageEntity extends DataClass implements Insertable<DraftMessageEntity> {
  /// The message id
  final String id;

  /// The text of this message
  final String? messageText;

  /// The list of attachments, either provided by the user
  /// or generated from a command or as a result of URL scraping.
  final List<String> attachments;

  /// The message type
  final String type;

  /// The list of user mentioned in the message
  final List<String> mentionedUsers;

  /// The ID of the parent message, if the message is a thread reply.
  final String? parentId;

  /// The ID of the quoted message, if the message is a quoted reply.
  final String? quotedMessageId;

  /// The ID of the poll, if the message is a poll.
  final String? pollId;

  /// Check if this message needs to show in the channel.
  final bool? showInChannel;

  /// A used command name.
  final String? command;

  /// If true the message is silent
  final bool silent;

  /// The DateTime on which the message was created.
  final DateTime createdAt;

  /// The channel cid of which this message is part of
  final String channelCid;

  /// Custom data attached to the draft message.
  final Map<String, dynamic>? custom;
  const DraftMessageEntity({
    required this.id,
    this.messageText,
    required this.attachments,
    required this.type,
    required this.mentionedUsers,
    this.parentId,
    this.quotedMessageId,
    this.pollId,
    this.showInChannel,
    this.command,
    required this.silent,
    required this.createdAt,
    required this.channelCid,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || messageText != null) {
      map['message_text'] = Variable<String>(messageText);
    }
    {
      map['attachments'] = Variable<String>(
        $DraftMessagesTable.$converterattachments.toSql(attachments),
      );
    }
    map['type'] = Variable<String>(type);
    {
      map['mentioned_users'] = Variable<String>(
        $DraftMessagesTable.$convertermentionedUsers.toSql(mentionedUsers),
      );
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || quotedMessageId != null) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId);
    }
    if (!nullToAbsent || pollId != null) {
      map['poll_id'] = Variable<String>(pollId);
    }
    if (!nullToAbsent || showInChannel != null) {
      map['show_in_channel'] = Variable<bool>(showInChannel);
    }
    if (!nullToAbsent || command != null) {
      map['command'] = Variable<String>(command);
    }
    map['silent'] = Variable<bool>(silent);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['channel_cid'] = Variable<String>(channelCid);
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $DraftMessagesTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory DraftMessageEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return DraftMessageEntity(
      id: serializer.fromJson<String>(json['id']),
      messageText: serializer.fromJson<String?>(json['messageText']),
      attachments: serializer.fromJson<List<String>>(json['attachments']),
      type: serializer.fromJson<String>(json['type']),
      mentionedUsers: serializer.fromJson<List<String>>(json['mentionedUsers']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      quotedMessageId: serializer.fromJson<String?>(json['quotedMessageId']),
      pollId: serializer.fromJson<String?>(json['pollId']),
      showInChannel: serializer.fromJson<bool?>(json['showInChannel']),
      command: serializer.fromJson<String?>(json['command']),
      silent: serializer.fromJson<bool>(json['silent']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messageText': serializer.toJson<String?>(messageText),
      'attachments': serializer.toJson<List<String>>(attachments),
      'type': serializer.toJson<String>(type),
      'mentionedUsers': serializer.toJson<List<String>>(mentionedUsers),
      'parentId': serializer.toJson<String?>(parentId),
      'quotedMessageId': serializer.toJson<String?>(quotedMessageId),
      'pollId': serializer.toJson<String?>(pollId),
      'showInChannel': serializer.toJson<bool?>(showInChannel),
      'command': serializer.toJson<String?>(command),
      'silent': serializer.toJson<bool>(silent),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'channelCid': serializer.toJson<String>(channelCid),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  DraftMessageEntity copyWith({
    String? id,
    Value<String?> messageText = const Value.absent(),
    List<String>? attachments,
    String? type,
    List<String>? mentionedUsers,
    Value<String?> parentId = const Value.absent(),
    Value<String?> quotedMessageId = const Value.absent(),
    Value<String?> pollId = const Value.absent(),
    Value<bool?> showInChannel = const Value.absent(),
    Value<String?> command = const Value.absent(),
    bool? silent,
    DateTime? createdAt,
    String? channelCid,
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => DraftMessageEntity(
    id: id ?? this.id,
    messageText: messageText.present ? messageText.value : this.messageText,
    attachments: attachments ?? this.attachments,
    type: type ?? this.type,
    mentionedUsers: mentionedUsers ?? this.mentionedUsers,
    parentId: parentId.present ? parentId.value : this.parentId,
    quotedMessageId: quotedMessageId.present ? quotedMessageId.value : this.quotedMessageId,
    pollId: pollId.present ? pollId.value : this.pollId,
    showInChannel: showInChannel.present ? showInChannel.value : this.showInChannel,
    command: command.present ? command.value : this.command,
    silent: silent ?? this.silent,
    createdAt: createdAt ?? this.createdAt,
    channelCid: channelCid ?? this.channelCid,
    custom: custom.present ? custom.value : this.custom,
  );
  DraftMessageEntity copyWithCompanion(DraftMessagesCompanion data) {
    return DraftMessageEntity(
      id: data.id.present ? data.id.value : this.id,
      messageText: data.messageText.present ? data.messageText.value : this.messageText,
      attachments: data.attachments.present ? data.attachments.value : this.attachments,
      type: data.type.present ? data.type.value : this.type,
      mentionedUsers: data.mentionedUsers.present ? data.mentionedUsers.value : this.mentionedUsers,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      quotedMessageId: data.quotedMessageId.present ? data.quotedMessageId.value : this.quotedMessageId,
      pollId: data.pollId.present ? data.pollId.value : this.pollId,
      showInChannel: data.showInChannel.present ? data.showInChannel.value : this.showInChannel,
      command: data.command.present ? data.command.value : this.command,
      silent: data.silent.present ? data.silent.value : this.silent,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('DraftMessageEntity(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('type: $type, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('command: $command, ')
          ..write('silent: $silent, ')
          ..write('createdAt: $createdAt, ')
          ..write('channelCid: $channelCid, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    messageText,
    attachments,
    type,
    mentionedUsers,
    parentId,
    quotedMessageId,
    pollId,
    showInChannel,
    command,
    silent,
    createdAt,
    channelCid,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is DraftMessageEntity &&
          other.id == this.id &&
          other.messageText == this.messageText &&
          other.attachments == this.attachments &&
          other.type == this.type &&
          other.mentionedUsers == this.mentionedUsers &&
          other.parentId == this.parentId &&
          other.quotedMessageId == this.quotedMessageId &&
          other.pollId == this.pollId &&
          other.showInChannel == this.showInChannel &&
          other.command == this.command &&
          other.silent == this.silent &&
          other.createdAt == this.createdAt &&
          other.channelCid == this.channelCid &&
          other.custom == this.custom);
}

class DraftMessagesCompanion extends UpdateCompanion<DraftMessageEntity> {
  final Value<String> id;
  final Value<String?> messageText;
  final Value<List<String>> attachments;
  final Value<String> type;
  final Value<List<String>> mentionedUsers;
  final Value<String?> parentId;
  final Value<String?> quotedMessageId;
  final Value<String?> pollId;
  final Value<bool?> showInChannel;
  final Value<String?> command;
  final Value<bool> silent;
  final Value<DateTime> createdAt;
  final Value<String> channelCid;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const DraftMessagesCompanion({
    this.id = const Value.absent(),
    this.messageText = const Value.absent(),
    this.attachments = const Value.absent(),
    this.type = const Value.absent(),
    this.mentionedUsers = const Value.absent(),
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.command = const Value.absent(),
    this.silent = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  DraftMessagesCompanion.insert({
    required String id,
    this.messageText = const Value.absent(),
    required List<String> attachments,
    this.type = const Value.absent(),
    required List<String> mentionedUsers,
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.command = const Value.absent(),
    this.silent = const Value.absent(),
    this.createdAt = const Value.absent(),
    required String channelCid,
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       attachments = Value(attachments),
       mentionedUsers = Value(mentionedUsers),
       channelCid = Value(channelCid);
  static Insertable<DraftMessageEntity> createCustom({
    Expression<String>? id,
    Expression<String>? messageText,
    Expression<String>? attachments,
    Expression<String>? type,
    Expression<String>? mentionedUsers,
    Expression<String>? parentId,
    Expression<String>? quotedMessageId,
    Expression<String>? pollId,
    Expression<bool>? showInChannel,
    Expression<String>? command,
    Expression<bool>? silent,
    Expression<DateTime>? createdAt,
    Expression<String>? channelCid,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageText != null) 'message_text': messageText,
      if (attachments != null) 'attachments': attachments,
      if (type != null) 'type': type,
      if (mentionedUsers != null) 'mentioned_users': mentionedUsers,
      if (parentId != null) 'parent_id': parentId,
      if (quotedMessageId != null) 'quoted_message_id': quotedMessageId,
      if (pollId != null) 'poll_id': pollId,
      if (showInChannel != null) 'show_in_channel': showInChannel,
      if (command != null) 'command': command,
      if (silent != null) 'silent': silent,
      if (createdAt != null) 'created_at': createdAt,
      if (channelCid != null) 'channel_cid': channelCid,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  DraftMessagesCompanion copyWith({
    Value<String>? id,
    Value<String?>? messageText,
    Value<List<String>>? attachments,
    Value<String>? type,
    Value<List<String>>? mentionedUsers,
    Value<String?>? parentId,
    Value<String?>? quotedMessageId,
    Value<String?>? pollId,
    Value<bool?>? showInChannel,
    Value<String?>? command,
    Value<bool>? silent,
    Value<DateTime>? createdAt,
    Value<String>? channelCid,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return DraftMessagesCompanion(
      id: id ?? this.id,
      messageText: messageText ?? this.messageText,
      attachments: attachments ?? this.attachments,
      type: type ?? this.type,
      mentionedUsers: mentionedUsers ?? this.mentionedUsers,
      parentId: parentId ?? this.parentId,
      quotedMessageId: quotedMessageId ?? this.quotedMessageId,
      pollId: pollId ?? this.pollId,
      showInChannel: showInChannel ?? this.showInChannel,
      command: command ?? this.command,
      silent: silent ?? this.silent,
      createdAt: createdAt ?? this.createdAt,
      channelCid: channelCid ?? this.channelCid,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messageText.present) {
      map['message_text'] = Variable<String>(messageText.value);
    }
    if (attachments.present) {
      map['attachments'] = Variable<String>(
        $DraftMessagesTable.$converterattachments.toSql(attachments.value),
      );
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (mentionedUsers.present) {
      map['mentioned_users'] = Variable<String>(
        $DraftMessagesTable.$convertermentionedUsers.toSql(
          mentionedUsers.value,
        ),
      );
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (quotedMessageId.present) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId.value);
    }
    if (pollId.present) {
      map['poll_id'] = Variable<String>(pollId.value);
    }
    if (showInChannel.present) {
      map['show_in_channel'] = Variable<bool>(showInChannel.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (silent.present) {
      map['silent'] = Variable<bool>(silent.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $DraftMessagesTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('DraftMessagesCompanion(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('type: $type, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('command: $command, ')
          ..write('silent: $silent, ')
          ..write('createdAt: $createdAt, ')
          ..write('channelCid: $channelCid, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocationsTable extends Locations with TableInfo<$LocationsTable, LocationEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (cid) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messages (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdByDeviceIdMeta = const VerificationMeta(
    'createdByDeviceId',
  );
  @override
  late final GeneratedColumn<String> createdByDeviceId = GeneratedColumn<String>(
    'created_by_device_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _endAtMeta = const VerificationMeta('endAt');
  @override
  late final GeneratedColumn<DateTime> endAt = GeneratedColumn<DateTime>(
    'end_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  List<GeneratedColumn> get $columns => [
    channelCid,
    messageId,
    userId,
    latitude,
    longitude,
    createdByDeviceId,
    endAt,
    createdAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'locations';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocationEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('created_by_device_id')) {
      context.handle(
        _createdByDeviceIdMeta,
        createdByDeviceId.isAcceptableOrUnknown(
          data['created_by_device_id']!,
          _createdByDeviceIdMeta,
        ),
      );
    }
    if (data.containsKey('end_at')) {
      context.handle(
        _endAtMeta,
        endAt.isAcceptableOrUnknown(data['end_at']!, _endAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId};
  @override
  LocationEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationEntity(
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      ),
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      createdByDeviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_device_id'],
      ),
      endAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}end_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $LocationsTable createAlias(String alias) {
    return $LocationsTable(attachedDatabase, alias);
  }
}

class LocationEntity extends DataClass implements Insertable<LocationEntity> {
  /// The channel CID where the location is shared
  final String? channelCid;

  /// The ID of the message that contains this shared location
  final String? messageId;

  /// The ID of the user who shared the location
  final String? userId;

  /// The latitude of the shared location
  final double latitude;

  /// The longitude of the shared location
  final double longitude;

  /// The ID of the device that created the location
  final String? createdByDeviceId;

  /// The date at which the shared location will end (for live locations)
  /// If null, this is a static location
  final DateTime? endAt;

  /// The date at which the location was created
  final DateTime createdAt;

  /// The date at which the location was last updated
  final DateTime updatedAt;
  const LocationEntity({
    this.channelCid,
    this.messageId,
    this.userId,
    required this.latitude,
    required this.longitude,
    this.createdByDeviceId,
    this.endAt,
    required this.createdAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || channelCid != null) {
      map['channel_cid'] = Variable<String>(channelCid);
    }
    if (!nullToAbsent || messageId != null) {
      map['message_id'] = Variable<String>(messageId);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    if (!nullToAbsent || createdByDeviceId != null) {
      map['created_by_device_id'] = Variable<String>(createdByDeviceId);
    }
    if (!nullToAbsent || endAt != null) {
      map['end_at'] = Variable<DateTime>(endAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  factory LocationEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationEntity(
      channelCid: serializer.fromJson<String?>(json['channelCid']),
      messageId: serializer.fromJson<String?>(json['messageId']),
      userId: serializer.fromJson<String?>(json['userId']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      createdByDeviceId: serializer.fromJson<String?>(
        json['createdByDeviceId'],
      ),
      endAt: serializer.fromJson<DateTime?>(json['endAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'channelCid': serializer.toJson<String?>(channelCid),
      'messageId': serializer.toJson<String?>(messageId),
      'userId': serializer.toJson<String?>(userId),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'createdByDeviceId': serializer.toJson<String?>(createdByDeviceId),
      'endAt': serializer.toJson<DateTime?>(endAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  LocationEntity copyWith({
    Value<String?> channelCid = const Value.absent(),
    Value<String?> messageId = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    double? latitude,
    double? longitude,
    Value<String?> createdByDeviceId = const Value.absent(),
    Value<DateTime?> endAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
  }) => LocationEntity(
    channelCid: channelCid.present ? channelCid.value : this.channelCid,
    messageId: messageId.present ? messageId.value : this.messageId,
    userId: userId.present ? userId.value : this.userId,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    createdByDeviceId: createdByDeviceId.present ? createdByDeviceId.value : this.createdByDeviceId,
    endAt: endAt.present ? endAt.value : this.endAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  LocationEntity copyWithCompanion(LocationsCompanion data) {
    return LocationEntity(
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      userId: data.userId.present ? data.userId.value : this.userId,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      createdByDeviceId: data.createdByDeviceId.present ? data.createdByDeviceId.value : this.createdByDeviceId,
      endAt: data.endAt.present ? data.endAt.value : this.endAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationEntity(')
          ..write('channelCid: $channelCid, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('createdByDeviceId: $createdByDeviceId, ')
          ..write('endAt: $endAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    channelCid,
    messageId,
    userId,
    latitude,
    longitude,
    createdByDeviceId,
    endAt,
    createdAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationEntity &&
          other.channelCid == this.channelCid &&
          other.messageId == this.messageId &&
          other.userId == this.userId &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.createdByDeviceId == this.createdByDeviceId &&
          other.endAt == this.endAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt);
}

class LocationsCompanion extends UpdateCompanion<LocationEntity> {
  final Value<String?> channelCid;
  final Value<String?> messageId;
  final Value<String?> userId;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<String?> createdByDeviceId;
  final Value<DateTime?> endAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const LocationsCompanion({
    this.channelCid = const Value.absent(),
    this.messageId = const Value.absent(),
    this.userId = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.createdByDeviceId = const Value.absent(),
    this.endAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocationsCompanion.insert({
    this.channelCid = const Value.absent(),
    this.messageId = const Value.absent(),
    this.userId = const Value.absent(),
    required double latitude,
    required double longitude,
    this.createdByDeviceId = const Value.absent(),
    this.endAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : latitude = Value(latitude),
       longitude = Value(longitude);
  static Insertable<LocationEntity> custom({
    Expression<String>? channelCid,
    Expression<String>? messageId,
    Expression<String>? userId,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<String>? createdByDeviceId,
    Expression<DateTime>? endAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (channelCid != null) 'channel_cid': channelCid,
      if (messageId != null) 'message_id': messageId,
      if (userId != null) 'user_id': userId,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (createdByDeviceId != null) 'created_by_device_id': createdByDeviceId,
      if (endAt != null) 'end_at': endAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocationsCompanion copyWith({
    Value<String?>? channelCid,
    Value<String?>? messageId,
    Value<String?>? userId,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<String?>? createdByDeviceId,
    Value<DateTime?>? endAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return LocationsCompanion(
      channelCid: channelCid ?? this.channelCid,
      messageId: messageId ?? this.messageId,
      userId: userId ?? this.userId,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      createdByDeviceId: createdByDeviceId ?? this.createdByDeviceId,
      endAt: endAt ?? this.endAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (createdByDeviceId.present) {
      map['created_by_device_id'] = Variable<String>(createdByDeviceId.value);
    }
    if (endAt.present) {
      map['end_at'] = Variable<DateTime>(endAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationsCompanion(')
          ..write('channelCid: $channelCid, ')
          ..write('messageId: $messageId, ')
          ..write('userId: $userId, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('createdByDeviceId: $createdByDeviceId, ')
          ..write('endAt: $endAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PinnedMessagesTable extends PinnedMessages with TableInfo<$PinnedMessagesTable, PinnedMessageEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PinnedMessagesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _messageTextMeta = const VerificationMeta(
    'messageText',
  );
  @override
  late final GeneratedColumn<String> messageText = GeneratedColumn<String>(
    'message_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> attachments = GeneratedColumn<String>(
    'attachments',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($PinnedMessagesTable.$converterattachments);
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('regular'),
  );
  static const VerificationMeta _mentionedChannelMeta = const VerificationMeta(
    'mentionedChannel',
  );
  @override
  late final GeneratedColumn<bool> mentionedChannel = GeneratedColumn<bool>(
    'mentioned_channel',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mentioned_channel" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedGroupIds =
      GeneratedColumn<String>(
        'mentioned_group_ids',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $PinnedMessagesTable.$convertermentionedGroupIdsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedGroups =
      GeneratedColumn<String>(
        'mentioned_groups',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $PinnedMessagesTable.$convertermentionedGroupsn,
      );
  static const VerificationMeta _mentionedHereMeta = const VerificationMeta(
    'mentionedHere',
  );
  @override
  late final GeneratedColumn<bool> mentionedHere = GeneratedColumn<bool>(
    'mentioned_here',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("mentioned_here" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> mentionedRoles =
      GeneratedColumn<String>(
        'mentioned_roles',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $PinnedMessagesTable.$convertermentionedRolesn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> mentionedUsers = GeneratedColumn<String>(
    'mentioned_users',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($PinnedMessagesTable.$convertermentionedUsers);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, ReactionGroup>?, String> reactionGroups =
      GeneratedColumn<String>(
        'reaction_groups',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, ReactionGroup>?>(
        $PinnedMessagesTable.$converterreactionGroupsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<Map<MessageMarkType, MarkGroup>?, String> markGroups =
      GeneratedColumn<String>(
        'mark_groups',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<MessageMarkType, MarkGroup>?>(
        $PinnedMessagesTable.$convertermarkGroupsn,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> ownMarks = GeneratedColumn<String>(
    'own_marks',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<List<String>?>($PinnedMessagesTable.$converterownMarksn);
  static const VerificationMeta _parentIdMeta = const VerificationMeta(
    'parentId',
  );
  @override
  late final GeneratedColumn<String> parentId = GeneratedColumn<String>(
    'parent_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _quotedMessageIdMeta = const VerificationMeta(
    'quotedMessageId',
  );
  @override
  late final GeneratedColumn<String> quotedMessageId = GeneratedColumn<String>(
    'quoted_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollIdMeta = const VerificationMeta('pollId');
  @override
  late final GeneratedColumn<String> pollId = GeneratedColumn<String>(
    'poll_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _replyCountMeta = const VerificationMeta(
    'replyCount',
  );
  @override
  late final GeneratedColumn<int> replyCount = GeneratedColumn<int>(
    'reply_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _showInChannelMeta = const VerificationMeta(
    'showInChannel',
  );
  @override
  late final GeneratedColumn<bool> showInChannel = GeneratedColumn<bool>(
    'show_in_channel',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_in_channel" IN (0, 1))',
    ),
  );
  static const VerificationMeta _shadowedMeta = const VerificationMeta(
    'shadowed',
  );
  @override
  late final GeneratedColumn<bool> shadowed = GeneratedColumn<bool>(
    'shadowed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shadowed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _silentMeta = const VerificationMeta('silent');
  @override
  late final GeneratedColumn<bool> silent = GeneratedColumn<bool>(
    'silent',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("silent" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _commandMeta = const VerificationMeta(
    'command',
  );
  @override
  late final GeneratedColumn<String> command = GeneratedColumn<String>(
    'command',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localCreatedAtMeta = const VerificationMeta(
    'localCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localCreatedAt = GeneratedColumn<DateTime>(
    'local_created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteCreatedAtMeta = const VerificationMeta(
    'remoteCreatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteCreatedAt = GeneratedColumn<DateTime>(
    'remote_created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localUpdatedAtMeta = const VerificationMeta(
    'localUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localUpdatedAt = GeneratedColumn<DateTime>(
    'local_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteUpdatedAtMeta = const VerificationMeta(
    'remoteUpdatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteUpdatedAt = GeneratedColumn<DateTime>(
    'remote_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _localDeletedAtMeta = const VerificationMeta(
    'localDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> localDeletedAt = GeneratedColumn<DateTime>(
    'local_deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _remoteDeletedAtMeta = const VerificationMeta(
    'remoteDeletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> remoteDeletedAt = GeneratedColumn<DateTime>(
    'remote_deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedForMeMeta = const VerificationMeta(
    'deletedForMe',
  );
  @override
  late final GeneratedColumn<bool> deletedForMe = GeneratedColumn<bool>(
    'deleted_for_me',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("deleted_for_me" IN (0, 1))',
    ),
  );
  static const VerificationMeta _messageTextUpdatedAtMeta = const VerificationMeta('messageTextUpdatedAt');
  @override
  late final GeneratedColumn<DateTime> messageTextUpdatedAt = GeneratedColumn<DateTime>(
    'message_text_updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _channelRoleMeta = const VerificationMeta(
    'channelRole',
  );
  @override
  late final GeneratedColumn<String> channelRole = GeneratedColumn<String>(
    'channel_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedMeta = const VerificationMeta('pinned');
  @override
  late final GeneratedColumn<bool> pinned = GeneratedColumn<bool>(
    'pinned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("pinned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pinnedAtMeta = const VerificationMeta(
    'pinnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pinnedAt = GeneratedColumn<DateTime>(
    'pinned_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinExpiresMeta = const VerificationMeta(
    'pinExpires',
  );
  @override
  late final GeneratedColumn<DateTime> pinExpires = GeneratedColumn<DateTime>(
    'pin_expires',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pinnedByUserIdMeta = const VerificationMeta(
    'pinnedByUserId',
  );
  @override
  late final GeneratedColumn<String> pinnedByUserId = GeneratedColumn<String>(
    'pinned_by_user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> i18n = GeneratedColumn<String>(
    'i18n',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, String>?>($PinnedMessagesTable.$converteri18n);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>?, String> restrictedVisibility =
      GeneratedColumn<String>(
        'restricted_visibility',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<List<String>?>(
        $PinnedMessagesTable.$converterrestrictedVisibilityn,
      );
  static const VerificationMeta _htmlMeta = const VerificationMeta('html');
  @override
  late final GeneratedColumn<String> html = GeneratedColumn<String>(
    'html',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _mmlMeta = const VerificationMeta('mml');
  @override
  late final GeneratedColumn<String> mml = GeneratedColumn<String>(
    'mml',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedReplyCountMeta = const VerificationMeta(
    'deletedReplyCount',
  );
  @override
  late final GeneratedColumn<int> deletedReplyCount = GeneratedColumn<int>(
    'deleted_reply_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom =
      GeneratedColumn<String>(
        'custom',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, dynamic>?>(
        $PinnedMessagesTable.$convertercustomn,
      );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    messageText,
    attachments,
    state,
    type,
    mentionedChannel,
    mentionedGroupIds,
    mentionedGroups,
    mentionedHere,
    mentionedRoles,
    mentionedUsers,
    reactionGroups,
    markGroups,
    ownMarks,
    parentId,
    quotedMessageId,
    pollId,
    replyCount,
    showInChannel,
    shadowed,
    silent,
    command,
    localCreatedAt,
    remoteCreatedAt,
    localUpdatedAt,
    remoteUpdatedAt,
    localDeletedAt,
    remoteDeletedAt,
    deletedForMe,
    messageTextUpdatedAt,
    userId,
    channelRole,
    pinned,
    pinnedAt,
    pinExpires,
    pinnedByUserId,
    channelCid,
    i18n,
    restrictedVisibility,
    html,
    mml,
    deletedReplyCount,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pinned_messages';
  @override
  VerificationContext validateIntegrity(
    Insertable<PinnedMessageEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('message_text')) {
      context.handle(
        _messageTextMeta,
        messageText.isAcceptableOrUnknown(
          data['message_text']!,
          _messageTextMeta,
        ),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    }
    if (data.containsKey('mentioned_channel')) {
      context.handle(
        _mentionedChannelMeta,
        mentionedChannel.isAcceptableOrUnknown(
          data['mentioned_channel']!,
          _mentionedChannelMeta,
        ),
      );
    }
    if (data.containsKey('mentioned_here')) {
      context.handle(
        _mentionedHereMeta,
        mentionedHere.isAcceptableOrUnknown(
          data['mentioned_here']!,
          _mentionedHereMeta,
        ),
      );
    }
    if (data.containsKey('parent_id')) {
      context.handle(
        _parentIdMeta,
        parentId.isAcceptableOrUnknown(data['parent_id']!, _parentIdMeta),
      );
    }
    if (data.containsKey('quoted_message_id')) {
      context.handle(
        _quotedMessageIdMeta,
        quotedMessageId.isAcceptableOrUnknown(
          data['quoted_message_id']!,
          _quotedMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('poll_id')) {
      context.handle(
        _pollIdMeta,
        pollId.isAcceptableOrUnknown(data['poll_id']!, _pollIdMeta),
      );
    }
    if (data.containsKey('reply_count')) {
      context.handle(
        _replyCountMeta,
        replyCount.isAcceptableOrUnknown(data['reply_count']!, _replyCountMeta),
      );
    }
    if (data.containsKey('show_in_channel')) {
      context.handle(
        _showInChannelMeta,
        showInChannel.isAcceptableOrUnknown(
          data['show_in_channel']!,
          _showInChannelMeta,
        ),
      );
    }
    if (data.containsKey('shadowed')) {
      context.handle(
        _shadowedMeta,
        shadowed.isAcceptableOrUnknown(data['shadowed']!, _shadowedMeta),
      );
    }
    if (data.containsKey('silent')) {
      context.handle(
        _silentMeta,
        silent.isAcceptableOrUnknown(data['silent']!, _silentMeta),
      );
    }
    if (data.containsKey('command')) {
      context.handle(
        _commandMeta,
        command.isAcceptableOrUnknown(data['command']!, _commandMeta),
      );
    }
    if (data.containsKey('local_created_at')) {
      context.handle(
        _localCreatedAtMeta,
        localCreatedAt.isAcceptableOrUnknown(
          data['local_created_at']!,
          _localCreatedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_created_at')) {
      context.handle(
        _remoteCreatedAtMeta,
        remoteCreatedAt.isAcceptableOrUnknown(
          data['remote_created_at']!,
          _remoteCreatedAtMeta,
        ),
      );
    }
    if (data.containsKey('local_updated_at')) {
      context.handle(
        _localUpdatedAtMeta,
        localUpdatedAt.isAcceptableOrUnknown(
          data['local_updated_at']!,
          _localUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_updated_at')) {
      context.handle(
        _remoteUpdatedAtMeta,
        remoteUpdatedAt.isAcceptableOrUnknown(
          data['remote_updated_at']!,
          _remoteUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('local_deleted_at')) {
      context.handle(
        _localDeletedAtMeta,
        localDeletedAt.isAcceptableOrUnknown(
          data['local_deleted_at']!,
          _localDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('remote_deleted_at')) {
      context.handle(
        _remoteDeletedAtMeta,
        remoteDeletedAt.isAcceptableOrUnknown(
          data['remote_deleted_at']!,
          _remoteDeletedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_for_me')) {
      context.handle(
        _deletedForMeMeta,
        deletedForMe.isAcceptableOrUnknown(
          data['deleted_for_me']!,
          _deletedForMeMeta,
        ),
      );
    }
    if (data.containsKey('message_text_updated_at')) {
      context.handle(
        _messageTextUpdatedAtMeta,
        messageTextUpdatedAt.isAcceptableOrUnknown(
          data['message_text_updated_at']!,
          _messageTextUpdatedAtMeta,
        ),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('channel_role')) {
      context.handle(
        _channelRoleMeta,
        channelRole.isAcceptableOrUnknown(
          data['channel_role']!,
          _channelRoleMeta,
        ),
      );
    }
    if (data.containsKey('pinned')) {
      context.handle(
        _pinnedMeta,
        pinned.isAcceptableOrUnknown(data['pinned']!, _pinnedMeta),
      );
    }
    if (data.containsKey('pinned_at')) {
      context.handle(
        _pinnedAtMeta,
        pinnedAt.isAcceptableOrUnknown(data['pinned_at']!, _pinnedAtMeta),
      );
    }
    if (data.containsKey('pin_expires')) {
      context.handle(
        _pinExpiresMeta,
        pinExpires.isAcceptableOrUnknown(data['pin_expires']!, _pinExpiresMeta),
      );
    }
    if (data.containsKey('pinned_by_user_id')) {
      context.handle(
        _pinnedByUserIdMeta,
        pinnedByUserId.isAcceptableOrUnknown(
          data['pinned_by_user_id']!,
          _pinnedByUserIdMeta,
        ),
      );
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    if (data.containsKey('html')) {
      context.handle(
        _htmlMeta,
        html.isAcceptableOrUnknown(data['html']!, _htmlMeta),
      );
    }
    if (data.containsKey('mml')) {
      context.handle(
        _mmlMeta,
        mml.isAcceptableOrUnknown(data['mml']!, _mmlMeta),
      );
    }
    if (data.containsKey('deleted_reply_count')) {
      context.handle(
        _deletedReplyCountMeta,
        deletedReplyCount.isAcceptableOrUnknown(
          data['deleted_reply_count']!,
          _deletedReplyCountMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PinnedMessageEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PinnedMessageEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      messageText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_text'],
      ),
      attachments: $PinnedMessagesTable.$converterattachments.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}attachments'],
        )!,
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      mentionedChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mentioned_channel'],
      ),
      mentionedGroupIds: $PinnedMessagesTable.$convertermentionedGroupIdsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_group_ids'],
        ),
      ),
      mentionedGroups: $PinnedMessagesTable.$convertermentionedGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_groups'],
        ),
      ),
      mentionedHere: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}mentioned_here'],
      ),
      mentionedRoles: $PinnedMessagesTable.$convertermentionedRolesn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_roles'],
        ),
      ),
      mentionedUsers: $PinnedMessagesTable.$convertermentionedUsers.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mentioned_users'],
        )!,
      ),
      reactionGroups: $PinnedMessagesTable.$converterreactionGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}reaction_groups'],
        ),
      ),
      markGroups: $PinnedMessagesTable.$convertermarkGroupsn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}mark_groups'],
        ),
      ),
      ownMarks: $PinnedMessagesTable.$converterownMarksn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}own_marks'],
        ),
      ),
      parentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parent_id'],
      ),
      quotedMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}quoted_message_id'],
      ),
      pollId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_id'],
      ),
      replyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reply_count'],
      ),
      showInChannel: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_in_channel'],
      ),
      shadowed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shadowed'],
      )!,
      silent: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}silent'],
      )!,
      command: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}command'],
      ),
      localCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_created_at'],
      ),
      remoteCreatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_created_at'],
      ),
      localUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_updated_at'],
      ),
      remoteUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_updated_at'],
      ),
      localDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}local_deleted_at'],
      ),
      remoteDeletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}remote_deleted_at'],
      ),
      deletedForMe: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}deleted_for_me'],
      ),
      messageTextUpdatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}message_text_updated_at'],
      ),
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      channelRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_role'],
      ),
      pinned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}pinned'],
      )!,
      pinnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pinned_at'],
      ),
      pinExpires: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pin_expires'],
      ),
      pinnedByUserId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}pinned_by_user_id'],
      ),
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
      i18n: $PinnedMessagesTable.$converteri18n.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}i18n'],
        ),
      ),
      restrictedVisibility: $PinnedMessagesTable.$converterrestrictedVisibilityn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}restricted_visibility'],
        ),
      ),
      html: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}html'],
      ),
      mml: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}mml'],
      ),
      deletedReplyCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}deleted_reply_count'],
      ),
      custom: $PinnedMessagesTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $PinnedMessagesTable createAlias(String alias) {
    return $PinnedMessagesTable(attachedDatabase, alias);
  }

  static TypeConverter<List<String>, String> $converterattachments = ListConverter<String>();
  static TypeConverter<List<String>, String> $convertermentionedGroupIds = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedGroupIdsn = NullAwareTypeConverter.wrap(
    $convertermentionedGroupIds,
  );
  static TypeConverter<List<String>, String> $convertermentionedGroups = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedGroupsn = NullAwareTypeConverter.wrap(
    $convertermentionedGroups,
  );
  static TypeConverter<List<String>, String> $convertermentionedRoles = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $convertermentionedRolesn = NullAwareTypeConverter.wrap(
    $convertermentionedRoles,
  );
  static TypeConverter<List<String>, String> $convertermentionedUsers = ListConverter<String>();
  static TypeConverter<Map<String, ReactionGroup>, String> $converterreactionGroups = ReactionGroupsConverter();
  static TypeConverter<Map<String, ReactionGroup>?, String?> $converterreactionGroupsn = NullAwareTypeConverter.wrap(
    $converterreactionGroups,
  );
  static TypeConverter<Map<MessageMarkType, MarkGroup>, String> $convertermarkGroups = MarkGroupsConverter();
  static TypeConverter<Map<MessageMarkType, MarkGroup>?, String?> $convertermarkGroupsn = NullAwareTypeConverter.wrap(
    $convertermarkGroups,
  );
  static TypeConverter<List<String>, String> $converterownMarks = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterownMarksn = NullAwareTypeConverter.wrap($converterownMarks);
  static TypeConverter<Map<String, String>?, String?> $converteri18n = NullableMapConverter<String>();
  static TypeConverter<List<String>, String> $converterrestrictedVisibility = ListConverter<String>();
  static TypeConverter<List<String>?, String?> $converterrestrictedVisibilityn = NullAwareTypeConverter.wrap(
    $converterrestrictedVisibility,
  );
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class PinnedMessageEntity extends DataClass implements Insertable<PinnedMessageEntity> {
  /// The message id
  final String id;

  /// The text of this message
  final String? messageText;

  /// The list of attachments, either provided by the user
  /// or generated from a command or as a result of URL scraping.
  final List<String> attachments;

  /// The current state of the message.
  final String state;

  /// The message type
  final String type;

  /// True if the message contains a "@channel" mention.
  final bool? mentionedChannel;

  /// The list of group ids mentioned in the message.
  final List<String>? mentionedGroupIds;

  /// The list of groups mentioned in the message,
  /// hydrated by the server from [mentionedGroupIds].
  final List<String>? mentionedGroups;

  /// True if the message contains a "@here" mention.
  final bool? mentionedHere;

  /// The list of roles mentioned in the message.
  final List<String>? mentionedRoles;

  /// The list of user mentioned in the message
  final List<String> mentionedUsers;

  /// A map describing the reaction group for every reaction
  final Map<String, ReactionGroup>? reactionGroups;

  /// The users who marked the message, by mark type.
  final Map<MessageMarkType, MarkGroup>? markGroups;

  /// The marks the current user put on the message.
  final List<String>? ownMarks;

  /// The ID of the parent message, if the message is a thread reply.
  final String? parentId;

  /// The ID of the quoted message, if the message is a quoted reply.
  final String? quotedMessageId;

  /// The ID of the poll, if the message is a poll.
  final String? pollId;

  /// Number of replies for this message.
  final int? replyCount;

  /// Check if this message needs to show in the channel.
  final bool? showInChannel;

  /// If true the message is shadowed
  final bool shadowed;

  /// If true the message is silent
  final bool silent;

  /// A used command name.
  final String? command;

  /// The DateTime on which the message was created on the client.
  final DateTime? localCreatedAt;

  /// The DateTime on which the message was created on the server.
  final DateTime? remoteCreatedAt;

  /// The DateTime on which the message was updated on the client.
  final DateTime? localUpdatedAt;

  /// The DateTime on which the message was updated on the server.
  final DateTime? remoteUpdatedAt;

  /// The DateTime on which the message was deleted on the client.
  final DateTime? localDeletedAt;

  /// The DateTime on which the message was deleted on the server.
  final DateTime? remoteDeletedAt;

  /// Whether the message was deleted only for the current user.
  final bool? deletedForMe;

  /// The DateTime at which the message text was edited
  final DateTime? messageTextUpdatedAt;

  /// Id of the User who sent the message
  final String? userId;

  /// The channel role of the user who sent the message
  final String? channelRole;

  /// Whether the message is pinned or not
  final bool pinned;

  /// The DateTime at which the message was pinned
  final DateTime? pinnedAt;

  /// The DateTime on which the message pin expires
  final DateTime? pinExpires;

  /// Id of the User who pinned the message
  final String? pinnedByUserId;

  /// The channel cid of which this message is part of
  final String channelCid;

  /// A Map of [messageText] translations.
  final Map<String, String>? i18n;

  /// The list of user ids that should be able to see the message.
  final List<String>? restrictedVisibility;

  /// The message rendered as HTML.
  final String? html;

  /// The message markup language (MML) source of the message.
  final String? mml;

  /// The number of replies to the message that were deleted.
  final int? deletedReplyCount;

  /// Custom data attached to the message.
  final Map<String, dynamic>? custom;
  const PinnedMessageEntity({
    required this.id,
    this.messageText,
    required this.attachments,
    required this.state,
    required this.type,
    this.mentionedChannel,
    this.mentionedGroupIds,
    this.mentionedGroups,
    this.mentionedHere,
    this.mentionedRoles,
    required this.mentionedUsers,
    this.reactionGroups,
    this.markGroups,
    this.ownMarks,
    this.parentId,
    this.quotedMessageId,
    this.pollId,
    this.replyCount,
    this.showInChannel,
    required this.shadowed,
    required this.silent,
    this.command,
    this.localCreatedAt,
    this.remoteCreatedAt,
    this.localUpdatedAt,
    this.remoteUpdatedAt,
    this.localDeletedAt,
    this.remoteDeletedAt,
    this.deletedForMe,
    this.messageTextUpdatedAt,
    this.userId,
    this.channelRole,
    required this.pinned,
    this.pinnedAt,
    this.pinExpires,
    this.pinnedByUserId,
    required this.channelCid,
    this.i18n,
    this.restrictedVisibility,
    this.html,
    this.mml,
    this.deletedReplyCount,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || messageText != null) {
      map['message_text'] = Variable<String>(messageText);
    }
    {
      map['attachments'] = Variable<String>(
        $PinnedMessagesTable.$converterattachments.toSql(attachments),
      );
    }
    map['state'] = Variable<String>(state);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || mentionedChannel != null) {
      map['mentioned_channel'] = Variable<bool>(mentionedChannel);
    }
    if (!nullToAbsent || mentionedGroupIds != null) {
      map['mentioned_group_ids'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedGroupIdsn.toSql(
          mentionedGroupIds,
        ),
      );
    }
    if (!nullToAbsent || mentionedGroups != null) {
      map['mentioned_groups'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedGroupsn.toSql(mentionedGroups),
      );
    }
    if (!nullToAbsent || mentionedHere != null) {
      map['mentioned_here'] = Variable<bool>(mentionedHere);
    }
    if (!nullToAbsent || mentionedRoles != null) {
      map['mentioned_roles'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedRolesn.toSql(mentionedRoles),
      );
    }
    {
      map['mentioned_users'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedUsers.toSql(mentionedUsers),
      );
    }
    if (!nullToAbsent || reactionGroups != null) {
      map['reaction_groups'] = Variable<String>(
        $PinnedMessagesTable.$converterreactionGroupsn.toSql(reactionGroups),
      );
    }
    if (!nullToAbsent || markGroups != null) {
      map['mark_groups'] = Variable<String>(
        $PinnedMessagesTable.$convertermarkGroupsn.toSql(markGroups),
      );
    }
    if (!nullToAbsent || ownMarks != null) {
      map['own_marks'] = Variable<String>(
        $PinnedMessagesTable.$converterownMarksn.toSql(ownMarks),
      );
    }
    if (!nullToAbsent || parentId != null) {
      map['parent_id'] = Variable<String>(parentId);
    }
    if (!nullToAbsent || quotedMessageId != null) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId);
    }
    if (!nullToAbsent || pollId != null) {
      map['poll_id'] = Variable<String>(pollId);
    }
    if (!nullToAbsent || replyCount != null) {
      map['reply_count'] = Variable<int>(replyCount);
    }
    if (!nullToAbsent || showInChannel != null) {
      map['show_in_channel'] = Variable<bool>(showInChannel);
    }
    map['shadowed'] = Variable<bool>(shadowed);
    map['silent'] = Variable<bool>(silent);
    if (!nullToAbsent || command != null) {
      map['command'] = Variable<String>(command);
    }
    if (!nullToAbsent || localCreatedAt != null) {
      map['local_created_at'] = Variable<DateTime>(localCreatedAt);
    }
    if (!nullToAbsent || remoteCreatedAt != null) {
      map['remote_created_at'] = Variable<DateTime>(remoteCreatedAt);
    }
    if (!nullToAbsent || localUpdatedAt != null) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt);
    }
    if (!nullToAbsent || remoteUpdatedAt != null) {
      map['remote_updated_at'] = Variable<DateTime>(remoteUpdatedAt);
    }
    if (!nullToAbsent || localDeletedAt != null) {
      map['local_deleted_at'] = Variable<DateTime>(localDeletedAt);
    }
    if (!nullToAbsent || remoteDeletedAt != null) {
      map['remote_deleted_at'] = Variable<DateTime>(remoteDeletedAt);
    }
    if (!nullToAbsent || deletedForMe != null) {
      map['deleted_for_me'] = Variable<bool>(deletedForMe);
    }
    if (!nullToAbsent || messageTextUpdatedAt != null) {
      map['message_text_updated_at'] = Variable<DateTime>(messageTextUpdatedAt);
    }
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || channelRole != null) {
      map['channel_role'] = Variable<String>(channelRole);
    }
    map['pinned'] = Variable<bool>(pinned);
    if (!nullToAbsent || pinnedAt != null) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt);
    }
    if (!nullToAbsent || pinExpires != null) {
      map['pin_expires'] = Variable<DateTime>(pinExpires);
    }
    if (!nullToAbsent || pinnedByUserId != null) {
      map['pinned_by_user_id'] = Variable<String>(pinnedByUserId);
    }
    map['channel_cid'] = Variable<String>(channelCid);
    if (!nullToAbsent || i18n != null) {
      map['i18n'] = Variable<String>(
        $PinnedMessagesTable.$converteri18n.toSql(i18n),
      );
    }
    if (!nullToAbsent || restrictedVisibility != null) {
      map['restricted_visibility'] = Variable<String>(
        $PinnedMessagesTable.$converterrestrictedVisibilityn.toSql(
          restrictedVisibility,
        ),
      );
    }
    if (!nullToAbsent || html != null) {
      map['html'] = Variable<String>(html);
    }
    if (!nullToAbsent || mml != null) {
      map['mml'] = Variable<String>(mml);
    }
    if (!nullToAbsent || deletedReplyCount != null) {
      map['deleted_reply_count'] = Variable<int>(deletedReplyCount);
    }
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $PinnedMessagesTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory PinnedMessageEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PinnedMessageEntity(
      id: serializer.fromJson<String>(json['id']),
      messageText: serializer.fromJson<String?>(json['messageText']),
      attachments: serializer.fromJson<List<String>>(json['attachments']),
      state: serializer.fromJson<String>(json['state']),
      type: serializer.fromJson<String>(json['type']),
      mentionedChannel: serializer.fromJson<bool?>(json['mentionedChannel']),
      mentionedGroupIds: serializer.fromJson<List<String>?>(
        json['mentionedGroupIds'],
      ),
      mentionedGroups: serializer.fromJson<List<String>?>(
        json['mentionedGroups'],
      ),
      mentionedHere: serializer.fromJson<bool?>(json['mentionedHere']),
      mentionedRoles: serializer.fromJson<List<String>?>(
        json['mentionedRoles'],
      ),
      mentionedUsers: serializer.fromJson<List<String>>(json['mentionedUsers']),
      reactionGroups: serializer.fromJson<Map<String, ReactionGroup>?>(
        json['reactionGroups'],
      ),
      markGroups: serializer.fromJson<Map<MessageMarkType, MarkGroup>?>(
        json['markGroups'],
      ),
      ownMarks: serializer.fromJson<List<String>?>(json['ownMarks']),
      parentId: serializer.fromJson<String?>(json['parentId']),
      quotedMessageId: serializer.fromJson<String?>(json['quotedMessageId']),
      pollId: serializer.fromJson<String?>(json['pollId']),
      replyCount: serializer.fromJson<int?>(json['replyCount']),
      showInChannel: serializer.fromJson<bool?>(json['showInChannel']),
      shadowed: serializer.fromJson<bool>(json['shadowed']),
      silent: serializer.fromJson<bool>(json['silent']),
      command: serializer.fromJson<String?>(json['command']),
      localCreatedAt: serializer.fromJson<DateTime?>(json['localCreatedAt']),
      remoteCreatedAt: serializer.fromJson<DateTime?>(json['remoteCreatedAt']),
      localUpdatedAt: serializer.fromJson<DateTime?>(json['localUpdatedAt']),
      remoteUpdatedAt: serializer.fromJson<DateTime?>(json['remoteUpdatedAt']),
      localDeletedAt: serializer.fromJson<DateTime?>(json['localDeletedAt']),
      remoteDeletedAt: serializer.fromJson<DateTime?>(json['remoteDeletedAt']),
      deletedForMe: serializer.fromJson<bool?>(json['deletedForMe']),
      messageTextUpdatedAt: serializer.fromJson<DateTime?>(
        json['messageTextUpdatedAt'],
      ),
      userId: serializer.fromJson<String?>(json['userId']),
      channelRole: serializer.fromJson<String?>(json['channelRole']),
      pinned: serializer.fromJson<bool>(json['pinned']),
      pinnedAt: serializer.fromJson<DateTime?>(json['pinnedAt']),
      pinExpires: serializer.fromJson<DateTime?>(json['pinExpires']),
      pinnedByUserId: serializer.fromJson<String?>(json['pinnedByUserId']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
      i18n: serializer.fromJson<Map<String, String>?>(json['i18n']),
      restrictedVisibility: serializer.fromJson<List<String>?>(
        json['restrictedVisibility'],
      ),
      html: serializer.fromJson<String?>(json['html']),
      mml: serializer.fromJson<String?>(json['mml']),
      deletedReplyCount: serializer.fromJson<int?>(json['deletedReplyCount']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'messageText': serializer.toJson<String?>(messageText),
      'attachments': serializer.toJson<List<String>>(attachments),
      'state': serializer.toJson<String>(state),
      'type': serializer.toJson<String>(type),
      'mentionedChannel': serializer.toJson<bool?>(mentionedChannel),
      'mentionedGroupIds': serializer.toJson<List<String>?>(mentionedGroupIds),
      'mentionedGroups': serializer.toJson<List<String>?>(mentionedGroups),
      'mentionedHere': serializer.toJson<bool?>(mentionedHere),
      'mentionedRoles': serializer.toJson<List<String>?>(mentionedRoles),
      'mentionedUsers': serializer.toJson<List<String>>(mentionedUsers),
      'reactionGroups': serializer.toJson<Map<String, ReactionGroup>?>(
        reactionGroups,
      ),
      'markGroups': serializer.toJson<Map<MessageMarkType, MarkGroup>?>(
        markGroups,
      ),
      'ownMarks': serializer.toJson<List<String>?>(ownMarks),
      'parentId': serializer.toJson<String?>(parentId),
      'quotedMessageId': serializer.toJson<String?>(quotedMessageId),
      'pollId': serializer.toJson<String?>(pollId),
      'replyCount': serializer.toJson<int?>(replyCount),
      'showInChannel': serializer.toJson<bool?>(showInChannel),
      'shadowed': serializer.toJson<bool>(shadowed),
      'silent': serializer.toJson<bool>(silent),
      'command': serializer.toJson<String?>(command),
      'localCreatedAt': serializer.toJson<DateTime?>(localCreatedAt),
      'remoteCreatedAt': serializer.toJson<DateTime?>(remoteCreatedAt),
      'localUpdatedAt': serializer.toJson<DateTime?>(localUpdatedAt),
      'remoteUpdatedAt': serializer.toJson<DateTime?>(remoteUpdatedAt),
      'localDeletedAt': serializer.toJson<DateTime?>(localDeletedAt),
      'remoteDeletedAt': serializer.toJson<DateTime?>(remoteDeletedAt),
      'deletedForMe': serializer.toJson<bool?>(deletedForMe),
      'messageTextUpdatedAt': serializer.toJson<DateTime?>(
        messageTextUpdatedAt,
      ),
      'userId': serializer.toJson<String?>(userId),
      'channelRole': serializer.toJson<String?>(channelRole),
      'pinned': serializer.toJson<bool>(pinned),
      'pinnedAt': serializer.toJson<DateTime?>(pinnedAt),
      'pinExpires': serializer.toJson<DateTime?>(pinExpires),
      'pinnedByUserId': serializer.toJson<String?>(pinnedByUserId),
      'channelCid': serializer.toJson<String>(channelCid),
      'i18n': serializer.toJson<Map<String, String>?>(i18n),
      'restrictedVisibility': serializer.toJson<List<String>?>(
        restrictedVisibility,
      ),
      'html': serializer.toJson<String?>(html),
      'mml': serializer.toJson<String?>(mml),
      'deletedReplyCount': serializer.toJson<int?>(deletedReplyCount),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  PinnedMessageEntity copyWith({
    String? id,
    Value<String?> messageText = const Value.absent(),
    List<String>? attachments,
    String? state,
    String? type,
    Value<bool?> mentionedChannel = const Value.absent(),
    Value<List<String>?> mentionedGroupIds = const Value.absent(),
    Value<List<String>?> mentionedGroups = const Value.absent(),
    Value<bool?> mentionedHere = const Value.absent(),
    Value<List<String>?> mentionedRoles = const Value.absent(),
    List<String>? mentionedUsers,
    Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
    Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
    Value<List<String>?> ownMarks = const Value.absent(),
    Value<String?> parentId = const Value.absent(),
    Value<String?> quotedMessageId = const Value.absent(),
    Value<String?> pollId = const Value.absent(),
    Value<int?> replyCount = const Value.absent(),
    Value<bool?> showInChannel = const Value.absent(),
    bool? shadowed,
    bool? silent,
    Value<String?> command = const Value.absent(),
    Value<DateTime?> localCreatedAt = const Value.absent(),
    Value<DateTime?> remoteCreatedAt = const Value.absent(),
    Value<DateTime?> localUpdatedAt = const Value.absent(),
    Value<DateTime?> remoteUpdatedAt = const Value.absent(),
    Value<DateTime?> localDeletedAt = const Value.absent(),
    Value<DateTime?> remoteDeletedAt = const Value.absent(),
    Value<bool?> deletedForMe = const Value.absent(),
    Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
    Value<String?> userId = const Value.absent(),
    Value<String?> channelRole = const Value.absent(),
    bool? pinned,
    Value<DateTime?> pinnedAt = const Value.absent(),
    Value<DateTime?> pinExpires = const Value.absent(),
    Value<String?> pinnedByUserId = const Value.absent(),
    String? channelCid,
    Value<Map<String, String>?> i18n = const Value.absent(),
    Value<List<String>?> restrictedVisibility = const Value.absent(),
    Value<String?> html = const Value.absent(),
    Value<String?> mml = const Value.absent(),
    Value<int?> deletedReplyCount = const Value.absent(),
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => PinnedMessageEntity(
    id: id ?? this.id,
    messageText: messageText.present ? messageText.value : this.messageText,
    attachments: attachments ?? this.attachments,
    state: state ?? this.state,
    type: type ?? this.type,
    mentionedChannel: mentionedChannel.present ? mentionedChannel.value : this.mentionedChannel,
    mentionedGroupIds: mentionedGroupIds.present ? mentionedGroupIds.value : this.mentionedGroupIds,
    mentionedGroups: mentionedGroups.present ? mentionedGroups.value : this.mentionedGroups,
    mentionedHere: mentionedHere.present ? mentionedHere.value : this.mentionedHere,
    mentionedRoles: mentionedRoles.present ? mentionedRoles.value : this.mentionedRoles,
    mentionedUsers: mentionedUsers ?? this.mentionedUsers,
    reactionGroups: reactionGroups.present ? reactionGroups.value : this.reactionGroups,
    markGroups: markGroups.present ? markGroups.value : this.markGroups,
    ownMarks: ownMarks.present ? ownMarks.value : this.ownMarks,
    parentId: parentId.present ? parentId.value : this.parentId,
    quotedMessageId: quotedMessageId.present ? quotedMessageId.value : this.quotedMessageId,
    pollId: pollId.present ? pollId.value : this.pollId,
    replyCount: replyCount.present ? replyCount.value : this.replyCount,
    showInChannel: showInChannel.present ? showInChannel.value : this.showInChannel,
    shadowed: shadowed ?? this.shadowed,
    silent: silent ?? this.silent,
    command: command.present ? command.value : this.command,
    localCreatedAt: localCreatedAt.present ? localCreatedAt.value : this.localCreatedAt,
    remoteCreatedAt: remoteCreatedAt.present ? remoteCreatedAt.value : this.remoteCreatedAt,
    localUpdatedAt: localUpdatedAt.present ? localUpdatedAt.value : this.localUpdatedAt,
    remoteUpdatedAt: remoteUpdatedAt.present ? remoteUpdatedAt.value : this.remoteUpdatedAt,
    localDeletedAt: localDeletedAt.present ? localDeletedAt.value : this.localDeletedAt,
    remoteDeletedAt: remoteDeletedAt.present ? remoteDeletedAt.value : this.remoteDeletedAt,
    deletedForMe: deletedForMe.present ? deletedForMe.value : this.deletedForMe,
    messageTextUpdatedAt: messageTextUpdatedAt.present ? messageTextUpdatedAt.value : this.messageTextUpdatedAt,
    userId: userId.present ? userId.value : this.userId,
    channelRole: channelRole.present ? channelRole.value : this.channelRole,
    pinned: pinned ?? this.pinned,
    pinnedAt: pinnedAt.present ? pinnedAt.value : this.pinnedAt,
    pinExpires: pinExpires.present ? pinExpires.value : this.pinExpires,
    pinnedByUserId: pinnedByUserId.present ? pinnedByUserId.value : this.pinnedByUserId,
    channelCid: channelCid ?? this.channelCid,
    i18n: i18n.present ? i18n.value : this.i18n,
    restrictedVisibility: restrictedVisibility.present ? restrictedVisibility.value : this.restrictedVisibility,
    html: html.present ? html.value : this.html,
    mml: mml.present ? mml.value : this.mml,
    deletedReplyCount: deletedReplyCount.present ? deletedReplyCount.value : this.deletedReplyCount,
    custom: custom.present ? custom.value : this.custom,
  );
  PinnedMessageEntity copyWithCompanion(PinnedMessagesCompanion data) {
    return PinnedMessageEntity(
      id: data.id.present ? data.id.value : this.id,
      messageText: data.messageText.present ? data.messageText.value : this.messageText,
      attachments: data.attachments.present ? data.attachments.value : this.attachments,
      state: data.state.present ? data.state.value : this.state,
      type: data.type.present ? data.type.value : this.type,
      mentionedChannel: data.mentionedChannel.present ? data.mentionedChannel.value : this.mentionedChannel,
      mentionedGroupIds: data.mentionedGroupIds.present ? data.mentionedGroupIds.value : this.mentionedGroupIds,
      mentionedGroups: data.mentionedGroups.present ? data.mentionedGroups.value : this.mentionedGroups,
      mentionedHere: data.mentionedHere.present ? data.mentionedHere.value : this.mentionedHere,
      mentionedRoles: data.mentionedRoles.present ? data.mentionedRoles.value : this.mentionedRoles,
      mentionedUsers: data.mentionedUsers.present ? data.mentionedUsers.value : this.mentionedUsers,
      reactionGroups: data.reactionGroups.present ? data.reactionGroups.value : this.reactionGroups,
      markGroups: data.markGroups.present ? data.markGroups.value : this.markGroups,
      ownMarks: data.ownMarks.present ? data.ownMarks.value : this.ownMarks,
      parentId: data.parentId.present ? data.parentId.value : this.parentId,
      quotedMessageId: data.quotedMessageId.present ? data.quotedMessageId.value : this.quotedMessageId,
      pollId: data.pollId.present ? data.pollId.value : this.pollId,
      replyCount: data.replyCount.present ? data.replyCount.value : this.replyCount,
      showInChannel: data.showInChannel.present ? data.showInChannel.value : this.showInChannel,
      shadowed: data.shadowed.present ? data.shadowed.value : this.shadowed,
      silent: data.silent.present ? data.silent.value : this.silent,
      command: data.command.present ? data.command.value : this.command,
      localCreatedAt: data.localCreatedAt.present ? data.localCreatedAt.value : this.localCreatedAt,
      remoteCreatedAt: data.remoteCreatedAt.present ? data.remoteCreatedAt.value : this.remoteCreatedAt,
      localUpdatedAt: data.localUpdatedAt.present ? data.localUpdatedAt.value : this.localUpdatedAt,
      remoteUpdatedAt: data.remoteUpdatedAt.present ? data.remoteUpdatedAt.value : this.remoteUpdatedAt,
      localDeletedAt: data.localDeletedAt.present ? data.localDeletedAt.value : this.localDeletedAt,
      remoteDeletedAt: data.remoteDeletedAt.present ? data.remoteDeletedAt.value : this.remoteDeletedAt,
      deletedForMe: data.deletedForMe.present ? data.deletedForMe.value : this.deletedForMe,
      messageTextUpdatedAt: data.messageTextUpdatedAt.present
          ? data.messageTextUpdatedAt.value
          : this.messageTextUpdatedAt,
      userId: data.userId.present ? data.userId.value : this.userId,
      channelRole: data.channelRole.present ? data.channelRole.value : this.channelRole,
      pinned: data.pinned.present ? data.pinned.value : this.pinned,
      pinnedAt: data.pinnedAt.present ? data.pinnedAt.value : this.pinnedAt,
      pinExpires: data.pinExpires.present ? data.pinExpires.value : this.pinExpires,
      pinnedByUserId: data.pinnedByUserId.present ? data.pinnedByUserId.value : this.pinnedByUserId,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      i18n: data.i18n.present ? data.i18n.value : this.i18n,
      restrictedVisibility: data.restrictedVisibility.present
          ? data.restrictedVisibility.value
          : this.restrictedVisibility,
      html: data.html.present ? data.html.value : this.html,
      mml: data.mml.present ? data.mml.value : this.mml,
      deletedReplyCount: data.deletedReplyCount.present ? data.deletedReplyCount.value : this.deletedReplyCount,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PinnedMessageEntity(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('state: $state, ')
          ..write('type: $type, ')
          ..write('mentionedChannel: $mentionedChannel, ')
          ..write('mentionedGroupIds: $mentionedGroupIds, ')
          ..write('mentionedGroups: $mentionedGroups, ')
          ..write('mentionedHere: $mentionedHere, ')
          ..write('mentionedRoles: $mentionedRoles, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('reactionGroups: $reactionGroups, ')
          ..write('markGroups: $markGroups, ')
          ..write('ownMarks: $ownMarks, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('replyCount: $replyCount, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('shadowed: $shadowed, ')
          ..write('silent: $silent, ')
          ..write('command: $command, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('remoteCreatedAt: $remoteCreatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('remoteUpdatedAt: $remoteUpdatedAt, ')
          ..write('localDeletedAt: $localDeletedAt, ')
          ..write('remoteDeletedAt: $remoteDeletedAt, ')
          ..write('deletedForMe: $deletedForMe, ')
          ..write('messageTextUpdatedAt: $messageTextUpdatedAt, ')
          ..write('userId: $userId, ')
          ..write('channelRole: $channelRole, ')
          ..write('pinned: $pinned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('pinExpires: $pinExpires, ')
          ..write('pinnedByUserId: $pinnedByUserId, ')
          ..write('channelCid: $channelCid, ')
          ..write('i18n: $i18n, ')
          ..write('restrictedVisibility: $restrictedVisibility, ')
          ..write('html: $html, ')
          ..write('mml: $mml, ')
          ..write('deletedReplyCount: $deletedReplyCount, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    id,
    messageText,
    attachments,
    state,
    type,
    mentionedChannel,
    mentionedGroupIds,
    mentionedGroups,
    mentionedHere,
    mentionedRoles,
    mentionedUsers,
    reactionGroups,
    markGroups,
    ownMarks,
    parentId,
    quotedMessageId,
    pollId,
    replyCount,
    showInChannel,
    shadowed,
    silent,
    command,
    localCreatedAt,
    remoteCreatedAt,
    localUpdatedAt,
    remoteUpdatedAt,
    localDeletedAt,
    remoteDeletedAt,
    deletedForMe,
    messageTextUpdatedAt,
    userId,
    channelRole,
    pinned,
    pinnedAt,
    pinExpires,
    pinnedByUserId,
    channelCid,
    i18n,
    restrictedVisibility,
    html,
    mml,
    deletedReplyCount,
    custom,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PinnedMessageEntity &&
          other.id == this.id &&
          other.messageText == this.messageText &&
          other.attachments == this.attachments &&
          other.state == this.state &&
          other.type == this.type &&
          other.mentionedChannel == this.mentionedChannel &&
          other.mentionedGroupIds == this.mentionedGroupIds &&
          other.mentionedGroups == this.mentionedGroups &&
          other.mentionedHere == this.mentionedHere &&
          other.mentionedRoles == this.mentionedRoles &&
          other.mentionedUsers == this.mentionedUsers &&
          other.reactionGroups == this.reactionGroups &&
          other.markGroups == this.markGroups &&
          other.ownMarks == this.ownMarks &&
          other.parentId == this.parentId &&
          other.quotedMessageId == this.quotedMessageId &&
          other.pollId == this.pollId &&
          other.replyCount == this.replyCount &&
          other.showInChannel == this.showInChannel &&
          other.shadowed == this.shadowed &&
          other.silent == this.silent &&
          other.command == this.command &&
          other.localCreatedAt == this.localCreatedAt &&
          other.remoteCreatedAt == this.remoteCreatedAt &&
          other.localUpdatedAt == this.localUpdatedAt &&
          other.remoteUpdatedAt == this.remoteUpdatedAt &&
          other.localDeletedAt == this.localDeletedAt &&
          other.remoteDeletedAt == this.remoteDeletedAt &&
          other.deletedForMe == this.deletedForMe &&
          other.messageTextUpdatedAt == this.messageTextUpdatedAt &&
          other.userId == this.userId &&
          other.channelRole == this.channelRole &&
          other.pinned == this.pinned &&
          other.pinnedAt == this.pinnedAt &&
          other.pinExpires == this.pinExpires &&
          other.pinnedByUserId == this.pinnedByUserId &&
          other.channelCid == this.channelCid &&
          other.i18n == this.i18n &&
          other.restrictedVisibility == this.restrictedVisibility &&
          other.html == this.html &&
          other.mml == this.mml &&
          other.deletedReplyCount == this.deletedReplyCount &&
          other.custom == this.custom);
}

class PinnedMessagesCompanion extends UpdateCompanion<PinnedMessageEntity> {
  final Value<String> id;
  final Value<String?> messageText;
  final Value<List<String>> attachments;
  final Value<String> state;
  final Value<String> type;
  final Value<bool?> mentionedChannel;
  final Value<List<String>?> mentionedGroupIds;
  final Value<List<String>?> mentionedGroups;
  final Value<bool?> mentionedHere;
  final Value<List<String>?> mentionedRoles;
  final Value<List<String>> mentionedUsers;
  final Value<Map<String, ReactionGroup>?> reactionGroups;
  final Value<Map<MessageMarkType, MarkGroup>?> markGroups;
  final Value<List<String>?> ownMarks;
  final Value<String?> parentId;
  final Value<String?> quotedMessageId;
  final Value<String?> pollId;
  final Value<int?> replyCount;
  final Value<bool?> showInChannel;
  final Value<bool> shadowed;
  final Value<bool> silent;
  final Value<String?> command;
  final Value<DateTime?> localCreatedAt;
  final Value<DateTime?> remoteCreatedAt;
  final Value<DateTime?> localUpdatedAt;
  final Value<DateTime?> remoteUpdatedAt;
  final Value<DateTime?> localDeletedAt;
  final Value<DateTime?> remoteDeletedAt;
  final Value<bool?> deletedForMe;
  final Value<DateTime?> messageTextUpdatedAt;
  final Value<String?> userId;
  final Value<String?> channelRole;
  final Value<bool> pinned;
  final Value<DateTime?> pinnedAt;
  final Value<DateTime?> pinExpires;
  final Value<String?> pinnedByUserId;
  final Value<String> channelCid;
  final Value<Map<String, String>?> i18n;
  final Value<List<String>?> restrictedVisibility;
  final Value<String?> html;
  final Value<String?> mml;
  final Value<int?> deletedReplyCount;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const PinnedMessagesCompanion({
    this.id = const Value.absent(),
    this.messageText = const Value.absent(),
    this.attachments = const Value.absent(),
    this.state = const Value.absent(),
    this.type = const Value.absent(),
    this.mentionedChannel = const Value.absent(),
    this.mentionedGroupIds = const Value.absent(),
    this.mentionedGroups = const Value.absent(),
    this.mentionedHere = const Value.absent(),
    this.mentionedRoles = const Value.absent(),
    this.mentionedUsers = const Value.absent(),
    this.reactionGroups = const Value.absent(),
    this.markGroups = const Value.absent(),
    this.ownMarks = const Value.absent(),
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.replyCount = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.shadowed = const Value.absent(),
    this.silent = const Value.absent(),
    this.command = const Value.absent(),
    this.localCreatedAt = const Value.absent(),
    this.remoteCreatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.remoteUpdatedAt = const Value.absent(),
    this.localDeletedAt = const Value.absent(),
    this.remoteDeletedAt = const Value.absent(),
    this.deletedForMe = const Value.absent(),
    this.messageTextUpdatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelRole = const Value.absent(),
    this.pinned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.pinExpires = const Value.absent(),
    this.pinnedByUserId = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.i18n = const Value.absent(),
    this.restrictedVisibility = const Value.absent(),
    this.html = const Value.absent(),
    this.mml = const Value.absent(),
    this.deletedReplyCount = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PinnedMessagesCompanion.insert({
    required String id,
    this.messageText = const Value.absent(),
    required List<String> attachments,
    required String state,
    this.type = const Value.absent(),
    this.mentionedChannel = const Value.absent(),
    this.mentionedGroupIds = const Value.absent(),
    this.mentionedGroups = const Value.absent(),
    this.mentionedHere = const Value.absent(),
    this.mentionedRoles = const Value.absent(),
    required List<String> mentionedUsers,
    this.reactionGroups = const Value.absent(),
    this.markGroups = const Value.absent(),
    this.ownMarks = const Value.absent(),
    this.parentId = const Value.absent(),
    this.quotedMessageId = const Value.absent(),
    this.pollId = const Value.absent(),
    this.replyCount = const Value.absent(),
    this.showInChannel = const Value.absent(),
    this.shadowed = const Value.absent(),
    this.silent = const Value.absent(),
    this.command = const Value.absent(),
    this.localCreatedAt = const Value.absent(),
    this.remoteCreatedAt = const Value.absent(),
    this.localUpdatedAt = const Value.absent(),
    this.remoteUpdatedAt = const Value.absent(),
    this.localDeletedAt = const Value.absent(),
    this.remoteDeletedAt = const Value.absent(),
    this.deletedForMe = const Value.absent(),
    this.messageTextUpdatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelRole = const Value.absent(),
    this.pinned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.pinExpires = const Value.absent(),
    this.pinnedByUserId = const Value.absent(),
    required String channelCid,
    this.i18n = const Value.absent(),
    this.restrictedVisibility = const Value.absent(),
    this.html = const Value.absent(),
    this.mml = const Value.absent(),
    this.deletedReplyCount = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       attachments = Value(attachments),
       state = Value(state),
       mentionedUsers = Value(mentionedUsers),
       channelCid = Value(channelCid);
  static Insertable<PinnedMessageEntity> createCustom({
    Expression<String>? id,
    Expression<String>? messageText,
    Expression<String>? attachments,
    Expression<String>? state,
    Expression<String>? type,
    Expression<bool>? mentionedChannel,
    Expression<String>? mentionedGroupIds,
    Expression<String>? mentionedGroups,
    Expression<bool>? mentionedHere,
    Expression<String>? mentionedRoles,
    Expression<String>? mentionedUsers,
    Expression<String>? reactionGroups,
    Expression<String>? markGroups,
    Expression<String>? ownMarks,
    Expression<String>? parentId,
    Expression<String>? quotedMessageId,
    Expression<String>? pollId,
    Expression<int>? replyCount,
    Expression<bool>? showInChannel,
    Expression<bool>? shadowed,
    Expression<bool>? silent,
    Expression<String>? command,
    Expression<DateTime>? localCreatedAt,
    Expression<DateTime>? remoteCreatedAt,
    Expression<DateTime>? localUpdatedAt,
    Expression<DateTime>? remoteUpdatedAt,
    Expression<DateTime>? localDeletedAt,
    Expression<DateTime>? remoteDeletedAt,
    Expression<bool>? deletedForMe,
    Expression<DateTime>? messageTextUpdatedAt,
    Expression<String>? userId,
    Expression<String>? channelRole,
    Expression<bool>? pinned,
    Expression<DateTime>? pinnedAt,
    Expression<DateTime>? pinExpires,
    Expression<String>? pinnedByUserId,
    Expression<String>? channelCid,
    Expression<String>? i18n,
    Expression<String>? restrictedVisibility,
    Expression<String>? html,
    Expression<String>? mml,
    Expression<int>? deletedReplyCount,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (messageText != null) 'message_text': messageText,
      if (attachments != null) 'attachments': attachments,
      if (state != null) 'state': state,
      if (type != null) 'type': type,
      if (mentionedChannel != null) 'mentioned_channel': mentionedChannel,
      if (mentionedGroupIds != null) 'mentioned_group_ids': mentionedGroupIds,
      if (mentionedGroups != null) 'mentioned_groups': mentionedGroups,
      if (mentionedHere != null) 'mentioned_here': mentionedHere,
      if (mentionedRoles != null) 'mentioned_roles': mentionedRoles,
      if (mentionedUsers != null) 'mentioned_users': mentionedUsers,
      if (reactionGroups != null) 'reaction_groups': reactionGroups,
      if (markGroups != null) 'mark_groups': markGroups,
      if (ownMarks != null) 'own_marks': ownMarks,
      if (parentId != null) 'parent_id': parentId,
      if (quotedMessageId != null) 'quoted_message_id': quotedMessageId,
      if (pollId != null) 'poll_id': pollId,
      if (replyCount != null) 'reply_count': replyCount,
      if (showInChannel != null) 'show_in_channel': showInChannel,
      if (shadowed != null) 'shadowed': shadowed,
      if (silent != null) 'silent': silent,
      if (command != null) 'command': command,
      if (localCreatedAt != null) 'local_created_at': localCreatedAt,
      if (remoteCreatedAt != null) 'remote_created_at': remoteCreatedAt,
      if (localUpdatedAt != null) 'local_updated_at': localUpdatedAt,
      if (remoteUpdatedAt != null) 'remote_updated_at': remoteUpdatedAt,
      if (localDeletedAt != null) 'local_deleted_at': localDeletedAt,
      if (remoteDeletedAt != null) 'remote_deleted_at': remoteDeletedAt,
      if (deletedForMe != null) 'deleted_for_me': deletedForMe,
      if (messageTextUpdatedAt != null) 'message_text_updated_at': messageTextUpdatedAt,
      if (userId != null) 'user_id': userId,
      if (channelRole != null) 'channel_role': channelRole,
      if (pinned != null) 'pinned': pinned,
      if (pinnedAt != null) 'pinned_at': pinnedAt,
      if (pinExpires != null) 'pin_expires': pinExpires,
      if (pinnedByUserId != null) 'pinned_by_user_id': pinnedByUserId,
      if (channelCid != null) 'channel_cid': channelCid,
      if (i18n != null) 'i18n': i18n,
      if (restrictedVisibility != null) 'restricted_visibility': restrictedVisibility,
      if (html != null) 'html': html,
      if (mml != null) 'mml': mml,
      if (deletedReplyCount != null) 'deleted_reply_count': deletedReplyCount,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PinnedMessagesCompanion copyWith({
    Value<String>? id,
    Value<String?>? messageText,
    Value<List<String>>? attachments,
    Value<String>? state,
    Value<String>? type,
    Value<bool?>? mentionedChannel,
    Value<List<String>?>? mentionedGroupIds,
    Value<List<String>?>? mentionedGroups,
    Value<bool?>? mentionedHere,
    Value<List<String>?>? mentionedRoles,
    Value<List<String>>? mentionedUsers,
    Value<Map<String, ReactionGroup>?>? reactionGroups,
    Value<Map<MessageMarkType, MarkGroup>?>? markGroups,
    Value<List<String>?>? ownMarks,
    Value<String?>? parentId,
    Value<String?>? quotedMessageId,
    Value<String?>? pollId,
    Value<int?>? replyCount,
    Value<bool?>? showInChannel,
    Value<bool>? shadowed,
    Value<bool>? silent,
    Value<String?>? command,
    Value<DateTime?>? localCreatedAt,
    Value<DateTime?>? remoteCreatedAt,
    Value<DateTime?>? localUpdatedAt,
    Value<DateTime?>? remoteUpdatedAt,
    Value<DateTime?>? localDeletedAt,
    Value<DateTime?>? remoteDeletedAt,
    Value<bool?>? deletedForMe,
    Value<DateTime?>? messageTextUpdatedAt,
    Value<String?>? userId,
    Value<String?>? channelRole,
    Value<bool>? pinned,
    Value<DateTime?>? pinnedAt,
    Value<DateTime?>? pinExpires,
    Value<String?>? pinnedByUserId,
    Value<String>? channelCid,
    Value<Map<String, String>?>? i18n,
    Value<List<String>?>? restrictedVisibility,
    Value<String?>? html,
    Value<String?>? mml,
    Value<int?>? deletedReplyCount,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return PinnedMessagesCompanion(
      id: id ?? this.id,
      messageText: messageText ?? this.messageText,
      attachments: attachments ?? this.attachments,
      state: state ?? this.state,
      type: type ?? this.type,
      mentionedChannel: mentionedChannel ?? this.mentionedChannel,
      mentionedGroupIds: mentionedGroupIds ?? this.mentionedGroupIds,
      mentionedGroups: mentionedGroups ?? this.mentionedGroups,
      mentionedHere: mentionedHere ?? this.mentionedHere,
      mentionedRoles: mentionedRoles ?? this.mentionedRoles,
      mentionedUsers: mentionedUsers ?? this.mentionedUsers,
      reactionGroups: reactionGroups ?? this.reactionGroups,
      markGroups: markGroups ?? this.markGroups,
      ownMarks: ownMarks ?? this.ownMarks,
      parentId: parentId ?? this.parentId,
      quotedMessageId: quotedMessageId ?? this.quotedMessageId,
      pollId: pollId ?? this.pollId,
      replyCount: replyCount ?? this.replyCount,
      showInChannel: showInChannel ?? this.showInChannel,
      shadowed: shadowed ?? this.shadowed,
      silent: silent ?? this.silent,
      command: command ?? this.command,
      localCreatedAt: localCreatedAt ?? this.localCreatedAt,
      remoteCreatedAt: remoteCreatedAt ?? this.remoteCreatedAt,
      localUpdatedAt: localUpdatedAt ?? this.localUpdatedAt,
      remoteUpdatedAt: remoteUpdatedAt ?? this.remoteUpdatedAt,
      localDeletedAt: localDeletedAt ?? this.localDeletedAt,
      remoteDeletedAt: remoteDeletedAt ?? this.remoteDeletedAt,
      deletedForMe: deletedForMe ?? this.deletedForMe,
      messageTextUpdatedAt: messageTextUpdatedAt ?? this.messageTextUpdatedAt,
      userId: userId ?? this.userId,
      channelRole: channelRole ?? this.channelRole,
      pinned: pinned ?? this.pinned,
      pinnedAt: pinnedAt ?? this.pinnedAt,
      pinExpires: pinExpires ?? this.pinExpires,
      pinnedByUserId: pinnedByUserId ?? this.pinnedByUserId,
      channelCid: channelCid ?? this.channelCid,
      i18n: i18n ?? this.i18n,
      restrictedVisibility: restrictedVisibility ?? this.restrictedVisibility,
      html: html ?? this.html,
      mml: mml ?? this.mml,
      deletedReplyCount: deletedReplyCount ?? this.deletedReplyCount,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (messageText.present) {
      map['message_text'] = Variable<String>(messageText.value);
    }
    if (attachments.present) {
      map['attachments'] = Variable<String>(
        $PinnedMessagesTable.$converterattachments.toSql(attachments.value),
      );
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (mentionedChannel.present) {
      map['mentioned_channel'] = Variable<bool>(mentionedChannel.value);
    }
    if (mentionedGroupIds.present) {
      map['mentioned_group_ids'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedGroupIdsn.toSql(
          mentionedGroupIds.value,
        ),
      );
    }
    if (mentionedGroups.present) {
      map['mentioned_groups'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedGroupsn.toSql(
          mentionedGroups.value,
        ),
      );
    }
    if (mentionedHere.present) {
      map['mentioned_here'] = Variable<bool>(mentionedHere.value);
    }
    if (mentionedRoles.present) {
      map['mentioned_roles'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedRolesn.toSql(
          mentionedRoles.value,
        ),
      );
    }
    if (mentionedUsers.present) {
      map['mentioned_users'] = Variable<String>(
        $PinnedMessagesTable.$convertermentionedUsers.toSql(
          mentionedUsers.value,
        ),
      );
    }
    if (reactionGroups.present) {
      map['reaction_groups'] = Variable<String>(
        $PinnedMessagesTable.$converterreactionGroupsn.toSql(
          reactionGroups.value,
        ),
      );
    }
    if (markGroups.present) {
      map['mark_groups'] = Variable<String>(
        $PinnedMessagesTable.$convertermarkGroupsn.toSql(markGroups.value),
      );
    }
    if (ownMarks.present) {
      map['own_marks'] = Variable<String>(
        $PinnedMessagesTable.$converterownMarksn.toSql(ownMarks.value),
      );
    }
    if (parentId.present) {
      map['parent_id'] = Variable<String>(parentId.value);
    }
    if (quotedMessageId.present) {
      map['quoted_message_id'] = Variable<String>(quotedMessageId.value);
    }
    if (pollId.present) {
      map['poll_id'] = Variable<String>(pollId.value);
    }
    if (replyCount.present) {
      map['reply_count'] = Variable<int>(replyCount.value);
    }
    if (showInChannel.present) {
      map['show_in_channel'] = Variable<bool>(showInChannel.value);
    }
    if (shadowed.present) {
      map['shadowed'] = Variable<bool>(shadowed.value);
    }
    if (silent.present) {
      map['silent'] = Variable<bool>(silent.value);
    }
    if (command.present) {
      map['command'] = Variable<String>(command.value);
    }
    if (localCreatedAt.present) {
      map['local_created_at'] = Variable<DateTime>(localCreatedAt.value);
    }
    if (remoteCreatedAt.present) {
      map['remote_created_at'] = Variable<DateTime>(remoteCreatedAt.value);
    }
    if (localUpdatedAt.present) {
      map['local_updated_at'] = Variable<DateTime>(localUpdatedAt.value);
    }
    if (remoteUpdatedAt.present) {
      map['remote_updated_at'] = Variable<DateTime>(remoteUpdatedAt.value);
    }
    if (localDeletedAt.present) {
      map['local_deleted_at'] = Variable<DateTime>(localDeletedAt.value);
    }
    if (remoteDeletedAt.present) {
      map['remote_deleted_at'] = Variable<DateTime>(remoteDeletedAt.value);
    }
    if (deletedForMe.present) {
      map['deleted_for_me'] = Variable<bool>(deletedForMe.value);
    }
    if (messageTextUpdatedAt.present) {
      map['message_text_updated_at'] = Variable<DateTime>(
        messageTextUpdatedAt.value,
      );
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (channelRole.present) {
      map['channel_role'] = Variable<String>(channelRole.value);
    }
    if (pinned.present) {
      map['pinned'] = Variable<bool>(pinned.value);
    }
    if (pinnedAt.present) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt.value);
    }
    if (pinExpires.present) {
      map['pin_expires'] = Variable<DateTime>(pinExpires.value);
    }
    if (pinnedByUserId.present) {
      map['pinned_by_user_id'] = Variable<String>(pinnedByUserId.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (i18n.present) {
      map['i18n'] = Variable<String>(
        $PinnedMessagesTable.$converteri18n.toSql(i18n.value),
      );
    }
    if (restrictedVisibility.present) {
      map['restricted_visibility'] = Variable<String>(
        $PinnedMessagesTable.$converterrestrictedVisibilityn.toSql(
          restrictedVisibility.value,
        ),
      );
    }
    if (html.present) {
      map['html'] = Variable<String>(html.value);
    }
    if (mml.present) {
      map['mml'] = Variable<String>(mml.value);
    }
    if (deletedReplyCount.present) {
      map['deleted_reply_count'] = Variable<int>(deletedReplyCount.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $PinnedMessagesTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PinnedMessagesCompanion(')
          ..write('id: $id, ')
          ..write('messageText: $messageText, ')
          ..write('attachments: $attachments, ')
          ..write('state: $state, ')
          ..write('type: $type, ')
          ..write('mentionedChannel: $mentionedChannel, ')
          ..write('mentionedGroupIds: $mentionedGroupIds, ')
          ..write('mentionedGroups: $mentionedGroups, ')
          ..write('mentionedHere: $mentionedHere, ')
          ..write('mentionedRoles: $mentionedRoles, ')
          ..write('mentionedUsers: $mentionedUsers, ')
          ..write('reactionGroups: $reactionGroups, ')
          ..write('markGroups: $markGroups, ')
          ..write('ownMarks: $ownMarks, ')
          ..write('parentId: $parentId, ')
          ..write('quotedMessageId: $quotedMessageId, ')
          ..write('pollId: $pollId, ')
          ..write('replyCount: $replyCount, ')
          ..write('showInChannel: $showInChannel, ')
          ..write('shadowed: $shadowed, ')
          ..write('silent: $silent, ')
          ..write('command: $command, ')
          ..write('localCreatedAt: $localCreatedAt, ')
          ..write('remoteCreatedAt: $remoteCreatedAt, ')
          ..write('localUpdatedAt: $localUpdatedAt, ')
          ..write('remoteUpdatedAt: $remoteUpdatedAt, ')
          ..write('localDeletedAt: $localDeletedAt, ')
          ..write('remoteDeletedAt: $remoteDeletedAt, ')
          ..write('deletedForMe: $deletedForMe, ')
          ..write('messageTextUpdatedAt: $messageTextUpdatedAt, ')
          ..write('userId: $userId, ')
          ..write('channelRole: $channelRole, ')
          ..write('pinned: $pinned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('pinExpires: $pinExpires, ')
          ..write('pinnedByUserId: $pinnedByUserId, ')
          ..write('channelCid: $channelCid, ')
          ..write('i18n: $i18n, ')
          ..write('restrictedVisibility: $restrictedVisibility, ')
          ..write('html: $html, ')
          ..write('mml: $mml, ')
          ..write('deletedReplyCount: $deletedReplyCount, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PollsTable extends Polls with TableInfo<$PollsTable, PollEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PollsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> nameI18n = GeneratedColumn<String>(
    'name_i18n',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, String>?>($PollsTable.$converternameI18n);
  static const VerificationMeta _descriptionMeta = const VerificationMeta(
    'description',
  );
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
    'description',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> descriptionI18n = GeneratedColumn<String>(
    'description_i18n',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, String>?>($PollsTable.$converterdescriptionI18n);
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> options = GeneratedColumn<String>(
    'options',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($PollsTable.$converteroptions);
  @override
  late final GeneratedColumnWithTypeConverter<VotingVisibility, String> votingVisibility = GeneratedColumn<String>(
    'voting_visibility',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('public'),
  ).withConverter<VotingVisibility>($PollsTable.$convertervotingVisibility);
  static const VerificationMeta _enforceUniqueVoteMeta = const VerificationMeta(
    'enforceUniqueVote',
  );
  @override
  late final GeneratedColumn<bool> enforceUniqueVote = GeneratedColumn<bool>(
    'enforce_unique_vote',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("enforce_unique_vote" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _maxVotesAllowedMeta = const VerificationMeta(
    'maxVotesAllowed',
  );
  @override
  late final GeneratedColumn<int> maxVotesAllowed = GeneratedColumn<int>(
    'max_votes_allowed',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _allowUserSuggestedOptionsMeta = const VerificationMeta('allowUserSuggestedOptions');
  @override
  late final GeneratedColumn<bool> allowUserSuggestedOptions = GeneratedColumn<bool>(
    'allow_user_suggested_options',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_user_suggested_options" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _allowAnswersMeta = const VerificationMeta(
    'allowAnswers',
  );
  @override
  late final GeneratedColumn<bool> allowAnswers = GeneratedColumn<bool>(
    'allow_answers',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("allow_answers" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _isClosedMeta = const VerificationMeta(
    'isClosed',
  );
  @override
  late final GeneratedColumn<bool> isClosed = GeneratedColumn<bool>(
    'is_closed',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_closed" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _answersCountMeta = const VerificationMeta(
    'answersCount',
  );
  @override
  late final GeneratedColumn<int> answersCount = GeneratedColumn<int>(
    'answers_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, int>, String> voteCountsByOption = GeneratedColumn<String>(
    'vote_counts_by_option',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, int>>($PollsTable.$convertervoteCountsByOption);
  static const VerificationMeta _voteCountMeta = const VerificationMeta(
    'voteCount',
  );
  @override
  late final GeneratedColumn<int> voteCount = GeneratedColumn<int>(
    'vote_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _createdByIdMeta = const VerificationMeta(
    'createdById',
  );
  @override
  late final GeneratedColumn<String> createdById = GeneratedColumn<String>(
    'created_by_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($PollsTable.$convertercustomn);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    name,
    nameI18n,
    description,
    descriptionI18n,
    options,
    votingVisibility,
    enforceUniqueVote,
    maxVotesAllowed,
    allowUserSuggestedOptions,
    allowAnswers,
    isClosed,
    answersCount,
    voteCountsByOption,
    voteCount,
    createdById,
    createdAt,
    updatedAt,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'polls';
  @override
  VerificationContext validateIntegrity(
    Insertable<PollEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
        _descriptionMeta,
        description.isAcceptableOrUnknown(
          data['description']!,
          _descriptionMeta,
        ),
      );
    }
    if (data.containsKey('enforce_unique_vote')) {
      context.handle(
        _enforceUniqueVoteMeta,
        enforceUniqueVote.isAcceptableOrUnknown(
          data['enforce_unique_vote']!,
          _enforceUniqueVoteMeta,
        ),
      );
    }
    if (data.containsKey('max_votes_allowed')) {
      context.handle(
        _maxVotesAllowedMeta,
        maxVotesAllowed.isAcceptableOrUnknown(
          data['max_votes_allowed']!,
          _maxVotesAllowedMeta,
        ),
      );
    }
    if (data.containsKey('allow_user_suggested_options')) {
      context.handle(
        _allowUserSuggestedOptionsMeta,
        allowUserSuggestedOptions.isAcceptableOrUnknown(
          data['allow_user_suggested_options']!,
          _allowUserSuggestedOptionsMeta,
        ),
      );
    }
    if (data.containsKey('allow_answers')) {
      context.handle(
        _allowAnswersMeta,
        allowAnswers.isAcceptableOrUnknown(
          data['allow_answers']!,
          _allowAnswersMeta,
        ),
      );
    }
    if (data.containsKey('is_closed')) {
      context.handle(
        _isClosedMeta,
        isClosed.isAcceptableOrUnknown(data['is_closed']!, _isClosedMeta),
      );
    }
    if (data.containsKey('answers_count')) {
      context.handle(
        _answersCountMeta,
        answersCount.isAcceptableOrUnknown(
          data['answers_count']!,
          _answersCountMeta,
        ),
      );
    }
    if (data.containsKey('vote_count')) {
      context.handle(
        _voteCountMeta,
        voteCount.isAcceptableOrUnknown(data['vote_count']!, _voteCountMeta),
      );
    }
    if (data.containsKey('created_by_id')) {
      context.handle(
        _createdByIdMeta,
        createdById.isAcceptableOrUnknown(
          data['created_by_id']!,
          _createdByIdMeta,
        ),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  PollEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PollEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      nameI18n: $PollsTable.$converternameI18n.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}name_i18n'],
        ),
      ),
      description: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}description'],
      ),
      descriptionI18n: $PollsTable.$converterdescriptionI18n.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}description_i18n'],
        ),
      ),
      options: $PollsTable.$converteroptions.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}options'],
        )!,
      ),
      votingVisibility: $PollsTable.$convertervotingVisibility.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}voting_visibility'],
        )!,
      ),
      enforceUniqueVote: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}enforce_unique_vote'],
      )!,
      maxVotesAllowed: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}max_votes_allowed'],
      ),
      allowUserSuggestedOptions: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_user_suggested_options'],
      )!,
      allowAnswers: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}allow_answers'],
      )!,
      isClosed: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_closed'],
      )!,
      answersCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}answers_count'],
      )!,
      voteCountsByOption: $PollsTable.$convertervoteCountsByOption.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}vote_counts_by_option'],
        )!,
      ),
      voteCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}vote_count'],
      )!,
      createdById: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}created_by_id'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      custom: $PollsTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $PollsTable createAlias(String alias) {
    return $PollsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, String>?, String?> $converternameI18n = NullableMapConverter<String>();
  static TypeConverter<Map<String, String>?, String?> $converterdescriptionI18n = NullableMapConverter<String>();
  static TypeConverter<List<String>, String> $converteroptions = ListConverter<String>();
  static TypeConverter<VotingVisibility, String> $convertervotingVisibility = const VotingVisibilityConverter();
  static TypeConverter<Map<String, int>, String> $convertervoteCountsByOption = MapConverter<int>();
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class PollEntity extends DataClass implements Insertable<PollEntity> {
  /// The unique identifier of the poll.
  final String id;

  /// The name of the poll.
  final String name;

  /// The translations of [name], keyed as `<language>_text`, plus the
  /// `language` it was written in.
  final Map<String, String>? nameI18n;

  /// The description of the poll.
  final String? description;

  /// The translations of [description], in the same shape as [nameI18n].
  final Map<String, String>? descriptionI18n;

  /// The list of options available for the poll.
  final List<String> options;

  /// Represents the visibility of the voting process.
  ///
  /// Defaults to 'public'.
  final VotingVisibility votingVisibility;

  /// If true, only unique votes are allowed.
  ///
  /// Defaults to false.
  final bool enforceUniqueVote;

  /// The maximum number of votes allowed per user.
  final int? maxVotesAllowed;

  /// If true, users can suggest their own options.
  ///
  /// Defaults to false.
  final bool allowUserSuggestedOptions;

  /// If true, users can provide their own answers/comments.
  ///
  /// Defaults to false.
  final bool allowAnswers;

  /// Indicates if the poll is closed.
  final bool isClosed;

  /// The total number of answers received by the poll.
  final int answersCount;

  /// Map of vote counts by option.
  final Map<String, int> voteCountsByOption;

  /// The total number of votes received by the poll.
  final int voteCount;

  /// The id of the user who created the poll.
  final String? createdById;

  /// The date when the poll was created.
  final DateTime createdAt;

  /// The date when the poll was last updated.
  final DateTime updatedAt;

  /// Custom data attached to the poll.
  final Map<String, dynamic>? custom;
  const PollEntity({
    required this.id,
    required this.name,
    this.nameI18n,
    this.description,
    this.descriptionI18n,
    required this.options,
    required this.votingVisibility,
    required this.enforceUniqueVote,
    this.maxVotesAllowed,
    required this.allowUserSuggestedOptions,
    required this.allowAnswers,
    required this.isClosed,
    required this.answersCount,
    required this.voteCountsByOption,
    required this.voteCount,
    this.createdById,
    required this.createdAt,
    required this.updatedAt,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    if (!nullToAbsent || nameI18n != null) {
      map['name_i18n'] = Variable<String>(
        $PollsTable.$converternameI18n.toSql(nameI18n),
      );
    }
    if (!nullToAbsent || description != null) {
      map['description'] = Variable<String>(description);
    }
    if (!nullToAbsent || descriptionI18n != null) {
      map['description_i18n'] = Variable<String>(
        $PollsTable.$converterdescriptionI18n.toSql(descriptionI18n),
      );
    }
    {
      map['options'] = Variable<String>(
        $PollsTable.$converteroptions.toSql(options),
      );
    }
    {
      map['voting_visibility'] = Variable<String>(
        $PollsTable.$convertervotingVisibility.toSql(votingVisibility),
      );
    }
    map['enforce_unique_vote'] = Variable<bool>(enforceUniqueVote);
    if (!nullToAbsent || maxVotesAllowed != null) {
      map['max_votes_allowed'] = Variable<int>(maxVotesAllowed);
    }
    map['allow_user_suggested_options'] = Variable<bool>(
      allowUserSuggestedOptions,
    );
    map['allow_answers'] = Variable<bool>(allowAnswers);
    map['is_closed'] = Variable<bool>(isClosed);
    map['answers_count'] = Variable<int>(answersCount);
    {
      map['vote_counts_by_option'] = Variable<String>(
        $PollsTable.$convertervoteCountsByOption.toSql(voteCountsByOption),
      );
    }
    map['vote_count'] = Variable<int>(voteCount);
    if (!nullToAbsent || createdById != null) {
      map['created_by_id'] = Variable<String>(createdById);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $PollsTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory PollEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PollEntity(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      nameI18n: serializer.fromJson<Map<String, String>?>(json['nameI18n']),
      description: serializer.fromJson<String?>(json['description']),
      descriptionI18n: serializer.fromJson<Map<String, String>?>(
        json['descriptionI18n'],
      ),
      options: serializer.fromJson<List<String>>(json['options']),
      votingVisibility: serializer.fromJson<VotingVisibility>(
        json['votingVisibility'],
      ),
      enforceUniqueVote: serializer.fromJson<bool>(json['enforceUniqueVote']),
      maxVotesAllowed: serializer.fromJson<int?>(json['maxVotesAllowed']),
      allowUserSuggestedOptions: serializer.fromJson<bool>(
        json['allowUserSuggestedOptions'],
      ),
      allowAnswers: serializer.fromJson<bool>(json['allowAnswers']),
      isClosed: serializer.fromJson<bool>(json['isClosed']),
      answersCount: serializer.fromJson<int>(json['answersCount']),
      voteCountsByOption: serializer.fromJson<Map<String, int>>(
        json['voteCountsByOption'],
      ),
      voteCount: serializer.fromJson<int>(json['voteCount']),
      createdById: serializer.fromJson<String?>(json['createdById']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'nameI18n': serializer.toJson<Map<String, String>?>(nameI18n),
      'description': serializer.toJson<String?>(description),
      'descriptionI18n': serializer.toJson<Map<String, String>?>(
        descriptionI18n,
      ),
      'options': serializer.toJson<List<String>>(options),
      'votingVisibility': serializer.toJson<VotingVisibility>(votingVisibility),
      'enforceUniqueVote': serializer.toJson<bool>(enforceUniqueVote),
      'maxVotesAllowed': serializer.toJson<int?>(maxVotesAllowed),
      'allowUserSuggestedOptions': serializer.toJson<bool>(
        allowUserSuggestedOptions,
      ),
      'allowAnswers': serializer.toJson<bool>(allowAnswers),
      'isClosed': serializer.toJson<bool>(isClosed),
      'answersCount': serializer.toJson<int>(answersCount),
      'voteCountsByOption': serializer.toJson<Map<String, int>>(
        voteCountsByOption,
      ),
      'voteCount': serializer.toJson<int>(voteCount),
      'createdById': serializer.toJson<String?>(createdById),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  PollEntity copyWith({
    String? id,
    String? name,
    Value<Map<String, String>?> nameI18n = const Value.absent(),
    Value<String?> description = const Value.absent(),
    Value<Map<String, String>?> descriptionI18n = const Value.absent(),
    List<String>? options,
    VotingVisibility? votingVisibility,
    bool? enforceUniqueVote,
    Value<int?> maxVotesAllowed = const Value.absent(),
    bool? allowUserSuggestedOptions,
    bool? allowAnswers,
    bool? isClosed,
    int? answersCount,
    Map<String, int>? voteCountsByOption,
    int? voteCount,
    Value<String?> createdById = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => PollEntity(
    id: id ?? this.id,
    name: name ?? this.name,
    nameI18n: nameI18n.present ? nameI18n.value : this.nameI18n,
    description: description.present ? description.value : this.description,
    descriptionI18n: descriptionI18n.present ? descriptionI18n.value : this.descriptionI18n,
    options: options ?? this.options,
    votingVisibility: votingVisibility ?? this.votingVisibility,
    enforceUniqueVote: enforceUniqueVote ?? this.enforceUniqueVote,
    maxVotesAllowed: maxVotesAllowed.present ? maxVotesAllowed.value : this.maxVotesAllowed,
    allowUserSuggestedOptions: allowUserSuggestedOptions ?? this.allowUserSuggestedOptions,
    allowAnswers: allowAnswers ?? this.allowAnswers,
    isClosed: isClosed ?? this.isClosed,
    answersCount: answersCount ?? this.answersCount,
    voteCountsByOption: voteCountsByOption ?? this.voteCountsByOption,
    voteCount: voteCount ?? this.voteCount,
    createdById: createdById.present ? createdById.value : this.createdById,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    custom: custom.present ? custom.value : this.custom,
  );
  PollEntity copyWithCompanion(PollsCompanion data) {
    return PollEntity(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      nameI18n: data.nameI18n.present ? data.nameI18n.value : this.nameI18n,
      description: data.description.present ? data.description.value : this.description,
      descriptionI18n: data.descriptionI18n.present ? data.descriptionI18n.value : this.descriptionI18n,
      options: data.options.present ? data.options.value : this.options,
      votingVisibility: data.votingVisibility.present ? data.votingVisibility.value : this.votingVisibility,
      enforceUniqueVote: data.enforceUniqueVote.present ? data.enforceUniqueVote.value : this.enforceUniqueVote,
      maxVotesAllowed: data.maxVotesAllowed.present ? data.maxVotesAllowed.value : this.maxVotesAllowed,
      allowUserSuggestedOptions: data.allowUserSuggestedOptions.present
          ? data.allowUserSuggestedOptions.value
          : this.allowUserSuggestedOptions,
      allowAnswers: data.allowAnswers.present ? data.allowAnswers.value : this.allowAnswers,
      isClosed: data.isClosed.present ? data.isClosed.value : this.isClosed,
      answersCount: data.answersCount.present ? data.answersCount.value : this.answersCount,
      voteCountsByOption: data.voteCountsByOption.present ? data.voteCountsByOption.value : this.voteCountsByOption,
      voteCount: data.voteCount.present ? data.voteCount.value : this.voteCount,
      createdById: data.createdById.present ? data.createdById.value : this.createdById,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PollEntity(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nameI18n: $nameI18n, ')
          ..write('description: $description, ')
          ..write('descriptionI18n: $descriptionI18n, ')
          ..write('options: $options, ')
          ..write('votingVisibility: $votingVisibility, ')
          ..write('enforceUniqueVote: $enforceUniqueVote, ')
          ..write('maxVotesAllowed: $maxVotesAllowed, ')
          ..write('allowUserSuggestedOptions: $allowUserSuggestedOptions, ')
          ..write('allowAnswers: $allowAnswers, ')
          ..write('isClosed: $isClosed, ')
          ..write('answersCount: $answersCount, ')
          ..write('voteCountsByOption: $voteCountsByOption, ')
          ..write('voteCount: $voteCount, ')
          ..write('createdById: $createdById, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    nameI18n,
    description,
    descriptionI18n,
    options,
    votingVisibility,
    enforceUniqueVote,
    maxVotesAllowed,
    allowUserSuggestedOptions,
    allowAnswers,
    isClosed,
    answersCount,
    voteCountsByOption,
    voteCount,
    createdById,
    createdAt,
    updatedAt,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PollEntity &&
          other.id == this.id &&
          other.name == this.name &&
          other.nameI18n == this.nameI18n &&
          other.description == this.description &&
          other.descriptionI18n == this.descriptionI18n &&
          other.options == this.options &&
          other.votingVisibility == this.votingVisibility &&
          other.enforceUniqueVote == this.enforceUniqueVote &&
          other.maxVotesAllowed == this.maxVotesAllowed &&
          other.allowUserSuggestedOptions == this.allowUserSuggestedOptions &&
          other.allowAnswers == this.allowAnswers &&
          other.isClosed == this.isClosed &&
          other.answersCount == this.answersCount &&
          other.voteCountsByOption == this.voteCountsByOption &&
          other.voteCount == this.voteCount &&
          other.createdById == this.createdById &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.custom == this.custom);
}

class PollsCompanion extends UpdateCompanion<PollEntity> {
  final Value<String> id;
  final Value<String> name;
  final Value<Map<String, String>?> nameI18n;
  final Value<String?> description;
  final Value<Map<String, String>?> descriptionI18n;
  final Value<List<String>> options;
  final Value<VotingVisibility> votingVisibility;
  final Value<bool> enforceUniqueVote;
  final Value<int?> maxVotesAllowed;
  final Value<bool> allowUserSuggestedOptions;
  final Value<bool> allowAnswers;
  final Value<bool> isClosed;
  final Value<int> answersCount;
  final Value<Map<String, int>> voteCountsByOption;
  final Value<int> voteCount;
  final Value<String?> createdById;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const PollsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.nameI18n = const Value.absent(),
    this.description = const Value.absent(),
    this.descriptionI18n = const Value.absent(),
    this.options = const Value.absent(),
    this.votingVisibility = const Value.absent(),
    this.enforceUniqueVote = const Value.absent(),
    this.maxVotesAllowed = const Value.absent(),
    this.allowUserSuggestedOptions = const Value.absent(),
    this.allowAnswers = const Value.absent(),
    this.isClosed = const Value.absent(),
    this.answersCount = const Value.absent(),
    this.voteCountsByOption = const Value.absent(),
    this.voteCount = const Value.absent(),
    this.createdById = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PollsCompanion.insert({
    required String id,
    required String name,
    this.nameI18n = const Value.absent(),
    this.description = const Value.absent(),
    this.descriptionI18n = const Value.absent(),
    required List<String> options,
    this.votingVisibility = const Value.absent(),
    this.enforceUniqueVote = const Value.absent(),
    this.maxVotesAllowed = const Value.absent(),
    this.allowUserSuggestedOptions = const Value.absent(),
    this.allowAnswers = const Value.absent(),
    this.isClosed = const Value.absent(),
    this.answersCount = const Value.absent(),
    required Map<String, int> voteCountsByOption,
    this.voteCount = const Value.absent(),
    this.createdById = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       options = Value(options),
       voteCountsByOption = Value(voteCountsByOption);
  static Insertable<PollEntity> createCustom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? nameI18n,
    Expression<String>? description,
    Expression<String>? descriptionI18n,
    Expression<String>? options,
    Expression<String>? votingVisibility,
    Expression<bool>? enforceUniqueVote,
    Expression<int>? maxVotesAllowed,
    Expression<bool>? allowUserSuggestedOptions,
    Expression<bool>? allowAnswers,
    Expression<bool>? isClosed,
    Expression<int>? answersCount,
    Expression<String>? voteCountsByOption,
    Expression<int>? voteCount,
    Expression<String>? createdById,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (nameI18n != null) 'name_i18n': nameI18n,
      if (description != null) 'description': description,
      if (descriptionI18n != null) 'description_i18n': descriptionI18n,
      if (options != null) 'options': options,
      if (votingVisibility != null) 'voting_visibility': votingVisibility,
      if (enforceUniqueVote != null) 'enforce_unique_vote': enforceUniqueVote,
      if (maxVotesAllowed != null) 'max_votes_allowed': maxVotesAllowed,
      if (allowUserSuggestedOptions != null) 'allow_user_suggested_options': allowUserSuggestedOptions,
      if (allowAnswers != null) 'allow_answers': allowAnswers,
      if (isClosed != null) 'is_closed': isClosed,
      if (answersCount != null) 'answers_count': answersCount,
      if (voteCountsByOption != null) 'vote_counts_by_option': voteCountsByOption,
      if (voteCount != null) 'vote_count': voteCount,
      if (createdById != null) 'created_by_id': createdById,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PollsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<Map<String, String>?>? nameI18n,
    Value<String?>? description,
    Value<Map<String, String>?>? descriptionI18n,
    Value<List<String>>? options,
    Value<VotingVisibility>? votingVisibility,
    Value<bool>? enforceUniqueVote,
    Value<int?>? maxVotesAllowed,
    Value<bool>? allowUserSuggestedOptions,
    Value<bool>? allowAnswers,
    Value<bool>? isClosed,
    Value<int>? answersCount,
    Value<Map<String, int>>? voteCountsByOption,
    Value<int>? voteCount,
    Value<String?>? createdById,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return PollsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      nameI18n: nameI18n ?? this.nameI18n,
      description: description ?? this.description,
      descriptionI18n: descriptionI18n ?? this.descriptionI18n,
      options: options ?? this.options,
      votingVisibility: votingVisibility ?? this.votingVisibility,
      enforceUniqueVote: enforceUniqueVote ?? this.enforceUniqueVote,
      maxVotesAllowed: maxVotesAllowed ?? this.maxVotesAllowed,
      allowUserSuggestedOptions: allowUserSuggestedOptions ?? this.allowUserSuggestedOptions,
      allowAnswers: allowAnswers ?? this.allowAnswers,
      isClosed: isClosed ?? this.isClosed,
      answersCount: answersCount ?? this.answersCount,
      voteCountsByOption: voteCountsByOption ?? this.voteCountsByOption,
      voteCount: voteCount ?? this.voteCount,
      createdById: createdById ?? this.createdById,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (nameI18n.present) {
      map['name_i18n'] = Variable<String>(
        $PollsTable.$converternameI18n.toSql(nameI18n.value),
      );
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (descriptionI18n.present) {
      map['description_i18n'] = Variable<String>(
        $PollsTable.$converterdescriptionI18n.toSql(descriptionI18n.value),
      );
    }
    if (options.present) {
      map['options'] = Variable<String>(
        $PollsTable.$converteroptions.toSql(options.value),
      );
    }
    if (votingVisibility.present) {
      map['voting_visibility'] = Variable<String>(
        $PollsTable.$convertervotingVisibility.toSql(votingVisibility.value),
      );
    }
    if (enforceUniqueVote.present) {
      map['enforce_unique_vote'] = Variable<bool>(enforceUniqueVote.value);
    }
    if (maxVotesAllowed.present) {
      map['max_votes_allowed'] = Variable<int>(maxVotesAllowed.value);
    }
    if (allowUserSuggestedOptions.present) {
      map['allow_user_suggested_options'] = Variable<bool>(
        allowUserSuggestedOptions.value,
      );
    }
    if (allowAnswers.present) {
      map['allow_answers'] = Variable<bool>(allowAnswers.value);
    }
    if (isClosed.present) {
      map['is_closed'] = Variable<bool>(isClosed.value);
    }
    if (answersCount.present) {
      map['answers_count'] = Variable<int>(answersCount.value);
    }
    if (voteCountsByOption.present) {
      map['vote_counts_by_option'] = Variable<String>(
        $PollsTable.$convertervoteCountsByOption.toSql(
          voteCountsByOption.value,
        ),
      );
    }
    if (voteCount.present) {
      map['vote_count'] = Variable<int>(voteCount.value);
    }
    if (createdById.present) {
      map['created_by_id'] = Variable<String>(createdById.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $PollsTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PollsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('nameI18n: $nameI18n, ')
          ..write('description: $description, ')
          ..write('descriptionI18n: $descriptionI18n, ')
          ..write('options: $options, ')
          ..write('votingVisibility: $votingVisibility, ')
          ..write('enforceUniqueVote: $enforceUniqueVote, ')
          ..write('maxVotesAllowed: $maxVotesAllowed, ')
          ..write('allowUserSuggestedOptions: $allowUserSuggestedOptions, ')
          ..write('allowAnswers: $allowAnswers, ')
          ..write('isClosed: $isClosed, ')
          ..write('answersCount: $answersCount, ')
          ..write('voteCountsByOption: $voteCountsByOption, ')
          ..write('voteCount: $voteCount, ')
          ..write('createdById: $createdById, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PollVotesTable extends PollVotes with TableInfo<$PollVotesTable, PollVoteEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PollVotesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _pollIdMeta = const VerificationMeta('pollId');
  @override
  late final GeneratedColumn<String> pollId = GeneratedColumn<String>(
    'poll_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES polls (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _optionIdMeta = const VerificationMeta(
    'optionId',
  );
  @override
  late final GeneratedColumn<String> optionId = GeneratedColumn<String>(
    'option_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _answerTextMeta = const VerificationMeta(
    'answerText',
  );
  @override
  late final GeneratedColumn<String> answerText = GeneratedColumn<String>(
    'answer_text',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> answerTextI18n =
      GeneratedColumn<String>(
        'answer_text_i18n',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, String>?>(
        $PollVotesTable.$converteranswerTextI18n,
      );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    pollId,
    optionId,
    answerText,
    answerTextI18n,
    createdAt,
    updatedAt,
    userId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'poll_votes';
  @override
  VerificationContext validateIntegrity(
    Insertable<PollVoteEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('poll_id')) {
      context.handle(
        _pollIdMeta,
        pollId.isAcceptableOrUnknown(data['poll_id']!, _pollIdMeta),
      );
    }
    if (data.containsKey('option_id')) {
      context.handle(
        _optionIdMeta,
        optionId.isAcceptableOrUnknown(data['option_id']!, _optionIdMeta),
      );
    }
    if (data.containsKey('answer_text')) {
      context.handle(
        _answerTextMeta,
        answerText.isAcceptableOrUnknown(data['answer_text']!, _answerTextMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id, pollId};
  @override
  PollVoteEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PollVoteEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      ),
      pollId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}poll_id'],
      ),
      optionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}option_id'],
      ),
      answerText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}answer_text'],
      ),
      answerTextI18n: $PollVotesTable.$converteranswerTextI18n.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}answer_text_i18n'],
        ),
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
    );
  }

  @override
  $PollVotesTable createAlias(String alias) {
    return $PollVotesTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, String>?, String?> $converteranswerTextI18n = NullableMapConverter<String>();
}

class PollVoteEntity extends DataClass implements Insertable<PollVoteEntity> {
  /// The unique identifier of the poll vote.
  final String? id;

  /// The unique identifier of the poll the vote belongs to.
  final String? pollId;

  /// The unique identifier of the option selected in the poll.
  ///
  /// Nullable if the user provided an answer.
  final String? optionId;

  /// The text of the answer provided in the poll.
  ///
  /// Nullable if the user selected an option.
  final String? answerText;

  /// The translations of [answerText], keyed as `<language>_text`, plus the
  /// `language` it was written in.
  final Map<String, String>? answerTextI18n;

  /// The date when the poll vote was created.
  final DateTime createdAt;

  /// The date when the poll vote was last updated.
  final DateTime updatedAt;

  /// The unique identifier of the user who voted.
  ///
  /// Nullable if the poll is anonymous.
  final String? userId;
  const PollVoteEntity({
    this.id,
    this.pollId,
    this.optionId,
    this.answerText,
    this.answerTextI18n,
    required this.createdAt,
    required this.updatedAt,
    this.userId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || id != null) {
      map['id'] = Variable<String>(id);
    }
    if (!nullToAbsent || pollId != null) {
      map['poll_id'] = Variable<String>(pollId);
    }
    if (!nullToAbsent || optionId != null) {
      map['option_id'] = Variable<String>(optionId);
    }
    if (!nullToAbsent || answerText != null) {
      map['answer_text'] = Variable<String>(answerText);
    }
    if (!nullToAbsent || answerTextI18n != null) {
      map['answer_text_i18n'] = Variable<String>(
        $PollVotesTable.$converteranswerTextI18n.toSql(answerTextI18n),
      );
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    return map;
  }

  factory PollVoteEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PollVoteEntity(
      id: serializer.fromJson<String?>(json['id']),
      pollId: serializer.fromJson<String?>(json['pollId']),
      optionId: serializer.fromJson<String?>(json['optionId']),
      answerText: serializer.fromJson<String?>(json['answerText']),
      answerTextI18n: serializer.fromJson<Map<String, String>?>(
        json['answerTextI18n'],
      ),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      userId: serializer.fromJson<String?>(json['userId']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String?>(id),
      'pollId': serializer.toJson<String?>(pollId),
      'optionId': serializer.toJson<String?>(optionId),
      'answerText': serializer.toJson<String?>(answerText),
      'answerTextI18n': serializer.toJson<Map<String, String>?>(answerTextI18n),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'userId': serializer.toJson<String?>(userId),
    };
  }

  PollVoteEntity copyWith({
    Value<String?> id = const Value.absent(),
    Value<String?> pollId = const Value.absent(),
    Value<String?> optionId = const Value.absent(),
    Value<String?> answerText = const Value.absent(),
    Value<Map<String, String>?> answerTextI18n = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    Value<String?> userId = const Value.absent(),
  }) => PollVoteEntity(
    id: id.present ? id.value : this.id,
    pollId: pollId.present ? pollId.value : this.pollId,
    optionId: optionId.present ? optionId.value : this.optionId,
    answerText: answerText.present ? answerText.value : this.answerText,
    answerTextI18n: answerTextI18n.present ? answerTextI18n.value : this.answerTextI18n,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    userId: userId.present ? userId.value : this.userId,
  );
  PollVoteEntity copyWithCompanion(PollVotesCompanion data) {
    return PollVoteEntity(
      id: data.id.present ? data.id.value : this.id,
      pollId: data.pollId.present ? data.pollId.value : this.pollId,
      optionId: data.optionId.present ? data.optionId.value : this.optionId,
      answerText: data.answerText.present ? data.answerText.value : this.answerText,
      answerTextI18n: data.answerTextI18n.present ? data.answerTextI18n.value : this.answerTextI18n,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      userId: data.userId.present ? data.userId.value : this.userId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PollVoteEntity(')
          ..write('id: $id, ')
          ..write('pollId: $pollId, ')
          ..write('optionId: $optionId, ')
          ..write('answerText: $answerText, ')
          ..write('answerTextI18n: $answerTextI18n, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('userId: $userId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    pollId,
    optionId,
    answerText,
    answerTextI18n,
    createdAt,
    updatedAt,
    userId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PollVoteEntity &&
          other.id == this.id &&
          other.pollId == this.pollId &&
          other.optionId == this.optionId &&
          other.answerText == this.answerText &&
          other.answerTextI18n == this.answerTextI18n &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.userId == this.userId);
}

class PollVotesCompanion extends UpdateCompanion<PollVoteEntity> {
  final Value<String?> id;
  final Value<String?> pollId;
  final Value<String?> optionId;
  final Value<String?> answerText;
  final Value<Map<String, String>?> answerTextI18n;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<String?> userId;
  final Value<int> rowid;
  const PollVotesCompanion({
    this.id = const Value.absent(),
    this.pollId = const Value.absent(),
    this.optionId = const Value.absent(),
    this.answerText = const Value.absent(),
    this.answerTextI18n = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PollVotesCompanion.insert({
    this.id = const Value.absent(),
    this.pollId = const Value.absent(),
    this.optionId = const Value.absent(),
    this.answerText = const Value.absent(),
    this.answerTextI18n = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.userId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  static Insertable<PollVoteEntity> custom({
    Expression<String>? id,
    Expression<String>? pollId,
    Expression<String>? optionId,
    Expression<String>? answerText,
    Expression<String>? answerTextI18n,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? userId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (pollId != null) 'poll_id': pollId,
      if (optionId != null) 'option_id': optionId,
      if (answerText != null) 'answer_text': answerText,
      if (answerTextI18n != null) 'answer_text_i18n': answerTextI18n,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (userId != null) 'user_id': userId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PollVotesCompanion copyWith({
    Value<String?>? id,
    Value<String?>? pollId,
    Value<String?>? optionId,
    Value<String?>? answerText,
    Value<Map<String, String>?>? answerTextI18n,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<String?>? userId,
    Value<int>? rowid,
  }) {
    return PollVotesCompanion(
      id: id ?? this.id,
      pollId: pollId ?? this.pollId,
      optionId: optionId ?? this.optionId,
      answerText: answerText ?? this.answerText,
      answerTextI18n: answerTextI18n ?? this.answerTextI18n,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      userId: userId ?? this.userId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (pollId.present) {
      map['poll_id'] = Variable<String>(pollId.value);
    }
    if (optionId.present) {
      map['option_id'] = Variable<String>(optionId.value);
    }
    if (answerText.present) {
      map['answer_text'] = Variable<String>(answerText.value);
    }
    if (answerTextI18n.present) {
      map['answer_text_i18n'] = Variable<String>(
        $PollVotesTable.$converteranswerTextI18n.toSql(answerTextI18n.value),
      );
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PollVotesCompanion(')
          ..write('id: $id, ')
          ..write('pollId: $pollId, ')
          ..write('optionId: $optionId, ')
          ..write('answerText: $answerText, ')
          ..write('answerTextI18n: $answerTextI18n, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('userId: $userId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PinnedMessageReactionsTable extends PinnedMessageReactions
    with TableInfo<$PinnedMessageReactionsTable, PinnedMessageReactionEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PinnedMessageReactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES pinned_messages (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiCodeMeta = const VerificationMeta(
    'emojiCode',
  );
  @override
  late final GeneratedColumn<String> emojiCode = GeneratedColumn<String>(
    'emoji_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom =
      GeneratedColumn<String>(
        'custom',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, dynamic>?>(
        $PinnedMessageReactionsTable.$convertercustomn,
      );
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    messageId,
    type,
    emojiCode,
    createdAt,
    updatedAt,
    score,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'pinned_message_reactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<PinnedMessageReactionEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('emoji_code')) {
      context.handle(
        _emojiCodeMeta,
        emojiCode.isAcceptableOrUnknown(data['emoji_code']!, _emojiCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId, type, userId};
  @override
  PinnedMessageReactionEntity map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PinnedMessageReactionEntity(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      emojiCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      custom: $PinnedMessageReactionsTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $PinnedMessageReactionsTable createAlias(String alias) {
    return $PinnedMessageReactionsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class PinnedMessageReactionEntity extends DataClass implements Insertable<PinnedMessageReactionEntity> {
  /// The id of the user that sent the reaction
  final String? userId;

  /// The messageId to which the reaction belongs
  final String? messageId;

  /// The type of the reaction
  final String type;

  /// The emoji code for the reaction
  final String? emojiCode;

  /// The DateTime on which the reaction is created
  final DateTime createdAt;

  /// The DateTime on which the reaction was last updated
  final DateTime updatedAt;

  /// The score of the reaction (ie. number of reactions sent)
  final int score;

  /// Custom data attached to the reaction.
  final Map<String, dynamic>? custom;
  const PinnedMessageReactionEntity({
    this.userId,
    this.messageId,
    required this.type,
    this.emojiCode,
    required this.createdAt,
    required this.updatedAt,
    required this.score,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || messageId != null) {
      map['message_id'] = Variable<String>(messageId);
    }
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || emojiCode != null) {
      map['emoji_code'] = Variable<String>(emojiCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['score'] = Variable<int>(score);
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $PinnedMessageReactionsTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory PinnedMessageReactionEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PinnedMessageReactionEntity(
      userId: serializer.fromJson<String?>(json['userId']),
      messageId: serializer.fromJson<String?>(json['messageId']),
      type: serializer.fromJson<String>(json['type']),
      emojiCode: serializer.fromJson<String?>(json['emojiCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      score: serializer.fromJson<int>(json['score']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String?>(userId),
      'messageId': serializer.toJson<String?>(messageId),
      'type': serializer.toJson<String>(type),
      'emojiCode': serializer.toJson<String?>(emojiCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'score': serializer.toJson<int>(score),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  PinnedMessageReactionEntity copyWith({
    Value<String?> userId = const Value.absent(),
    Value<String?> messageId = const Value.absent(),
    String? type,
    Value<String?> emojiCode = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    int? score,
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => PinnedMessageReactionEntity(
    userId: userId.present ? userId.value : this.userId,
    messageId: messageId.present ? messageId.value : this.messageId,
    type: type ?? this.type,
    emojiCode: emojiCode.present ? emojiCode.value : this.emojiCode,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    score: score ?? this.score,
    custom: custom.present ? custom.value : this.custom,
  );
  PinnedMessageReactionEntity copyWithCompanion(
    PinnedMessageReactionsCompanion data,
  ) {
    return PinnedMessageReactionEntity(
      userId: data.userId.present ? data.userId.value : this.userId,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      type: data.type.present ? data.type.value : this.type,
      emojiCode: data.emojiCode.present ? data.emojiCode.value : this.emojiCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      score: data.score.present ? data.score.value : this.score,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PinnedMessageReactionEntity(')
          ..write('userId: $userId, ')
          ..write('messageId: $messageId, ')
          ..write('type: $type, ')
          ..write('emojiCode: $emojiCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('score: $score, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    messageId,
    type,
    emojiCode,
    createdAt,
    updatedAt,
    score,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PinnedMessageReactionEntity &&
          other.userId == this.userId &&
          other.messageId == this.messageId &&
          other.type == this.type &&
          other.emojiCode == this.emojiCode &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.score == this.score &&
          other.custom == this.custom);
}

class PinnedMessageReactionsCompanion extends UpdateCompanion<PinnedMessageReactionEntity> {
  final Value<String?> userId;
  final Value<String?> messageId;
  final Value<String> type;
  final Value<String?> emojiCode;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> score;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const PinnedMessageReactionsCompanion({
    this.userId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.type = const Value.absent(),
    this.emojiCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.score = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PinnedMessageReactionsCompanion.insert({
    this.userId = const Value.absent(),
    this.messageId = const Value.absent(),
    required String type,
    this.emojiCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.score = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : type = Value(type);
  static Insertable<PinnedMessageReactionEntity> createCustom({
    Expression<String>? userId,
    Expression<String>? messageId,
    Expression<String>? type,
    Expression<String>? emojiCode,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? score,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (messageId != null) 'message_id': messageId,
      if (type != null) 'type': type,
      if (emojiCode != null) 'emoji_code': emojiCode,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (score != null) 'score': score,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PinnedMessageReactionsCompanion copyWith({
    Value<String?>? userId,
    Value<String?>? messageId,
    Value<String>? type,
    Value<String?>? emojiCode,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? score,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return PinnedMessageReactionsCompanion(
      userId: userId ?? this.userId,
      messageId: messageId ?? this.messageId,
      type: type ?? this.type,
      emojiCode: emojiCode ?? this.emojiCode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      score: score ?? this.score,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (emojiCode.present) {
      map['emoji_code'] = Variable<String>(emojiCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $PinnedMessageReactionsTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PinnedMessageReactionsCompanion(')
          ..write('userId: $userId, ')
          ..write('messageId: $messageId, ')
          ..write('type: $type, ')
          ..write('emojiCode: $emojiCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('score: $score, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReactionsTable extends Reactions with TableInfo<$ReactionsTable, ReactionEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReactionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _messageIdMeta = const VerificationMeta(
    'messageId',
  );
  @override
  late final GeneratedColumn<String> messageId = GeneratedColumn<String>(
    'message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES messages (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _emojiCodeMeta = const VerificationMeta(
    'emojiCode',
  );
  @override
  late final GeneratedColumn<String> emojiCode = GeneratedColumn<String>(
    'emoji_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<int> score = GeneratedColumn<int>(
    'score',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($ReactionsTable.$convertercustomn);
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    messageId,
    type,
    emojiCode,
    createdAt,
    updatedAt,
    score,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reactions';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReactionEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    }
    if (data.containsKey('message_id')) {
      context.handle(
        _messageIdMeta,
        messageId.isAcceptableOrUnknown(data['message_id']!, _messageIdMeta),
      );
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('emoji_code')) {
      context.handle(
        _emojiCodeMeta,
        emojiCode.isAcceptableOrUnknown(data['emoji_code']!, _emojiCodeMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('score')) {
      context.handle(
        _scoreMeta,
        score.isAcceptableOrUnknown(data['score']!, _scoreMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {messageId, type, userId};
  @override
  ReactionEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReactionEntity(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      ),
      messageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}message_id'],
      ),
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      emojiCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}emoji_code'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      score: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}score'],
      )!,
      custom: $ReactionsTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
    );
  }

  @override
  $ReactionsTable createAlias(String alias) {
    return $ReactionsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
}

class ReactionEntity extends DataClass implements Insertable<ReactionEntity> {
  /// The id of the user that sent the reaction
  final String? userId;

  /// The messageId to which the reaction belongs
  final String? messageId;

  /// The type of the reaction
  final String type;

  /// The emoji code for the reaction
  final String? emojiCode;

  /// The DateTime on which the reaction is created
  final DateTime createdAt;

  /// The DateTime on which the reaction was last updated
  final DateTime updatedAt;

  /// The score of the reaction (ie. number of reactions sent)
  final int score;

  /// Custom data attached to the reaction.
  final Map<String, dynamic>? custom;
  const ReactionEntity({
    this.userId,
    this.messageId,
    required this.type,
    this.emojiCode,
    required this.createdAt,
    required this.updatedAt,
    required this.score,
    this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (!nullToAbsent || userId != null) {
      map['user_id'] = Variable<String>(userId);
    }
    if (!nullToAbsent || messageId != null) {
      map['message_id'] = Variable<String>(messageId);
    }
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || emojiCode != null) {
      map['emoji_code'] = Variable<String>(emojiCode);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    map['score'] = Variable<int>(score);
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $ReactionsTable.$convertercustomn.toSql(custom),
      );
    }
    return map;
  }

  factory ReactionEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReactionEntity(
      userId: serializer.fromJson<String?>(json['userId']),
      messageId: serializer.fromJson<String?>(json['messageId']),
      type: serializer.fromJson<String>(json['type']),
      emojiCode: serializer.fromJson<String?>(json['emojiCode']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      score: serializer.fromJson<int>(json['score']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String?>(userId),
      'messageId': serializer.toJson<String?>(messageId),
      'type': serializer.toJson<String>(type),
      'emojiCode': serializer.toJson<String?>(emojiCode),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'score': serializer.toJson<int>(score),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
    };
  }

  ReactionEntity copyWith({
    Value<String?> userId = const Value.absent(),
    Value<String?> messageId = const Value.absent(),
    String? type,
    Value<String?> emojiCode = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    int? score,
    Value<Map<String, dynamic>?> custom = const Value.absent(),
  }) => ReactionEntity(
    userId: userId.present ? userId.value : this.userId,
    messageId: messageId.present ? messageId.value : this.messageId,
    type: type ?? this.type,
    emojiCode: emojiCode.present ? emojiCode.value : this.emojiCode,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    score: score ?? this.score,
    custom: custom.present ? custom.value : this.custom,
  );
  ReactionEntity copyWithCompanion(ReactionsCompanion data) {
    return ReactionEntity(
      userId: data.userId.present ? data.userId.value : this.userId,
      messageId: data.messageId.present ? data.messageId.value : this.messageId,
      type: data.type.present ? data.type.value : this.type,
      emojiCode: data.emojiCode.present ? data.emojiCode.value : this.emojiCode,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      score: data.score.present ? data.score.value : this.score,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReactionEntity(')
          ..write('userId: $userId, ')
          ..write('messageId: $messageId, ')
          ..write('type: $type, ')
          ..write('emojiCode: $emojiCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('score: $score, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    userId,
    messageId,
    type,
    emojiCode,
    createdAt,
    updatedAt,
    score,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReactionEntity &&
          other.userId == this.userId &&
          other.messageId == this.messageId &&
          other.type == this.type &&
          other.emojiCode == this.emojiCode &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.score == this.score &&
          other.custom == this.custom);
}

class ReactionsCompanion extends UpdateCompanion<ReactionEntity> {
  final Value<String?> userId;
  final Value<String?> messageId;
  final Value<String> type;
  final Value<String?> emojiCode;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<int> score;
  final Value<Map<String, dynamic>?> custom;
  final Value<int> rowid;
  const ReactionsCompanion({
    this.userId = const Value.absent(),
    this.messageId = const Value.absent(),
    this.type = const Value.absent(),
    this.emojiCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.score = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReactionsCompanion.insert({
    this.userId = const Value.absent(),
    this.messageId = const Value.absent(),
    required String type,
    this.emojiCode = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.score = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : type = Value(type);
  static Insertable<ReactionEntity> createCustom({
    Expression<String>? userId,
    Expression<String>? messageId,
    Expression<String>? type,
    Expression<String>? emojiCode,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? score,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (messageId != null) 'message_id': messageId,
      if (type != null) 'type': type,
      if (emojiCode != null) 'emoji_code': emojiCode,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (score != null) 'score': score,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReactionsCompanion copyWith({
    Value<String?>? userId,
    Value<String?>? messageId,
    Value<String>? type,
    Value<String?>? emojiCode,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<int>? score,
    Value<Map<String, dynamic>?>? custom,
    Value<int>? rowid,
  }) {
    return ReactionsCompanion(
      userId: userId ?? this.userId,
      messageId: messageId ?? this.messageId,
      type: type ?? this.type,
      emojiCode: emojiCode ?? this.emojiCode,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      score: score ?? this.score,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (messageId.present) {
      map['message_id'] = Variable<String>(messageId.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (emojiCode.present) {
      map['emoji_code'] = Variable<String>(emojiCode.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (score.present) {
      map['score'] = Variable<int>(score.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $ReactionsTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReactionsCompanion(')
          ..write('userId: $userId, ')
          ..write('messageId: $messageId, ')
          ..write('type: $type, ')
          ..write('emojiCode: $emojiCode, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('score: $score, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UsersTable extends Users with TableInfo<$UsersTable, UserEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UsersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _roleMeta = const VerificationMeta('role');
  @override
  late final GeneratedColumn<String> role = GeneratedColumn<String>(
    'role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _languageMeta = const VerificationMeta(
    'language',
  );
  @override
  late final GeneratedColumn<String> language = GeneratedColumn<String>(
    'language',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastActiveMeta = const VerificationMeta(
    'lastActive',
  );
  @override
  late final GeneratedColumn<DateTime> lastActive = GeneratedColumn<DateTime>(
    'last_active',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _onlineMeta = const VerificationMeta('online');
  @override
  late final GeneratedColumn<bool> online = GeneratedColumn<bool>(
    'online',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("online" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bannedMeta = const VerificationMeta('banned');
  @override
  late final GeneratedColumn<bool> banned = GeneratedColumn<bool>(
    'banned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("banned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, String>?, String> teamsRole = GeneratedColumn<String>(
    'teams_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, String>?>($UsersTable.$converterteamsRolen);
  static const VerificationMeta _avgResponseTimeMeta = const VerificationMeta(
    'avgResponseTime',
  );
  @override
  late final GeneratedColumn<int> avgResponseTime = GeneratedColumn<int>(
    'avg_response_time',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<String> image = GeneratedColumn<String>(
    'image',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deactivatedAtMeta = const VerificationMeta(
    'deactivatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deactivatedAt = GeneratedColumn<DateTime>(
    'deactivated_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shadowBannedMeta = const VerificationMeta(
    'shadowBanned',
  );
  @override
  late final GeneratedColumn<bool> shadowBanned = GeneratedColumn<bool>(
    'shadow_banned',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shadow_banned" IN (0, 1))',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> blockedUserIds = GeneratedColumn<String>(
    'blocked_user_ids',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($UsersTable.$converterblockedUserIds);
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<Map<String, dynamic>>($UsersTable.$convertercustom);
  @override
  List<GeneratedColumn> get $columns => [
    id,
    role,
    language,
    createdAt,
    updatedAt,
    lastActive,
    online,
    banned,
    teamsRole,
    avgResponseTime,
    name,
    image,
    deactivatedAt,
    deletedAt,
    shadowBanned,
    blockedUserIds,
    custom,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'users';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('role')) {
      context.handle(
        _roleMeta,
        role.isAcceptableOrUnknown(data['role']!, _roleMeta),
      );
    }
    if (data.containsKey('language')) {
      context.handle(
        _languageMeta,
        language.isAcceptableOrUnknown(data['language']!, _languageMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    if (data.containsKey('last_active')) {
      context.handle(
        _lastActiveMeta,
        lastActive.isAcceptableOrUnknown(data['last_active']!, _lastActiveMeta),
      );
    }
    if (data.containsKey('online')) {
      context.handle(
        _onlineMeta,
        online.isAcceptableOrUnknown(data['online']!, _onlineMeta),
      );
    }
    if (data.containsKey('banned')) {
      context.handle(
        _bannedMeta,
        banned.isAcceptableOrUnknown(data['banned']!, _bannedMeta),
      );
    }
    if (data.containsKey('avg_response_time')) {
      context.handle(
        _avgResponseTimeMeta,
        avgResponseTime.isAcceptableOrUnknown(
          data['avg_response_time']!,
          _avgResponseTimeMeta,
        ),
      );
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    }
    if (data.containsKey('deactivated_at')) {
      context.handle(
        _deactivatedAtMeta,
        deactivatedAt.isAcceptableOrUnknown(
          data['deactivated_at']!,
          _deactivatedAtMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('shadow_banned')) {
      context.handle(
        _shadowBannedMeta,
        shadowBanned.isAcceptableOrUnknown(
          data['shadow_banned']!,
          _shadowBannedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      role: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}role'],
      ),
      language: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}language'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      ),
      lastActive: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_active'],
      ),
      online: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}online'],
      )!,
      banned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}banned'],
      )!,
      teamsRole: $UsersTable.$converterteamsRolen.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}teams_role'],
        ),
      ),
      avgResponseTime: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}avg_response_time'],
      ),
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      ),
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}image'],
      ),
      deactivatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deactivated_at'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      shadowBanned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shadow_banned'],
      ),
      blockedUserIds: $UsersTable.$converterblockedUserIds.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}blocked_user_ids'],
        )!,
      ),
      custom: $UsersTable.$convertercustom.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        )!,
      ),
    );
  }

  @override
  $UsersTable createAlias(String alias) {
    return $UsersTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, String>, String> $converterteamsRole = MapConverter<String>();
  static TypeConverter<Map<String, String>?, String?> $converterteamsRolen = NullAwareTypeConverter.wrap(
    $converterteamsRole,
  );
  static TypeConverter<List<String>, String> $converterblockedUserIds = ListConverter<String>();
  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
}

class UserEntity extends DataClass implements Insertable<UserEntity> {
  /// User id
  final String id;

  /// User role
  final String? role;

  /// The language this user prefers.
  final String? language;

  /// Date of user creation
  final DateTime? createdAt;

  /// Date of last user update
  final DateTime? updatedAt;

  /// Date of last user connection
  final DateTime? lastActive;

  /// True if user is online
  final bool online;

  /// True if user is banned from the chat
  final bool banned;

  /// The roles for the user in the teams.
  ///
  /// eg: `{'teamId': 'role', 'teamId2': 'role2'}`
  final Map<String, String>? teamsRole;

  /// The average response time for the user in seconds.
  final int? avgResponseTime;

  /// The user's name.
  final String? name;

  /// The URL of the user's image.
  final String? image;

  /// The date at which the user was deactivated.
  final DateTime? deactivatedAt;

  /// The date at which the user was deleted.
  final DateTime? deletedAt;

  /// Whether the user is shadow banned.
  final bool? shadowBanned;

  /// The ids of the users this user blocked.
  final List<String> blockedUserIds;

  /// Custom data attached to the user.
  final Map<String, dynamic> custom;
  const UserEntity({
    required this.id,
    this.role,
    this.language,
    this.createdAt,
    this.updatedAt,
    this.lastActive,
    required this.online,
    required this.banned,
    this.teamsRole,
    this.avgResponseTime,
    this.name,
    this.image,
    this.deactivatedAt,
    this.deletedAt,
    this.shadowBanned,
    required this.blockedUserIds,
    required this.custom,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    if (!nullToAbsent || role != null) {
      map['role'] = Variable<String>(role);
    }
    if (!nullToAbsent || language != null) {
      map['language'] = Variable<String>(language);
    }
    if (!nullToAbsent || createdAt != null) {
      map['created_at'] = Variable<DateTime>(createdAt);
    }
    if (!nullToAbsent || updatedAt != null) {
      map['updated_at'] = Variable<DateTime>(updatedAt);
    }
    if (!nullToAbsent || lastActive != null) {
      map['last_active'] = Variable<DateTime>(lastActive);
    }
    map['online'] = Variable<bool>(online);
    map['banned'] = Variable<bool>(banned);
    if (!nullToAbsent || teamsRole != null) {
      map['teams_role'] = Variable<String>(
        $UsersTable.$converterteamsRolen.toSql(teamsRole),
      );
    }
    if (!nullToAbsent || avgResponseTime != null) {
      map['avg_response_time'] = Variable<int>(avgResponseTime);
    }
    if (!nullToAbsent || name != null) {
      map['name'] = Variable<String>(name);
    }
    if (!nullToAbsent || image != null) {
      map['image'] = Variable<String>(image);
    }
    if (!nullToAbsent || deactivatedAt != null) {
      map['deactivated_at'] = Variable<DateTime>(deactivatedAt);
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    if (!nullToAbsent || shadowBanned != null) {
      map['shadow_banned'] = Variable<bool>(shadowBanned);
    }
    {
      map['blocked_user_ids'] = Variable<String>(
        $UsersTable.$converterblockedUserIds.toSql(blockedUserIds),
      );
    }
    {
      map['custom'] = Variable<String>(
        $UsersTable.$convertercustom.toSql(custom),
      );
    }
    return map;
  }

  factory UserEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserEntity(
      id: serializer.fromJson<String>(json['id']),
      role: serializer.fromJson<String?>(json['role']),
      language: serializer.fromJson<String?>(json['language']),
      createdAt: serializer.fromJson<DateTime?>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime?>(json['updatedAt']),
      lastActive: serializer.fromJson<DateTime?>(json['lastActive']),
      online: serializer.fromJson<bool>(json['online']),
      banned: serializer.fromJson<bool>(json['banned']),
      teamsRole: serializer.fromJson<Map<String, String>?>(json['teamsRole']),
      avgResponseTime: serializer.fromJson<int?>(json['avgResponseTime']),
      name: serializer.fromJson<String?>(json['name']),
      image: serializer.fromJson<String?>(json['image']),
      deactivatedAt: serializer.fromJson<DateTime?>(json['deactivatedAt']),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      shadowBanned: serializer.fromJson<bool?>(json['shadowBanned']),
      blockedUserIds: serializer.fromJson<List<String>>(json['blockedUserIds']),
      custom: serializer.fromJson<Map<String, dynamic>>(json['custom']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'role': serializer.toJson<String?>(role),
      'language': serializer.toJson<String?>(language),
      'createdAt': serializer.toJson<DateTime?>(createdAt),
      'updatedAt': serializer.toJson<DateTime?>(updatedAt),
      'lastActive': serializer.toJson<DateTime?>(lastActive),
      'online': serializer.toJson<bool>(online),
      'banned': serializer.toJson<bool>(banned),
      'teamsRole': serializer.toJson<Map<String, String>?>(teamsRole),
      'avgResponseTime': serializer.toJson<int?>(avgResponseTime),
      'name': serializer.toJson<String?>(name),
      'image': serializer.toJson<String?>(image),
      'deactivatedAt': serializer.toJson<DateTime?>(deactivatedAt),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'shadowBanned': serializer.toJson<bool?>(shadowBanned),
      'blockedUserIds': serializer.toJson<List<String>>(blockedUserIds),
      'custom': serializer.toJson<Map<String, dynamic>>(custom),
    };
  }

  UserEntity copyWith({
    String? id,
    Value<String?> role = const Value.absent(),
    Value<String?> language = const Value.absent(),
    Value<DateTime?> createdAt = const Value.absent(),
    Value<DateTime?> updatedAt = const Value.absent(),
    Value<DateTime?> lastActive = const Value.absent(),
    bool? online,
    bool? banned,
    Value<Map<String, String>?> teamsRole = const Value.absent(),
    Value<int?> avgResponseTime = const Value.absent(),
    Value<String?> name = const Value.absent(),
    Value<String?> image = const Value.absent(),
    Value<DateTime?> deactivatedAt = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    Value<bool?> shadowBanned = const Value.absent(),
    List<String>? blockedUserIds,
    Map<String, dynamic>? custom,
  }) => UserEntity(
    id: id ?? this.id,
    role: role.present ? role.value : this.role,
    language: language.present ? language.value : this.language,
    createdAt: createdAt.present ? createdAt.value : this.createdAt,
    updatedAt: updatedAt.present ? updatedAt.value : this.updatedAt,
    lastActive: lastActive.present ? lastActive.value : this.lastActive,
    online: online ?? this.online,
    banned: banned ?? this.banned,
    teamsRole: teamsRole.present ? teamsRole.value : this.teamsRole,
    avgResponseTime: avgResponseTime.present ? avgResponseTime.value : this.avgResponseTime,
    name: name.present ? name.value : this.name,
    image: image.present ? image.value : this.image,
    deactivatedAt: deactivatedAt.present ? deactivatedAt.value : this.deactivatedAt,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    shadowBanned: shadowBanned.present ? shadowBanned.value : this.shadowBanned,
    blockedUserIds: blockedUserIds ?? this.blockedUserIds,
    custom: custom ?? this.custom,
  );
  UserEntity copyWithCompanion(UsersCompanion data) {
    return UserEntity(
      id: data.id.present ? data.id.value : this.id,
      role: data.role.present ? data.role.value : this.role,
      language: data.language.present ? data.language.value : this.language,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      lastActive: data.lastActive.present ? data.lastActive.value : this.lastActive,
      online: data.online.present ? data.online.value : this.online,
      banned: data.banned.present ? data.banned.value : this.banned,
      teamsRole: data.teamsRole.present ? data.teamsRole.value : this.teamsRole,
      avgResponseTime: data.avgResponseTime.present ? data.avgResponseTime.value : this.avgResponseTime,
      name: data.name.present ? data.name.value : this.name,
      image: data.image.present ? data.image.value : this.image,
      deactivatedAt: data.deactivatedAt.present ? data.deactivatedAt.value : this.deactivatedAt,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      shadowBanned: data.shadowBanned.present ? data.shadowBanned.value : this.shadowBanned,
      blockedUserIds: data.blockedUserIds.present ? data.blockedUserIds.value : this.blockedUserIds,
      custom: data.custom.present ? data.custom.value : this.custom,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserEntity(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('language: $language, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastActive: $lastActive, ')
          ..write('online: $online, ')
          ..write('banned: $banned, ')
          ..write('teamsRole: $teamsRole, ')
          ..write('avgResponseTime: $avgResponseTime, ')
          ..write('name: $name, ')
          ..write('image: $image, ')
          ..write('deactivatedAt: $deactivatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('shadowBanned: $shadowBanned, ')
          ..write('blockedUserIds: $blockedUserIds, ')
          ..write('custom: $custom')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    role,
    language,
    createdAt,
    updatedAt,
    lastActive,
    online,
    banned,
    teamsRole,
    avgResponseTime,
    name,
    image,
    deactivatedAt,
    deletedAt,
    shadowBanned,
    blockedUserIds,
    custom,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserEntity &&
          other.id == this.id &&
          other.role == this.role &&
          other.language == this.language &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.lastActive == this.lastActive &&
          other.online == this.online &&
          other.banned == this.banned &&
          other.teamsRole == this.teamsRole &&
          other.avgResponseTime == this.avgResponseTime &&
          other.name == this.name &&
          other.image == this.image &&
          other.deactivatedAt == this.deactivatedAt &&
          other.deletedAt == this.deletedAt &&
          other.shadowBanned == this.shadowBanned &&
          other.blockedUserIds == this.blockedUserIds &&
          other.custom == this.custom);
}

class UsersCompanion extends UpdateCompanion<UserEntity> {
  final Value<String> id;
  final Value<String?> role;
  final Value<String?> language;
  final Value<DateTime?> createdAt;
  final Value<DateTime?> updatedAt;
  final Value<DateTime?> lastActive;
  final Value<bool> online;
  final Value<bool> banned;
  final Value<Map<String, String>?> teamsRole;
  final Value<int?> avgResponseTime;
  final Value<String?> name;
  final Value<String?> image;
  final Value<DateTime?> deactivatedAt;
  final Value<DateTime?> deletedAt;
  final Value<bool?> shadowBanned;
  final Value<List<String>> blockedUserIds;
  final Value<Map<String, dynamic>> custom;
  final Value<int> rowid;
  const UsersCompanion({
    this.id = const Value.absent(),
    this.role = const Value.absent(),
    this.language = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastActive = const Value.absent(),
    this.online = const Value.absent(),
    this.banned = const Value.absent(),
    this.teamsRole = const Value.absent(),
    this.avgResponseTime = const Value.absent(),
    this.name = const Value.absent(),
    this.image = const Value.absent(),
    this.deactivatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.shadowBanned = const Value.absent(),
    this.blockedUserIds = const Value.absent(),
    this.custom = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UsersCompanion.insert({
    required String id,
    this.role = const Value.absent(),
    this.language = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.lastActive = const Value.absent(),
    this.online = const Value.absent(),
    this.banned = const Value.absent(),
    this.teamsRole = const Value.absent(),
    this.avgResponseTime = const Value.absent(),
    this.name = const Value.absent(),
    this.image = const Value.absent(),
    this.deactivatedAt = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.shadowBanned = const Value.absent(),
    required List<String> blockedUserIds,
    required Map<String, dynamic> custom,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       blockedUserIds = Value(blockedUserIds),
       custom = Value(custom);
  static Insertable<UserEntity> createCustom({
    Expression<String>? id,
    Expression<String>? role,
    Expression<String>? language,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<DateTime>? lastActive,
    Expression<bool>? online,
    Expression<bool>? banned,
    Expression<String>? teamsRole,
    Expression<int>? avgResponseTime,
    Expression<String>? name,
    Expression<String>? image,
    Expression<DateTime>? deactivatedAt,
    Expression<DateTime>? deletedAt,
    Expression<bool>? shadowBanned,
    Expression<String>? blockedUserIds,
    Expression<String>? custom,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (role != null) 'role': role,
      if (language != null) 'language': language,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (lastActive != null) 'last_active': lastActive,
      if (online != null) 'online': online,
      if (banned != null) 'banned': banned,
      if (teamsRole != null) 'teams_role': teamsRole,
      if (avgResponseTime != null) 'avg_response_time': avgResponseTime,
      if (name != null) 'name': name,
      if (image != null) 'image': image,
      if (deactivatedAt != null) 'deactivated_at': deactivatedAt,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (shadowBanned != null) 'shadow_banned': shadowBanned,
      if (blockedUserIds != null) 'blocked_user_ids': blockedUserIds,
      if (custom != null) 'custom': custom,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UsersCompanion copyWith({
    Value<String>? id,
    Value<String?>? role,
    Value<String?>? language,
    Value<DateTime?>? createdAt,
    Value<DateTime?>? updatedAt,
    Value<DateTime?>? lastActive,
    Value<bool>? online,
    Value<bool>? banned,
    Value<Map<String, String>?>? teamsRole,
    Value<int?>? avgResponseTime,
    Value<String?>? name,
    Value<String?>? image,
    Value<DateTime?>? deactivatedAt,
    Value<DateTime?>? deletedAt,
    Value<bool?>? shadowBanned,
    Value<List<String>>? blockedUserIds,
    Value<Map<String, dynamic>>? custom,
    Value<int>? rowid,
  }) {
    return UsersCompanion(
      id: id ?? this.id,
      role: role ?? this.role,
      language: language ?? this.language,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      lastActive: lastActive ?? this.lastActive,
      online: online ?? this.online,
      banned: banned ?? this.banned,
      teamsRole: teamsRole ?? this.teamsRole,
      avgResponseTime: avgResponseTime ?? this.avgResponseTime,
      name: name ?? this.name,
      image: image ?? this.image,
      deactivatedAt: deactivatedAt ?? this.deactivatedAt,
      deletedAt: deletedAt ?? this.deletedAt,
      shadowBanned: shadowBanned ?? this.shadowBanned,
      blockedUserIds: blockedUserIds ?? this.blockedUserIds,
      custom: custom ?? this.custom,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (role.present) {
      map['role'] = Variable<String>(role.value);
    }
    if (language.present) {
      map['language'] = Variable<String>(language.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (lastActive.present) {
      map['last_active'] = Variable<DateTime>(lastActive.value);
    }
    if (online.present) {
      map['online'] = Variable<bool>(online.value);
    }
    if (banned.present) {
      map['banned'] = Variable<bool>(banned.value);
    }
    if (teamsRole.present) {
      map['teams_role'] = Variable<String>(
        $UsersTable.$converterteamsRolen.toSql(teamsRole.value),
      );
    }
    if (avgResponseTime.present) {
      map['avg_response_time'] = Variable<int>(avgResponseTime.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (image.present) {
      map['image'] = Variable<String>(image.value);
    }
    if (deactivatedAt.present) {
      map['deactivated_at'] = Variable<DateTime>(deactivatedAt.value);
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (shadowBanned.present) {
      map['shadow_banned'] = Variable<bool>(shadowBanned.value);
    }
    if (blockedUserIds.present) {
      map['blocked_user_ids'] = Variable<String>(
        $UsersTable.$converterblockedUserIds.toSql(blockedUserIds.value),
      );
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $UsersTable.$convertercustom.toSql(custom.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UsersCompanion(')
          ..write('id: $id, ')
          ..write('role: $role, ')
          ..write('language: $language, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('lastActive: $lastActive, ')
          ..write('online: $online, ')
          ..write('banned: $banned, ')
          ..write('teamsRole: $teamsRole, ')
          ..write('avgResponseTime: $avgResponseTime, ')
          ..write('name: $name, ')
          ..write('image: $image, ')
          ..write('deactivatedAt: $deactivatedAt, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('shadowBanned: $shadowBanned, ')
          ..write('blockedUserIds: $blockedUserIds, ')
          ..write('custom: $custom, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $MembersTable extends Members with TableInfo<$MembersTable, MemberEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $MembersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (cid) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _channelRoleMeta = const VerificationMeta(
    'channelRole',
  );
  @override
  late final GeneratedColumn<String> channelRole = GeneratedColumn<String>(
    'channel_role',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inviteAcceptedAtMeta = const VerificationMeta(
    'inviteAcceptedAt',
  );
  @override
  late final GeneratedColumn<DateTime> inviteAcceptedAt = GeneratedColumn<DateTime>(
    'invite_accepted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _inviteRejectedAtMeta = const VerificationMeta(
    'inviteRejectedAt',
  );
  @override
  late final GeneratedColumn<DateTime> inviteRejectedAt = GeneratedColumn<DateTime>(
    'invite_rejected_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _invitedMeta = const VerificationMeta(
    'invited',
  );
  @override
  late final GeneratedColumn<bool> invited = GeneratedColumn<bool>(
    'invited',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("invited" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _bannedMeta = const VerificationMeta('banned');
  @override
  late final GeneratedColumn<bool> banned = GeneratedColumn<bool>(
    'banned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("banned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _banExpiresMeta = const VerificationMeta(
    'banExpires',
  );
  @override
  late final GeneratedColumn<DateTime> banExpires = GeneratedColumn<DateTime>(
    'ban_expires',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _shadowBannedMeta = const VerificationMeta(
    'shadowBanned',
  );
  @override
  late final GeneratedColumn<bool> shadowBanned = GeneratedColumn<bool>(
    'shadow_banned',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("shadow_banned" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pinnedAtMeta = const VerificationMeta(
    'pinnedAt',
  );
  @override
  late final GeneratedColumn<DateTime> pinnedAt = GeneratedColumn<DateTime>(
    'pinned_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: const Constant(null),
  );
  static const VerificationMeta _archivedAtMeta = const VerificationMeta(
    'archivedAt',
  );
  @override
  late final GeneratedColumn<DateTime> archivedAt = GeneratedColumn<DateTime>(
    'archived_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: const Constant(null),
  );
  static const VerificationMeta _isModeratorMeta = const VerificationMeta(
    'isModerator',
  );
  @override
  late final GeneratedColumn<bool> isModerator = GeneratedColumn<bool>(
    'is_moderator',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_moderator" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> custom = GeneratedColumn<String>(
    'custom',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  ).withConverter<Map<String, dynamic>?>($MembersTable.$convertercustomn);
  static const VerificationMeta _notificationsMutedMeta = const VerificationMeta('notificationsMuted');
  @override
  late final GeneratedColumn<bool> notificationsMuted = GeneratedColumn<bool>(
    'notifications_muted',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("notifications_muted" IN (0, 1))',
    ),
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _banFromFutureChannelsMeta = const VerificationMeta('banFromFutureChannels');
  @override
  late final GeneratedColumn<bool> banFromFutureChannels = GeneratedColumn<bool>(
    'ban_from_future_channels',
    aliasedName,
    true,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("ban_from_future_channels" IN (0, 1))',
    ),
  );
  static const VerificationMeta _futureChannelBanExpiresMeta = const VerificationMeta('futureChannelBanExpires');
  @override
  late final GeneratedColumn<DateTime> futureChannelBanExpires = GeneratedColumn<DateTime>(
    'future_channel_ban_expires',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deletedAtMeta = const VerificationMeta(
    'deletedAt',
  );
  @override
  late final GeneratedColumn<DateTime> deletedAt = GeneratedColumn<DateTime>(
    'deleted_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    defaultValue: currentDateAndTime,
  );
  @override
  late final GeneratedColumnWithTypeConverter<List<String>, String> deletedMessages = GeneratedColumn<String>(
    'deleted_messages',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<List<String>>($MembersTable.$converterdeletedMessages);
  @override
  List<GeneratedColumn> get $columns => [
    userId,
    channelCid,
    channelRole,
    inviteAcceptedAt,
    inviteRejectedAt,
    invited,
    banned,
    banExpires,
    shadowBanned,
    pinnedAt,
    archivedAt,
    isModerator,
    custom,
    notificationsMuted,
    status,
    banFromFutureChannels,
    futureChannelBanExpires,
    deletedAt,
    createdAt,
    updatedAt,
    deletedMessages,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'members';
  @override
  VerificationContext validateIntegrity(
    Insertable<MemberEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    if (data.containsKey('channel_role')) {
      context.handle(
        _channelRoleMeta,
        channelRole.isAcceptableOrUnknown(
          data['channel_role']!,
          _channelRoleMeta,
        ),
      );
    }
    if (data.containsKey('invite_accepted_at')) {
      context.handle(
        _inviteAcceptedAtMeta,
        inviteAcceptedAt.isAcceptableOrUnknown(
          data['invite_accepted_at']!,
          _inviteAcceptedAtMeta,
        ),
      );
    }
    if (data.containsKey('invite_rejected_at')) {
      context.handle(
        _inviteRejectedAtMeta,
        inviteRejectedAt.isAcceptableOrUnknown(
          data['invite_rejected_at']!,
          _inviteRejectedAtMeta,
        ),
      );
    }
    if (data.containsKey('invited')) {
      context.handle(
        _invitedMeta,
        invited.isAcceptableOrUnknown(data['invited']!, _invitedMeta),
      );
    }
    if (data.containsKey('banned')) {
      context.handle(
        _bannedMeta,
        banned.isAcceptableOrUnknown(data['banned']!, _bannedMeta),
      );
    }
    if (data.containsKey('ban_expires')) {
      context.handle(
        _banExpiresMeta,
        banExpires.isAcceptableOrUnknown(data['ban_expires']!, _banExpiresMeta),
      );
    }
    if (data.containsKey('shadow_banned')) {
      context.handle(
        _shadowBannedMeta,
        shadowBanned.isAcceptableOrUnknown(
          data['shadow_banned']!,
          _shadowBannedMeta,
        ),
      );
    }
    if (data.containsKey('pinned_at')) {
      context.handle(
        _pinnedAtMeta,
        pinnedAt.isAcceptableOrUnknown(data['pinned_at']!, _pinnedAtMeta),
      );
    }
    if (data.containsKey('archived_at')) {
      context.handle(
        _archivedAtMeta,
        archivedAt.isAcceptableOrUnknown(data['archived_at']!, _archivedAtMeta),
      );
    }
    if (data.containsKey('is_moderator')) {
      context.handle(
        _isModeratorMeta,
        isModerator.isAcceptableOrUnknown(
          data['is_moderator']!,
          _isModeratorMeta,
        ),
      );
    }
    if (data.containsKey('notifications_muted')) {
      context.handle(
        _notificationsMutedMeta,
        notificationsMuted.isAcceptableOrUnknown(
          data['notifications_muted']!,
          _notificationsMutedMeta,
        ),
      );
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('ban_from_future_channels')) {
      context.handle(
        _banFromFutureChannelsMeta,
        banFromFutureChannels.isAcceptableOrUnknown(
          data['ban_from_future_channels']!,
          _banFromFutureChannelsMeta,
        ),
      );
    }
    if (data.containsKey('future_channel_ban_expires')) {
      context.handle(
        _futureChannelBanExpiresMeta,
        futureChannelBanExpires.isAcceptableOrUnknown(
          data['future_channel_ban_expires']!,
          _futureChannelBanExpiresMeta,
        ),
      );
    }
    if (data.containsKey('deleted_at')) {
      context.handle(
        _deletedAtMeta,
        deletedAt.isAcceptableOrUnknown(data['deleted_at']!, _deletedAtMeta),
      );
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, channelCid};
  @override
  MemberEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MemberEntity(
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
      channelRole: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_role'],
      ),
      inviteAcceptedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}invite_accepted_at'],
      ),
      inviteRejectedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}invite_rejected_at'],
      ),
      invited: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}invited'],
      )!,
      banned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}banned'],
      )!,
      banExpires: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}ban_expires'],
      ),
      shadowBanned: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}shadow_banned'],
      )!,
      pinnedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}pinned_at'],
      ),
      archivedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}archived_at'],
      ),
      isModerator: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_moderator'],
      )!,
      custom: $MembersTable.$convertercustomn.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}custom'],
        ),
      ),
      notificationsMuted: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}notifications_muted'],
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      ),
      banFromFutureChannels: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}ban_from_future_channels'],
      ),
      futureChannelBanExpires: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}future_channel_ban_expires'],
      ),
      deletedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}deleted_at'],
      ),
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
      deletedMessages: $MembersTable.$converterdeletedMessages.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}deleted_messages'],
        )!,
      ),
    );
  }

  @override
  $MembersTable createAlias(String alias) {
    return $MembersTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $convertercustom = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $convertercustomn = NullAwareTypeConverter.wrap(
    $convertercustom,
  );
  static TypeConverter<List<String>, String> $converterdeletedMessages = ListConverter<String>();
}

class MemberEntity extends DataClass implements Insertable<MemberEntity> {
  /// The interested user id
  final String userId;

  /// The channel cid of which this user is part of
  final String channelCid;

  /// The role of the user in the channel
  final String? channelRole;

  /// The date on which the user accepted the invite to the channel
  final DateTime? inviteAcceptedAt;

  /// The date on which the user rejected the invite to the channel
  final DateTime? inviteRejectedAt;

  /// True if the user has been invited to the channel
  final bool invited;

  /// True if the member is banned from the channel
  final bool banned;

  /// The date at which the ban will expire.
  ///
  /// Null when the member is not banned or the ban has no expiry.
  final DateTime? banExpires;

  /// True if the member is shadow banned from the channel
  final bool shadowBanned;

  /// The date at which the channel was pinned by the member
  final DateTime? pinnedAt;

  /// The date at which the channel was archived by the member
  final DateTime? archivedAt;

  /// True if the user is a moderator of the channel
  final bool isModerator;

  /// Custom data attached to the member.
  final Map<String, dynamic>? custom;

  /// Whether the member muted notifications for the channel.
  final bool? notificationsMuted;

  /// The status of the membership.
  final String? status;

  /// Whether the member is banned from future channels.
  final bool? banFromFutureChannels;

  /// The date at which the member's ban from future channels expires.
  final DateTime? futureChannelBanExpires;

  /// The date at which the membership was deleted.
  final DateTime? deletedAt;

  /// The date of creation
  final DateTime createdAt;

  /// The last date of update
  final DateTime updatedAt;

  /// List of message ids deleted by the member only for himself.
  ///
  /// These messages are now marked deleted for this member, but are still
  /// kept as regular to other channel members.
  final List<String> deletedMessages;
  const MemberEntity({
    required this.userId,
    required this.channelCid,
    this.channelRole,
    this.inviteAcceptedAt,
    this.inviteRejectedAt,
    required this.invited,
    required this.banned,
    this.banExpires,
    required this.shadowBanned,
    this.pinnedAt,
    this.archivedAt,
    required this.isModerator,
    this.custom,
    this.notificationsMuted,
    this.status,
    this.banFromFutureChannels,
    this.futureChannelBanExpires,
    this.deletedAt,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedMessages,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['user_id'] = Variable<String>(userId);
    map['channel_cid'] = Variable<String>(channelCid);
    if (!nullToAbsent || channelRole != null) {
      map['channel_role'] = Variable<String>(channelRole);
    }
    if (!nullToAbsent || inviteAcceptedAt != null) {
      map['invite_accepted_at'] = Variable<DateTime>(inviteAcceptedAt);
    }
    if (!nullToAbsent || inviteRejectedAt != null) {
      map['invite_rejected_at'] = Variable<DateTime>(inviteRejectedAt);
    }
    map['invited'] = Variable<bool>(invited);
    map['banned'] = Variable<bool>(banned);
    if (!nullToAbsent || banExpires != null) {
      map['ban_expires'] = Variable<DateTime>(banExpires);
    }
    map['shadow_banned'] = Variable<bool>(shadowBanned);
    if (!nullToAbsent || pinnedAt != null) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt);
    }
    if (!nullToAbsent || archivedAt != null) {
      map['archived_at'] = Variable<DateTime>(archivedAt);
    }
    map['is_moderator'] = Variable<bool>(isModerator);
    if (!nullToAbsent || custom != null) {
      map['custom'] = Variable<String>(
        $MembersTable.$convertercustomn.toSql(custom),
      );
    }
    if (!nullToAbsent || notificationsMuted != null) {
      map['notifications_muted'] = Variable<bool>(notificationsMuted);
    }
    if (!nullToAbsent || status != null) {
      map['status'] = Variable<String>(status);
    }
    if (!nullToAbsent || banFromFutureChannels != null) {
      map['ban_from_future_channels'] = Variable<bool>(banFromFutureChannels);
    }
    if (!nullToAbsent || futureChannelBanExpires != null) {
      map['future_channel_ban_expires'] = Variable<DateTime>(
        futureChannelBanExpires,
      );
    }
    if (!nullToAbsent || deletedAt != null) {
      map['deleted_at'] = Variable<DateTime>(deletedAt);
    }
    map['created_at'] = Variable<DateTime>(createdAt);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    {
      map['deleted_messages'] = Variable<String>(
        $MembersTable.$converterdeletedMessages.toSql(deletedMessages),
      );
    }
    return map;
  }

  factory MemberEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MemberEntity(
      userId: serializer.fromJson<String>(json['userId']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
      channelRole: serializer.fromJson<String?>(json['channelRole']),
      inviteAcceptedAt: serializer.fromJson<DateTime?>(
        json['inviteAcceptedAt'],
      ),
      inviteRejectedAt: serializer.fromJson<DateTime?>(
        json['inviteRejectedAt'],
      ),
      invited: serializer.fromJson<bool>(json['invited']),
      banned: serializer.fromJson<bool>(json['banned']),
      banExpires: serializer.fromJson<DateTime?>(json['banExpires']),
      shadowBanned: serializer.fromJson<bool>(json['shadowBanned']),
      pinnedAt: serializer.fromJson<DateTime?>(json['pinnedAt']),
      archivedAt: serializer.fromJson<DateTime?>(json['archivedAt']),
      isModerator: serializer.fromJson<bool>(json['isModerator']),
      custom: serializer.fromJson<Map<String, dynamic>?>(json['custom']),
      notificationsMuted: serializer.fromJson<bool?>(
        json['notificationsMuted'],
      ),
      status: serializer.fromJson<String?>(json['status']),
      banFromFutureChannels: serializer.fromJson<bool?>(
        json['banFromFutureChannels'],
      ),
      futureChannelBanExpires: serializer.fromJson<DateTime?>(
        json['futureChannelBanExpires'],
      ),
      deletedAt: serializer.fromJson<DateTime?>(json['deletedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
      deletedMessages: serializer.fromJson<List<String>>(
        json['deletedMessages'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'userId': serializer.toJson<String>(userId),
      'channelCid': serializer.toJson<String>(channelCid),
      'channelRole': serializer.toJson<String?>(channelRole),
      'inviteAcceptedAt': serializer.toJson<DateTime?>(inviteAcceptedAt),
      'inviteRejectedAt': serializer.toJson<DateTime?>(inviteRejectedAt),
      'invited': serializer.toJson<bool>(invited),
      'banned': serializer.toJson<bool>(banned),
      'banExpires': serializer.toJson<DateTime?>(banExpires),
      'shadowBanned': serializer.toJson<bool>(shadowBanned),
      'pinnedAt': serializer.toJson<DateTime?>(pinnedAt),
      'archivedAt': serializer.toJson<DateTime?>(archivedAt),
      'isModerator': serializer.toJson<bool>(isModerator),
      'custom': serializer.toJson<Map<String, dynamic>?>(custom),
      'notificationsMuted': serializer.toJson<bool?>(notificationsMuted),
      'status': serializer.toJson<String?>(status),
      'banFromFutureChannels': serializer.toJson<bool?>(banFromFutureChannels),
      'futureChannelBanExpires': serializer.toJson<DateTime?>(
        futureChannelBanExpires,
      ),
      'deletedAt': serializer.toJson<DateTime?>(deletedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
      'deletedMessages': serializer.toJson<List<String>>(deletedMessages),
    };
  }

  MemberEntity copyWith({
    String? userId,
    String? channelCid,
    Value<String?> channelRole = const Value.absent(),
    Value<DateTime?> inviteAcceptedAt = const Value.absent(),
    Value<DateTime?> inviteRejectedAt = const Value.absent(),
    bool? invited,
    bool? banned,
    Value<DateTime?> banExpires = const Value.absent(),
    bool? shadowBanned,
    Value<DateTime?> pinnedAt = const Value.absent(),
    Value<DateTime?> archivedAt = const Value.absent(),
    bool? isModerator,
    Value<Map<String, dynamic>?> custom = const Value.absent(),
    Value<bool?> notificationsMuted = const Value.absent(),
    Value<String?> status = const Value.absent(),
    Value<bool?> banFromFutureChannels = const Value.absent(),
    Value<DateTime?> futureChannelBanExpires = const Value.absent(),
    Value<DateTime?> deletedAt = const Value.absent(),
    DateTime? createdAt,
    DateTime? updatedAt,
    List<String>? deletedMessages,
  }) => MemberEntity(
    userId: userId ?? this.userId,
    channelCid: channelCid ?? this.channelCid,
    channelRole: channelRole.present ? channelRole.value : this.channelRole,
    inviteAcceptedAt: inviteAcceptedAt.present ? inviteAcceptedAt.value : this.inviteAcceptedAt,
    inviteRejectedAt: inviteRejectedAt.present ? inviteRejectedAt.value : this.inviteRejectedAt,
    invited: invited ?? this.invited,
    banned: banned ?? this.banned,
    banExpires: banExpires.present ? banExpires.value : this.banExpires,
    shadowBanned: shadowBanned ?? this.shadowBanned,
    pinnedAt: pinnedAt.present ? pinnedAt.value : this.pinnedAt,
    archivedAt: archivedAt.present ? archivedAt.value : this.archivedAt,
    isModerator: isModerator ?? this.isModerator,
    custom: custom.present ? custom.value : this.custom,
    notificationsMuted: notificationsMuted.present ? notificationsMuted.value : this.notificationsMuted,
    status: status.present ? status.value : this.status,
    banFromFutureChannels: banFromFutureChannels.present ? banFromFutureChannels.value : this.banFromFutureChannels,
    futureChannelBanExpires: futureChannelBanExpires.present
        ? futureChannelBanExpires.value
        : this.futureChannelBanExpires,
    deletedAt: deletedAt.present ? deletedAt.value : this.deletedAt,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    deletedMessages: deletedMessages ?? this.deletedMessages,
  );
  MemberEntity copyWithCompanion(MembersCompanion data) {
    return MemberEntity(
      userId: data.userId.present ? data.userId.value : this.userId,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      channelRole: data.channelRole.present ? data.channelRole.value : this.channelRole,
      inviteAcceptedAt: data.inviteAcceptedAt.present ? data.inviteAcceptedAt.value : this.inviteAcceptedAt,
      inviteRejectedAt: data.inviteRejectedAt.present ? data.inviteRejectedAt.value : this.inviteRejectedAt,
      invited: data.invited.present ? data.invited.value : this.invited,
      banned: data.banned.present ? data.banned.value : this.banned,
      banExpires: data.banExpires.present ? data.banExpires.value : this.banExpires,
      shadowBanned: data.shadowBanned.present ? data.shadowBanned.value : this.shadowBanned,
      pinnedAt: data.pinnedAt.present ? data.pinnedAt.value : this.pinnedAt,
      archivedAt: data.archivedAt.present ? data.archivedAt.value : this.archivedAt,
      isModerator: data.isModerator.present ? data.isModerator.value : this.isModerator,
      custom: data.custom.present ? data.custom.value : this.custom,
      notificationsMuted: data.notificationsMuted.present ? data.notificationsMuted.value : this.notificationsMuted,
      status: data.status.present ? data.status.value : this.status,
      banFromFutureChannels: data.banFromFutureChannels.present
          ? data.banFromFutureChannels.value
          : this.banFromFutureChannels,
      futureChannelBanExpires: data.futureChannelBanExpires.present
          ? data.futureChannelBanExpires.value
          : this.futureChannelBanExpires,
      deletedAt: data.deletedAt.present ? data.deletedAt.value : this.deletedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
      deletedMessages: data.deletedMessages.present ? data.deletedMessages.value : this.deletedMessages,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MemberEntity(')
          ..write('userId: $userId, ')
          ..write('channelCid: $channelCid, ')
          ..write('channelRole: $channelRole, ')
          ..write('inviteAcceptedAt: $inviteAcceptedAt, ')
          ..write('inviteRejectedAt: $inviteRejectedAt, ')
          ..write('invited: $invited, ')
          ..write('banned: $banned, ')
          ..write('banExpires: $banExpires, ')
          ..write('shadowBanned: $shadowBanned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('isModerator: $isModerator, ')
          ..write('custom: $custom, ')
          ..write('notificationsMuted: $notificationsMuted, ')
          ..write('status: $status, ')
          ..write('banFromFutureChannels: $banFromFutureChannels, ')
          ..write('futureChannelBanExpires: $futureChannelBanExpires, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedMessages: $deletedMessages')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hashAll([
    userId,
    channelCid,
    channelRole,
    inviteAcceptedAt,
    inviteRejectedAt,
    invited,
    banned,
    banExpires,
    shadowBanned,
    pinnedAt,
    archivedAt,
    isModerator,
    custom,
    notificationsMuted,
    status,
    banFromFutureChannels,
    futureChannelBanExpires,
    deletedAt,
    createdAt,
    updatedAt,
    deletedMessages,
  ]);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MemberEntity &&
          other.userId == this.userId &&
          other.channelCid == this.channelCid &&
          other.channelRole == this.channelRole &&
          other.inviteAcceptedAt == this.inviteAcceptedAt &&
          other.inviteRejectedAt == this.inviteRejectedAt &&
          other.invited == this.invited &&
          other.banned == this.banned &&
          other.banExpires == this.banExpires &&
          other.shadowBanned == this.shadowBanned &&
          other.pinnedAt == this.pinnedAt &&
          other.archivedAt == this.archivedAt &&
          other.isModerator == this.isModerator &&
          other.custom == this.custom &&
          other.notificationsMuted == this.notificationsMuted &&
          other.status == this.status &&
          other.banFromFutureChannels == this.banFromFutureChannels &&
          other.futureChannelBanExpires == this.futureChannelBanExpires &&
          other.deletedAt == this.deletedAt &&
          other.createdAt == this.createdAt &&
          other.updatedAt == this.updatedAt &&
          other.deletedMessages == this.deletedMessages);
}

class MembersCompanion extends UpdateCompanion<MemberEntity> {
  final Value<String> userId;
  final Value<String> channelCid;
  final Value<String?> channelRole;
  final Value<DateTime?> inviteAcceptedAt;
  final Value<DateTime?> inviteRejectedAt;
  final Value<bool> invited;
  final Value<bool> banned;
  final Value<DateTime?> banExpires;
  final Value<bool> shadowBanned;
  final Value<DateTime?> pinnedAt;
  final Value<DateTime?> archivedAt;
  final Value<bool> isModerator;
  final Value<Map<String, dynamic>?> custom;
  final Value<bool?> notificationsMuted;
  final Value<String?> status;
  final Value<bool?> banFromFutureChannels;
  final Value<DateTime?> futureChannelBanExpires;
  final Value<DateTime?> deletedAt;
  final Value<DateTime> createdAt;
  final Value<DateTime> updatedAt;
  final Value<List<String>> deletedMessages;
  final Value<int> rowid;
  const MembersCompanion({
    this.userId = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.channelRole = const Value.absent(),
    this.inviteAcceptedAt = const Value.absent(),
    this.inviteRejectedAt = const Value.absent(),
    this.invited = const Value.absent(),
    this.banned = const Value.absent(),
    this.banExpires = const Value.absent(),
    this.shadowBanned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.isModerator = const Value.absent(),
    this.custom = const Value.absent(),
    this.notificationsMuted = const Value.absent(),
    this.status = const Value.absent(),
    this.banFromFutureChannels = const Value.absent(),
    this.futureChannelBanExpires = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.deletedMessages = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MembersCompanion.insert({
    required String userId,
    required String channelCid,
    this.channelRole = const Value.absent(),
    this.inviteAcceptedAt = const Value.absent(),
    this.inviteRejectedAt = const Value.absent(),
    this.invited = const Value.absent(),
    this.banned = const Value.absent(),
    this.banExpires = const Value.absent(),
    this.shadowBanned = const Value.absent(),
    this.pinnedAt = const Value.absent(),
    this.archivedAt = const Value.absent(),
    this.isModerator = const Value.absent(),
    this.custom = const Value.absent(),
    this.notificationsMuted = const Value.absent(),
    this.status = const Value.absent(),
    this.banFromFutureChannels = const Value.absent(),
    this.futureChannelBanExpires = const Value.absent(),
    this.deletedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    required List<String> deletedMessages,
    this.rowid = const Value.absent(),
  }) : userId = Value(userId),
       channelCid = Value(channelCid),
       deletedMessages = Value(deletedMessages);
  static Insertable<MemberEntity> createCustom({
    Expression<String>? userId,
    Expression<String>? channelCid,
    Expression<String>? channelRole,
    Expression<DateTime>? inviteAcceptedAt,
    Expression<DateTime>? inviteRejectedAt,
    Expression<bool>? invited,
    Expression<bool>? banned,
    Expression<DateTime>? banExpires,
    Expression<bool>? shadowBanned,
    Expression<DateTime>? pinnedAt,
    Expression<DateTime>? archivedAt,
    Expression<bool>? isModerator,
    Expression<String>? custom,
    Expression<bool>? notificationsMuted,
    Expression<String>? status,
    Expression<bool>? banFromFutureChannels,
    Expression<DateTime>? futureChannelBanExpires,
    Expression<DateTime>? deletedAt,
    Expression<DateTime>? createdAt,
    Expression<DateTime>? updatedAt,
    Expression<String>? deletedMessages,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (userId != null) 'user_id': userId,
      if (channelCid != null) 'channel_cid': channelCid,
      if (channelRole != null) 'channel_role': channelRole,
      if (inviteAcceptedAt != null) 'invite_accepted_at': inviteAcceptedAt,
      if (inviteRejectedAt != null) 'invite_rejected_at': inviteRejectedAt,
      if (invited != null) 'invited': invited,
      if (banned != null) 'banned': banned,
      if (banExpires != null) 'ban_expires': banExpires,
      if (shadowBanned != null) 'shadow_banned': shadowBanned,
      if (pinnedAt != null) 'pinned_at': pinnedAt,
      if (archivedAt != null) 'archived_at': archivedAt,
      if (isModerator != null) 'is_moderator': isModerator,
      if (custom != null) 'custom': custom,
      if (notificationsMuted != null) 'notifications_muted': notificationsMuted,
      if (status != null) 'status': status,
      if (banFromFutureChannels != null) 'ban_from_future_channels': banFromFutureChannels,
      if (futureChannelBanExpires != null) 'future_channel_ban_expires': futureChannelBanExpires,
      if (deletedAt != null) 'deleted_at': deletedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (deletedMessages != null) 'deleted_messages': deletedMessages,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MembersCompanion copyWith({
    Value<String>? userId,
    Value<String>? channelCid,
    Value<String?>? channelRole,
    Value<DateTime?>? inviteAcceptedAt,
    Value<DateTime?>? inviteRejectedAt,
    Value<bool>? invited,
    Value<bool>? banned,
    Value<DateTime?>? banExpires,
    Value<bool>? shadowBanned,
    Value<DateTime?>? pinnedAt,
    Value<DateTime?>? archivedAt,
    Value<bool>? isModerator,
    Value<Map<String, dynamic>?>? custom,
    Value<bool?>? notificationsMuted,
    Value<String?>? status,
    Value<bool?>? banFromFutureChannels,
    Value<DateTime?>? futureChannelBanExpires,
    Value<DateTime?>? deletedAt,
    Value<DateTime>? createdAt,
    Value<DateTime>? updatedAt,
    Value<List<String>>? deletedMessages,
    Value<int>? rowid,
  }) {
    return MembersCompanion(
      userId: userId ?? this.userId,
      channelCid: channelCid ?? this.channelCid,
      channelRole: channelRole ?? this.channelRole,
      inviteAcceptedAt: inviteAcceptedAt ?? this.inviteAcceptedAt,
      inviteRejectedAt: inviteRejectedAt ?? this.inviteRejectedAt,
      invited: invited ?? this.invited,
      banned: banned ?? this.banned,
      banExpires: banExpires ?? this.banExpires,
      shadowBanned: shadowBanned ?? this.shadowBanned,
      pinnedAt: pinnedAt ?? this.pinnedAt,
      archivedAt: archivedAt ?? this.archivedAt,
      isModerator: isModerator ?? this.isModerator,
      custom: custom ?? this.custom,
      notificationsMuted: notificationsMuted ?? this.notificationsMuted,
      status: status ?? this.status,
      banFromFutureChannels: banFromFutureChannels ?? this.banFromFutureChannels,
      futureChannelBanExpires: futureChannelBanExpires ?? this.futureChannelBanExpires,
      deletedAt: deletedAt ?? this.deletedAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      deletedMessages: deletedMessages ?? this.deletedMessages,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (channelRole.present) {
      map['channel_role'] = Variable<String>(channelRole.value);
    }
    if (inviteAcceptedAt.present) {
      map['invite_accepted_at'] = Variable<DateTime>(inviteAcceptedAt.value);
    }
    if (inviteRejectedAt.present) {
      map['invite_rejected_at'] = Variable<DateTime>(inviteRejectedAt.value);
    }
    if (invited.present) {
      map['invited'] = Variable<bool>(invited.value);
    }
    if (banned.present) {
      map['banned'] = Variable<bool>(banned.value);
    }
    if (banExpires.present) {
      map['ban_expires'] = Variable<DateTime>(banExpires.value);
    }
    if (shadowBanned.present) {
      map['shadow_banned'] = Variable<bool>(shadowBanned.value);
    }
    if (pinnedAt.present) {
      map['pinned_at'] = Variable<DateTime>(pinnedAt.value);
    }
    if (archivedAt.present) {
      map['archived_at'] = Variable<DateTime>(archivedAt.value);
    }
    if (isModerator.present) {
      map['is_moderator'] = Variable<bool>(isModerator.value);
    }
    if (custom.present) {
      map['custom'] = Variable<String>(
        $MembersTable.$convertercustomn.toSql(custom.value),
      );
    }
    if (notificationsMuted.present) {
      map['notifications_muted'] = Variable<bool>(notificationsMuted.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (banFromFutureChannels.present) {
      map['ban_from_future_channels'] = Variable<bool>(
        banFromFutureChannels.value,
      );
    }
    if (futureChannelBanExpires.present) {
      map['future_channel_ban_expires'] = Variable<DateTime>(
        futureChannelBanExpires.value,
      );
    }
    if (deletedAt.present) {
      map['deleted_at'] = Variable<DateTime>(deletedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (deletedMessages.present) {
      map['deleted_messages'] = Variable<String>(
        $MembersTable.$converterdeletedMessages.toSql(deletedMessages.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MembersCompanion(')
          ..write('userId: $userId, ')
          ..write('channelCid: $channelCid, ')
          ..write('channelRole: $channelRole, ')
          ..write('inviteAcceptedAt: $inviteAcceptedAt, ')
          ..write('inviteRejectedAt: $inviteRejectedAt, ')
          ..write('invited: $invited, ')
          ..write('banned: $banned, ')
          ..write('banExpires: $banExpires, ')
          ..write('shadowBanned: $shadowBanned, ')
          ..write('pinnedAt: $pinnedAt, ')
          ..write('archivedAt: $archivedAt, ')
          ..write('isModerator: $isModerator, ')
          ..write('custom: $custom, ')
          ..write('notificationsMuted: $notificationsMuted, ')
          ..write('status: $status, ')
          ..write('banFromFutureChannels: $banFromFutureChannels, ')
          ..write('futureChannelBanExpires: $futureChannelBanExpires, ')
          ..write('deletedAt: $deletedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('deletedMessages: $deletedMessages, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ReadsTable extends Reads with TableInfo<$ReadsTable, ReadEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ReadsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lastReadMeta = const VerificationMeta(
    'lastRead',
  );
  @override
  late final GeneratedColumn<DateTime> lastRead = GeneratedColumn<DateTime>(
    'last_read',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _userIdMeta = const VerificationMeta('userId');
  @override
  late final GeneratedColumn<String> userId = GeneratedColumn<String>(
    'user_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES channels (cid) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _unreadMessagesMeta = const VerificationMeta(
    'unreadMessages',
  );
  @override
  late final GeneratedColumn<int> unreadMessages = GeneratedColumn<int>(
    'unread_messages',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastReadMessageIdMeta = const VerificationMeta(
    'lastReadMessageId',
  );
  @override
  late final GeneratedColumn<String> lastReadMessageId = GeneratedColumn<String>(
    'last_read_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDeliveredAtMeta = const VerificationMeta(
    'lastDeliveredAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastDeliveredAt = GeneratedColumn<DateTime>(
    'last_delivered_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastDeliveredMessageIdMeta = const VerificationMeta('lastDeliveredMessageId');
  @override
  late final GeneratedColumn<String> lastDeliveredMessageId = GeneratedColumn<String>(
    'last_delivered_message_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    lastRead,
    userId,
    channelCid,
    unreadMessages,
    lastReadMessageId,
    lastDeliveredAt,
    lastDeliveredMessageId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'reads';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReadEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('last_read')) {
      context.handle(
        _lastReadMeta,
        lastRead.isAcceptableOrUnknown(data['last_read']!, _lastReadMeta),
      );
    } else if (isInserting) {
      context.missing(_lastReadMeta);
    }
    if (data.containsKey('user_id')) {
      context.handle(
        _userIdMeta,
        userId.isAcceptableOrUnknown(data['user_id']!, _userIdMeta),
      );
    } else if (isInserting) {
      context.missing(_userIdMeta);
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    if (data.containsKey('unread_messages')) {
      context.handle(
        _unreadMessagesMeta,
        unreadMessages.isAcceptableOrUnknown(
          data['unread_messages']!,
          _unreadMessagesMeta,
        ),
      );
    }
    if (data.containsKey('last_read_message_id')) {
      context.handle(
        _lastReadMessageIdMeta,
        lastReadMessageId.isAcceptableOrUnknown(
          data['last_read_message_id']!,
          _lastReadMessageIdMeta,
        ),
      );
    }
    if (data.containsKey('last_delivered_at')) {
      context.handle(
        _lastDeliveredAtMeta,
        lastDeliveredAt.isAcceptableOrUnknown(
          data['last_delivered_at']!,
          _lastDeliveredAtMeta,
        ),
      );
    }
    if (data.containsKey('last_delivered_message_id')) {
      context.handle(
        _lastDeliveredMessageIdMeta,
        lastDeliveredMessageId.isAcceptableOrUnknown(
          data['last_delivered_message_id']!,
          _lastDeliveredMessageIdMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {userId, channelCid};
  @override
  ReadEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReadEntity(
      lastRead: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_read'],
      )!,
      userId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}user_id'],
      )!,
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
      unreadMessages: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_messages'],
      )!,
      lastReadMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_read_message_id'],
      ),
      lastDeliveredAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_delivered_at'],
      ),
      lastDeliveredMessageId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_delivered_message_id'],
      ),
    );
  }

  @override
  $ReadsTable createAlias(String alias) {
    return $ReadsTable(attachedDatabase, alias);
  }
}

class ReadEntity extends DataClass implements Insertable<ReadEntity> {
  /// Date of the read event
  final DateTime lastRead;

  /// Id of the User who sent the event
  final String userId;

  /// The channel cid of which this read belongs
  final String channelCid;

  /// Number of unread messages
  final int unreadMessages;

  /// Id of the last read message
  final String? lastReadMessageId;

  /// Date of the last delivered message
  final DateTime? lastDeliveredAt;

  /// Id of the last delivered message
  final String? lastDeliveredMessageId;
  const ReadEntity({
    required this.lastRead,
    required this.userId,
    required this.channelCid,
    required this.unreadMessages,
    this.lastReadMessageId,
    this.lastDeliveredAt,
    this.lastDeliveredMessageId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['last_read'] = Variable<DateTime>(lastRead);
    map['user_id'] = Variable<String>(userId);
    map['channel_cid'] = Variable<String>(channelCid);
    map['unread_messages'] = Variable<int>(unreadMessages);
    if (!nullToAbsent || lastReadMessageId != null) {
      map['last_read_message_id'] = Variable<String>(lastReadMessageId);
    }
    if (!nullToAbsent || lastDeliveredAt != null) {
      map['last_delivered_at'] = Variable<DateTime>(lastDeliveredAt);
    }
    if (!nullToAbsent || lastDeliveredMessageId != null) {
      map['last_delivered_message_id'] = Variable<String>(
        lastDeliveredMessageId,
      );
    }
    return map;
  }

  factory ReadEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReadEntity(
      lastRead: serializer.fromJson<DateTime>(json['lastRead']),
      userId: serializer.fromJson<String>(json['userId']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
      unreadMessages: serializer.fromJson<int>(json['unreadMessages']),
      lastReadMessageId: serializer.fromJson<String?>(
        json['lastReadMessageId'],
      ),
      lastDeliveredAt: serializer.fromJson<DateTime?>(json['lastDeliveredAt']),
      lastDeliveredMessageId: serializer.fromJson<String?>(
        json['lastDeliveredMessageId'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lastRead': serializer.toJson<DateTime>(lastRead),
      'userId': serializer.toJson<String>(userId),
      'channelCid': serializer.toJson<String>(channelCid),
      'unreadMessages': serializer.toJson<int>(unreadMessages),
      'lastReadMessageId': serializer.toJson<String?>(lastReadMessageId),
      'lastDeliveredAt': serializer.toJson<DateTime?>(lastDeliveredAt),
      'lastDeliveredMessageId': serializer.toJson<String?>(
        lastDeliveredMessageId,
      ),
    };
  }

  ReadEntity copyWith({
    DateTime? lastRead,
    String? userId,
    String? channelCid,
    int? unreadMessages,
    Value<String?> lastReadMessageId = const Value.absent(),
    Value<DateTime?> lastDeliveredAt = const Value.absent(),
    Value<String?> lastDeliveredMessageId = const Value.absent(),
  }) => ReadEntity(
    lastRead: lastRead ?? this.lastRead,
    userId: userId ?? this.userId,
    channelCid: channelCid ?? this.channelCid,
    unreadMessages: unreadMessages ?? this.unreadMessages,
    lastReadMessageId: lastReadMessageId.present ? lastReadMessageId.value : this.lastReadMessageId,
    lastDeliveredAt: lastDeliveredAt.present ? lastDeliveredAt.value : this.lastDeliveredAt,
    lastDeliveredMessageId: lastDeliveredMessageId.present ? lastDeliveredMessageId.value : this.lastDeliveredMessageId,
  );
  ReadEntity copyWithCompanion(ReadsCompanion data) {
    return ReadEntity(
      lastRead: data.lastRead.present ? data.lastRead.value : this.lastRead,
      userId: data.userId.present ? data.userId.value : this.userId,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
      unreadMessages: data.unreadMessages.present ? data.unreadMessages.value : this.unreadMessages,
      lastReadMessageId: data.lastReadMessageId.present ? data.lastReadMessageId.value : this.lastReadMessageId,
      lastDeliveredAt: data.lastDeliveredAt.present ? data.lastDeliveredAt.value : this.lastDeliveredAt,
      lastDeliveredMessageId: data.lastDeliveredMessageId.present
          ? data.lastDeliveredMessageId.value
          : this.lastDeliveredMessageId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReadEntity(')
          ..write('lastRead: $lastRead, ')
          ..write('userId: $userId, ')
          ..write('channelCid: $channelCid, ')
          ..write('unreadMessages: $unreadMessages, ')
          ..write('lastReadMessageId: $lastReadMessageId, ')
          ..write('lastDeliveredAt: $lastDeliveredAt, ')
          ..write('lastDeliveredMessageId: $lastDeliveredMessageId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    lastRead,
    userId,
    channelCid,
    unreadMessages,
    lastReadMessageId,
    lastDeliveredAt,
    lastDeliveredMessageId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReadEntity &&
          other.lastRead == this.lastRead &&
          other.userId == this.userId &&
          other.channelCid == this.channelCid &&
          other.unreadMessages == this.unreadMessages &&
          other.lastReadMessageId == this.lastReadMessageId &&
          other.lastDeliveredAt == this.lastDeliveredAt &&
          other.lastDeliveredMessageId == this.lastDeliveredMessageId);
}

class ReadsCompanion extends UpdateCompanion<ReadEntity> {
  final Value<DateTime> lastRead;
  final Value<String> userId;
  final Value<String> channelCid;
  final Value<int> unreadMessages;
  final Value<String?> lastReadMessageId;
  final Value<DateTime?> lastDeliveredAt;
  final Value<String?> lastDeliveredMessageId;
  final Value<int> rowid;
  const ReadsCompanion({
    this.lastRead = const Value.absent(),
    this.userId = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.unreadMessages = const Value.absent(),
    this.lastReadMessageId = const Value.absent(),
    this.lastDeliveredAt = const Value.absent(),
    this.lastDeliveredMessageId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReadsCompanion.insert({
    required DateTime lastRead,
    required String userId,
    required String channelCid,
    this.unreadMessages = const Value.absent(),
    this.lastReadMessageId = const Value.absent(),
    this.lastDeliveredAt = const Value.absent(),
    this.lastDeliveredMessageId = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : lastRead = Value(lastRead),
       userId = Value(userId),
       channelCid = Value(channelCid);
  static Insertable<ReadEntity> custom({
    Expression<DateTime>? lastRead,
    Expression<String>? userId,
    Expression<String>? channelCid,
    Expression<int>? unreadMessages,
    Expression<String>? lastReadMessageId,
    Expression<DateTime>? lastDeliveredAt,
    Expression<String>? lastDeliveredMessageId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lastRead != null) 'last_read': lastRead,
      if (userId != null) 'user_id': userId,
      if (channelCid != null) 'channel_cid': channelCid,
      if (unreadMessages != null) 'unread_messages': unreadMessages,
      if (lastReadMessageId != null) 'last_read_message_id': lastReadMessageId,
      if (lastDeliveredAt != null) 'last_delivered_at': lastDeliveredAt,
      if (lastDeliveredMessageId != null) 'last_delivered_message_id': lastDeliveredMessageId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReadsCompanion copyWith({
    Value<DateTime>? lastRead,
    Value<String>? userId,
    Value<String>? channelCid,
    Value<int>? unreadMessages,
    Value<String?>? lastReadMessageId,
    Value<DateTime?>? lastDeliveredAt,
    Value<String?>? lastDeliveredMessageId,
    Value<int>? rowid,
  }) {
    return ReadsCompanion(
      lastRead: lastRead ?? this.lastRead,
      userId: userId ?? this.userId,
      channelCid: channelCid ?? this.channelCid,
      unreadMessages: unreadMessages ?? this.unreadMessages,
      lastReadMessageId: lastReadMessageId ?? this.lastReadMessageId,
      lastDeliveredAt: lastDeliveredAt ?? this.lastDeliveredAt,
      lastDeliveredMessageId: lastDeliveredMessageId ?? this.lastDeliveredMessageId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lastRead.present) {
      map['last_read'] = Variable<DateTime>(lastRead.value);
    }
    if (userId.present) {
      map['user_id'] = Variable<String>(userId.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (unreadMessages.present) {
      map['unread_messages'] = Variable<int>(unreadMessages.value);
    }
    if (lastReadMessageId.present) {
      map['last_read_message_id'] = Variable<String>(lastReadMessageId.value);
    }
    if (lastDeliveredAt.present) {
      map['last_delivered_at'] = Variable<DateTime>(lastDeliveredAt.value);
    }
    if (lastDeliveredMessageId.present) {
      map['last_delivered_message_id'] = Variable<String>(
        lastDeliveredMessageId.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReadsCompanion(')
          ..write('lastRead: $lastRead, ')
          ..write('userId: $userId, ')
          ..write('channelCid: $channelCid, ')
          ..write('unreadMessages: $unreadMessages, ')
          ..write('lastReadMessageId: $lastReadMessageId, ')
          ..write('lastDeliveredAt: $lastDeliveredAt, ')
          ..write('lastDeliveredMessageId: $lastDeliveredMessageId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChannelQueriesTable extends ChannelQueries with TableInfo<$ChannelQueriesTable, ChannelQueryEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChannelQueriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queryHashMeta = const VerificationMeta(
    'queryHash',
  );
  @override
  late final GeneratedColumn<String> queryHash = GeneratedColumn<String>(
    'query_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _channelCidMeta = const VerificationMeta(
    'channelCid',
  );
  @override
  late final GeneratedColumn<String> channelCid = GeneratedColumn<String>(
    'channel_cid',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [queryHash, channelCid];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channel_queries';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelQueryEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('query_hash')) {
      context.handle(
        _queryHashMeta,
        queryHash.isAcceptableOrUnknown(data['query_hash']!, _queryHashMeta),
      );
    } else if (isInserting) {
      context.missing(_queryHashMeta);
    }
    if (data.containsKey('channel_cid')) {
      context.handle(
        _channelCidMeta,
        channelCid.isAcceptableOrUnknown(data['channel_cid']!, _channelCidMeta),
      );
    } else if (isInserting) {
      context.missing(_channelCidMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {queryHash, channelCid};
  @override
  ChannelQueryEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelQueryEntity(
      queryHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query_hash'],
      )!,
      channelCid: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}channel_cid'],
      )!,
    );
  }

  @override
  $ChannelQueriesTable createAlias(String alias) {
    return $ChannelQueriesTable(attachedDatabase, alias);
  }
}

class ChannelQueryEntity extends DataClass implements Insertable<ChannelQueryEntity> {
  /// The unique hash of this query
  final String queryHash;

  /// The channel cid of this query
  final String channelCid;
  const ChannelQueryEntity({required this.queryHash, required this.channelCid});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['query_hash'] = Variable<String>(queryHash);
    map['channel_cid'] = Variable<String>(channelCid);
    return map;
  }

  factory ChannelQueryEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelQueryEntity(
      queryHash: serializer.fromJson<String>(json['queryHash']),
      channelCid: serializer.fromJson<String>(json['channelCid']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'queryHash': serializer.toJson<String>(queryHash),
      'channelCid': serializer.toJson<String>(channelCid),
    };
  }

  ChannelQueryEntity copyWith({String? queryHash, String? channelCid}) => ChannelQueryEntity(
    queryHash: queryHash ?? this.queryHash,
    channelCid: channelCid ?? this.channelCid,
  );
  ChannelQueryEntity copyWithCompanion(ChannelQueriesCompanion data) {
    return ChannelQueryEntity(
      queryHash: data.queryHash.present ? data.queryHash.value : this.queryHash,
      channelCid: data.channelCid.present ? data.channelCid.value : this.channelCid,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelQueryEntity(')
          ..write('queryHash: $queryHash, ')
          ..write('channelCid: $channelCid')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(queryHash, channelCid);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelQueryEntity && other.queryHash == this.queryHash && other.channelCid == this.channelCid);
}

class ChannelQueriesCompanion extends UpdateCompanion<ChannelQueryEntity> {
  final Value<String> queryHash;
  final Value<String> channelCid;
  final Value<int> rowid;
  const ChannelQueriesCompanion({
    this.queryHash = const Value.absent(),
    this.channelCid = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChannelQueriesCompanion.insert({
    required String queryHash,
    required String channelCid,
    this.rowid = const Value.absent(),
  }) : queryHash = Value(queryHash),
       channelCid = Value(channelCid);
  static Insertable<ChannelQueryEntity> custom({
    Expression<String>? queryHash,
    Expression<String>? channelCid,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (queryHash != null) 'query_hash': queryHash,
      if (channelCid != null) 'channel_cid': channelCid,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChannelQueriesCompanion copyWith({
    Value<String>? queryHash,
    Value<String>? channelCid,
    Value<int>? rowid,
  }) {
    return ChannelQueriesCompanion(
      queryHash: queryHash ?? this.queryHash,
      channelCid: channelCid ?? this.channelCid,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (queryHash.present) {
      map['query_hash'] = Variable<String>(queryHash.value);
    }
    if (channelCid.present) {
      map['channel_cid'] = Variable<String>(channelCid.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelQueriesCompanion(')
          ..write('queryHash: $queryHash, ')
          ..write('channelCid: $channelCid, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ChannelQueriesMetadataTable extends ChannelQueriesMetadata
    with TableInfo<$ChannelQueriesMetadataTable, ChannelQueryMetadataEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ChannelQueriesMetadataTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _queryHashMeta = const VerificationMeta(
    'queryHash',
  );
  @override
  late final GeneratedColumn<String> queryHash = GeneratedColumn<String>(
    'query_hash',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<ChannelFilter?, String> filter =
      GeneratedColumn<String>(
        'filter',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<ChannelFilter?>(
        $ChannelQueriesMetadataTable.$converterfiltern,
      );
  @override
  late final GeneratedColumnWithTypeConverter<List<ChannelSort>, String> sort =
      GeneratedColumn<String>(
        'sort',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<List<ChannelSort>>(
        $ChannelQueriesMetadataTable.$convertersort,
      );
  @override
  List<GeneratedColumn> get $columns => [queryHash, filter, sort];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'channel_queries_metadata';
  @override
  VerificationContext validateIntegrity(
    Insertable<ChannelQueryMetadataEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('query_hash')) {
      context.handle(
        _queryHashMeta,
        queryHash.isAcceptableOrUnknown(data['query_hash']!, _queryHashMeta),
      );
    } else if (isInserting) {
      context.missing(_queryHashMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {queryHash};
  @override
  ChannelQueryMetadataEntity map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ChannelQueryMetadataEntity(
      queryHash: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}query_hash'],
      )!,
      filter: $ChannelQueriesMetadataTable.$converterfiltern.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}filter'],
        ),
      ),
      sort: $ChannelQueriesMetadataTable.$convertersort.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}sort'],
        )!,
      ),
    );
  }

  @override
  $ChannelQueriesMetadataTable createAlias(String alias) {
    return $ChannelQueriesMetadataTable(attachedDatabase, alias);
  }

  static TypeConverter<ChannelFilter, String> $converterfilter = const FilterConverter();
  static TypeConverter<ChannelFilter?, String?> $converterfiltern = NullAwareTypeConverter.wrap($converterfilter);
  static TypeConverter<List<ChannelSort>, String> $convertersort = const ChannelSortConverter();
}

class ChannelQueryMetadataEntity extends DataClass implements Insertable<ChannelQueryMetadataEntity> {
  /// The query hash this metadata is associated with. Matches the hashes
  /// produced by `ChannelQueryDao` for predefined-filter queries.
  final String queryHash;

  /// The server-resolved filter spec to surface on offline reads.
  ///
  /// Null when the query resolved to no filter at all.
  final ChannelFilter? filter;

  /// The server-resolved sort spec to apply on offline reads.
  final List<ChannelSort> sort;
  const ChannelQueryMetadataEntity({
    required this.queryHash,
    this.filter,
    required this.sort,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['query_hash'] = Variable<String>(queryHash);
    if (!nullToAbsent || filter != null) {
      map['filter'] = Variable<String>(
        $ChannelQueriesMetadataTable.$converterfiltern.toSql(filter),
      );
    }
    {
      map['sort'] = Variable<String>(
        $ChannelQueriesMetadataTable.$convertersort.toSql(sort),
      );
    }
    return map;
  }

  factory ChannelQueryMetadataEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ChannelQueryMetadataEntity(
      queryHash: serializer.fromJson<String>(json['queryHash']),
      filter: serializer.fromJson<ChannelFilter?>(json['filter']),
      sort: serializer.fromJson<List<ChannelSort>>(json['sort']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'queryHash': serializer.toJson<String>(queryHash),
      'filter': serializer.toJson<ChannelFilter?>(filter),
      'sort': serializer.toJson<List<ChannelSort>>(sort),
    };
  }

  ChannelQueryMetadataEntity copyWith({
    String? queryHash,
    Value<ChannelFilter?> filter = const Value.absent(),
    List<ChannelSort>? sort,
  }) => ChannelQueryMetadataEntity(
    queryHash: queryHash ?? this.queryHash,
    filter: filter.present ? filter.value : this.filter,
    sort: sort ?? this.sort,
  );
  ChannelQueryMetadataEntity copyWithCompanion(
    ChannelQueriesMetadataCompanion data,
  ) {
    return ChannelQueryMetadataEntity(
      queryHash: data.queryHash.present ? data.queryHash.value : this.queryHash,
      filter: data.filter.present ? data.filter.value : this.filter,
      sort: data.sort.present ? data.sort.value : this.sort,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ChannelQueryMetadataEntity(')
          ..write('queryHash: $queryHash, ')
          ..write('filter: $filter, ')
          ..write('sort: $sort')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(queryHash, filter, sort);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ChannelQueryMetadataEntity &&
          other.queryHash == this.queryHash &&
          other.filter == this.filter &&
          other.sort == this.sort);
}

class ChannelQueriesMetadataCompanion extends UpdateCompanion<ChannelQueryMetadataEntity> {
  final Value<String> queryHash;
  final Value<ChannelFilter?> filter;
  final Value<List<ChannelSort>> sort;
  final Value<int> rowid;
  const ChannelQueriesMetadataCompanion({
    this.queryHash = const Value.absent(),
    this.filter = const Value.absent(),
    this.sort = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ChannelQueriesMetadataCompanion.insert({
    required String queryHash,
    this.filter = const Value.absent(),
    required List<ChannelSort> sort,
    this.rowid = const Value.absent(),
  }) : queryHash = Value(queryHash),
       sort = Value(sort);
  static Insertable<ChannelQueryMetadataEntity> custom({
    Expression<String>? queryHash,
    Expression<String>? filter,
    Expression<String>? sort,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (queryHash != null) 'query_hash': queryHash,
      if (filter != null) 'filter': filter,
      if (sort != null) 'sort': sort,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ChannelQueriesMetadataCompanion copyWith({
    Value<String>? queryHash,
    Value<ChannelFilter?>? filter,
    Value<List<ChannelSort>>? sort,
    Value<int>? rowid,
  }) {
    return ChannelQueriesMetadataCompanion(
      queryHash: queryHash ?? this.queryHash,
      filter: filter ?? this.filter,
      sort: sort ?? this.sort,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (queryHash.present) {
      map['query_hash'] = Variable<String>(queryHash.value);
    }
    if (filter.present) {
      map['filter'] = Variable<String>(
        $ChannelQueriesMetadataTable.$converterfiltern.toSql(filter.value),
      );
    }
    if (sort.present) {
      map['sort'] = Variable<String>(
        $ChannelQueriesMetadataTable.$convertersort.toSql(sort.value),
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ChannelQueriesMetadataCompanion(')
          ..write('queryHash: $queryHash, ')
          ..write('filter: $filter, ')
          ..write('sort: $sort, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ConnectionEventsTable extends ConnectionEvents with TableInfo<$ConnectionEventsTable, ConnectionEventEntity> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ConnectionEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
    'type',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> ownUser =
      GeneratedColumn<String>(
        'own_user',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<Map<String, dynamic>?>(
        $ConnectionEventsTable.$converterownUsern,
      );
  static const VerificationMeta _totalUnreadCountMeta = const VerificationMeta(
    'totalUnreadCount',
  );
  @override
  late final GeneratedColumn<int> totalUnreadCount = GeneratedColumn<int>(
    'total_unread_count',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _unreadChannelsMeta = const VerificationMeta(
    'unreadChannels',
  );
  @override
  late final GeneratedColumn<int> unreadChannels = GeneratedColumn<int>(
    'unread_channels',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastEventAtMeta = const VerificationMeta(
    'lastEventAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastEventAt = GeneratedColumn<DateTime>(
    'last_event_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _lastSyncAtMeta = const VerificationMeta(
    'lastSyncAt',
  );
  @override
  late final GeneratedColumn<DateTime> lastSyncAt = GeneratedColumn<DateTime>(
    'last_sync_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    type,
    ownUser,
    totalUnreadCount,
    unreadChannels,
    lastEventAt,
    lastSyncAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'connection_events';
  @override
  VerificationContext validateIntegrity(
    Insertable<ConnectionEventEntity> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('type')) {
      context.handle(
        _typeMeta,
        type.isAcceptableOrUnknown(data['type']!, _typeMeta),
      );
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('total_unread_count')) {
      context.handle(
        _totalUnreadCountMeta,
        totalUnreadCount.isAcceptableOrUnknown(
          data['total_unread_count']!,
          _totalUnreadCountMeta,
        ),
      );
    }
    if (data.containsKey('unread_channels')) {
      context.handle(
        _unreadChannelsMeta,
        unreadChannels.isAcceptableOrUnknown(
          data['unread_channels']!,
          _unreadChannelsMeta,
        ),
      );
    }
    if (data.containsKey('last_event_at')) {
      context.handle(
        _lastEventAtMeta,
        lastEventAt.isAcceptableOrUnknown(
          data['last_event_at']!,
          _lastEventAtMeta,
        ),
      );
    }
    if (data.containsKey('last_sync_at')) {
      context.handle(
        _lastSyncAtMeta,
        lastSyncAt.isAcceptableOrUnknown(
          data['last_sync_at']!,
          _lastSyncAtMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  ConnectionEventEntity map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ConnectionEventEntity(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      type: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}type'],
      )!,
      ownUser: $ConnectionEventsTable.$converterownUsern.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}own_user'],
        ),
      ),
      totalUnreadCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total_unread_count'],
      ),
      unreadChannels: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}unread_channels'],
      ),
      lastEventAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_event_at'],
      ),
      lastSyncAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}last_sync_at'],
      ),
    );
  }

  @override
  $ConnectionEventsTable createAlias(String alias) {
    return $ConnectionEventsTable(attachedDatabase, alias);
  }

  static TypeConverter<Map<String, dynamic>, String> $converterownUser = MapConverter();
  static TypeConverter<Map<String, dynamic>?, String?> $converterownUsern = NullAwareTypeConverter.wrap(
    $converterownUser,
  );
}

class ConnectionEventEntity extends DataClass implements Insertable<ConnectionEventEntity> {
  /// event id
  final int id;

  /// event type
  final String type;

  /// User object of the current user
  final Map<String, dynamic>? ownUser;

  /// The number of unread messages for current user
  final int? totalUnreadCount;

  /// User total unread channels for current user
  final int? unreadChannels;

  /// DateTime of the last event
  final DateTime? lastEventAt;

  /// DateTime of the last sync
  final DateTime? lastSyncAt;
  const ConnectionEventEntity({
    required this.id,
    required this.type,
    this.ownUser,
    this.totalUnreadCount,
    this.unreadChannels,
    this.lastEventAt,
    this.lastSyncAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['type'] = Variable<String>(type);
    if (!nullToAbsent || ownUser != null) {
      map['own_user'] = Variable<String>(
        $ConnectionEventsTable.$converterownUsern.toSql(ownUser),
      );
    }
    if (!nullToAbsent || totalUnreadCount != null) {
      map['total_unread_count'] = Variable<int>(totalUnreadCount);
    }
    if (!nullToAbsent || unreadChannels != null) {
      map['unread_channels'] = Variable<int>(unreadChannels);
    }
    if (!nullToAbsent || lastEventAt != null) {
      map['last_event_at'] = Variable<DateTime>(lastEventAt);
    }
    if (!nullToAbsent || lastSyncAt != null) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt);
    }
    return map;
  }

  factory ConnectionEventEntity.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ConnectionEventEntity(
      id: serializer.fromJson<int>(json['id']),
      type: serializer.fromJson<String>(json['type']),
      ownUser: serializer.fromJson<Map<String, dynamic>?>(json['ownUser']),
      totalUnreadCount: serializer.fromJson<int?>(json['totalUnreadCount']),
      unreadChannels: serializer.fromJson<int?>(json['unreadChannels']),
      lastEventAt: serializer.fromJson<DateTime?>(json['lastEventAt']),
      lastSyncAt: serializer.fromJson<DateTime?>(json['lastSyncAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'type': serializer.toJson<String>(type),
      'ownUser': serializer.toJson<Map<String, dynamic>?>(ownUser),
      'totalUnreadCount': serializer.toJson<int?>(totalUnreadCount),
      'unreadChannels': serializer.toJson<int?>(unreadChannels),
      'lastEventAt': serializer.toJson<DateTime?>(lastEventAt),
      'lastSyncAt': serializer.toJson<DateTime?>(lastSyncAt),
    };
  }

  ConnectionEventEntity copyWith({
    int? id,
    String? type,
    Value<Map<String, dynamic>?> ownUser = const Value.absent(),
    Value<int?> totalUnreadCount = const Value.absent(),
    Value<int?> unreadChannels = const Value.absent(),
    Value<DateTime?> lastEventAt = const Value.absent(),
    Value<DateTime?> lastSyncAt = const Value.absent(),
  }) => ConnectionEventEntity(
    id: id ?? this.id,
    type: type ?? this.type,
    ownUser: ownUser.present ? ownUser.value : this.ownUser,
    totalUnreadCount: totalUnreadCount.present ? totalUnreadCount.value : this.totalUnreadCount,
    unreadChannels: unreadChannels.present ? unreadChannels.value : this.unreadChannels,
    lastEventAt: lastEventAt.present ? lastEventAt.value : this.lastEventAt,
    lastSyncAt: lastSyncAt.present ? lastSyncAt.value : this.lastSyncAt,
  );
  ConnectionEventEntity copyWithCompanion(ConnectionEventsCompanion data) {
    return ConnectionEventEntity(
      id: data.id.present ? data.id.value : this.id,
      type: data.type.present ? data.type.value : this.type,
      ownUser: data.ownUser.present ? data.ownUser.value : this.ownUser,
      totalUnreadCount: data.totalUnreadCount.present ? data.totalUnreadCount.value : this.totalUnreadCount,
      unreadChannels: data.unreadChannels.present ? data.unreadChannels.value : this.unreadChannels,
      lastEventAt: data.lastEventAt.present ? data.lastEventAt.value : this.lastEventAt,
      lastSyncAt: data.lastSyncAt.present ? data.lastSyncAt.value : this.lastSyncAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ConnectionEventEntity(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('ownUser: $ownUser, ')
          ..write('totalUnreadCount: $totalUnreadCount, ')
          ..write('unreadChannels: $unreadChannels, ')
          ..write('lastEventAt: $lastEventAt, ')
          ..write('lastSyncAt: $lastSyncAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    type,
    ownUser,
    totalUnreadCount,
    unreadChannels,
    lastEventAt,
    lastSyncAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ConnectionEventEntity &&
          other.id == this.id &&
          other.type == this.type &&
          other.ownUser == this.ownUser &&
          other.totalUnreadCount == this.totalUnreadCount &&
          other.unreadChannels == this.unreadChannels &&
          other.lastEventAt == this.lastEventAt &&
          other.lastSyncAt == this.lastSyncAt);
}

class ConnectionEventsCompanion extends UpdateCompanion<ConnectionEventEntity> {
  final Value<int> id;
  final Value<String> type;
  final Value<Map<String, dynamic>?> ownUser;
  final Value<int?> totalUnreadCount;
  final Value<int?> unreadChannels;
  final Value<DateTime?> lastEventAt;
  final Value<DateTime?> lastSyncAt;
  const ConnectionEventsCompanion({
    this.id = const Value.absent(),
    this.type = const Value.absent(),
    this.ownUser = const Value.absent(),
    this.totalUnreadCount = const Value.absent(),
    this.unreadChannels = const Value.absent(),
    this.lastEventAt = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
  });
  ConnectionEventsCompanion.insert({
    this.id = const Value.absent(),
    required String type,
    this.ownUser = const Value.absent(),
    this.totalUnreadCount = const Value.absent(),
    this.unreadChannels = const Value.absent(),
    this.lastEventAt = const Value.absent(),
    this.lastSyncAt = const Value.absent(),
  }) : type = Value(type);
  static Insertable<ConnectionEventEntity> custom({
    Expression<int>? id,
    Expression<String>? type,
    Expression<String>? ownUser,
    Expression<int>? totalUnreadCount,
    Expression<int>? unreadChannels,
    Expression<DateTime>? lastEventAt,
    Expression<DateTime>? lastSyncAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (type != null) 'type': type,
      if (ownUser != null) 'own_user': ownUser,
      if (totalUnreadCount != null) 'total_unread_count': totalUnreadCount,
      if (unreadChannels != null) 'unread_channels': unreadChannels,
      if (lastEventAt != null) 'last_event_at': lastEventAt,
      if (lastSyncAt != null) 'last_sync_at': lastSyncAt,
    });
  }

  ConnectionEventsCompanion copyWith({
    Value<int>? id,
    Value<String>? type,
    Value<Map<String, dynamic>?>? ownUser,
    Value<int?>? totalUnreadCount,
    Value<int?>? unreadChannels,
    Value<DateTime?>? lastEventAt,
    Value<DateTime?>? lastSyncAt,
  }) {
    return ConnectionEventsCompanion(
      id: id ?? this.id,
      type: type ?? this.type,
      ownUser: ownUser ?? this.ownUser,
      totalUnreadCount: totalUnreadCount ?? this.totalUnreadCount,
      unreadChannels: unreadChannels ?? this.unreadChannels,
      lastEventAt: lastEventAt ?? this.lastEventAt,
      lastSyncAt: lastSyncAt ?? this.lastSyncAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (ownUser.present) {
      map['own_user'] = Variable<String>(
        $ConnectionEventsTable.$converterownUsern.toSql(ownUser.value),
      );
    }
    if (totalUnreadCount.present) {
      map['total_unread_count'] = Variable<int>(totalUnreadCount.value);
    }
    if (unreadChannels.present) {
      map['unread_channels'] = Variable<int>(unreadChannels.value);
    }
    if (lastEventAt.present) {
      map['last_event_at'] = Variable<DateTime>(lastEventAt.value);
    }
    if (lastSyncAt.present) {
      map['last_sync_at'] = Variable<DateTime>(lastSyncAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ConnectionEventsCompanion(')
          ..write('id: $id, ')
          ..write('type: $type, ')
          ..write('ownUser: $ownUser, ')
          ..write('totalUnreadCount: $totalUnreadCount, ')
          ..write('unreadChannels: $unreadChannels, ')
          ..write('lastEventAt: $lastEventAt, ')
          ..write('lastSyncAt: $lastSyncAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$DriftChatDatabase extends GeneratedDatabase {
  _$DriftChatDatabase(QueryExecutor e) : super(e);
  $DriftChatDatabaseManager get managers => $DriftChatDatabaseManager(this);
  late final $ChannelsTable channels = $ChannelsTable(this);
  late final $MessagesTable messages = $MessagesTable(this);
  late final $DraftMessagesTable draftMessages = $DraftMessagesTable(this);
  late final $LocationsTable locations = $LocationsTable(this);
  late final $PinnedMessagesTable pinnedMessages = $PinnedMessagesTable(this);
  late final $PollsTable polls = $PollsTable(this);
  late final $PollVotesTable pollVotes = $PollVotesTable(this);
  late final $PinnedMessageReactionsTable pinnedMessageReactions = $PinnedMessageReactionsTable(this);
  late final $ReactionsTable reactions = $ReactionsTable(this);
  late final $UsersTable users = $UsersTable(this);
  late final $MembersTable members = $MembersTable(this);
  late final $ReadsTable reads = $ReadsTable(this);
  late final $ChannelQueriesTable channelQueries = $ChannelQueriesTable(this);
  late final $ChannelQueriesMetadataTable channelQueriesMetadata = $ChannelQueriesMetadataTable(this);
  late final $ConnectionEventsTable connectionEvents = $ConnectionEventsTable(
    this,
  );
  late final Index idxMessagesChannelCid = Index(
    'idx_messages_channel_cid',
    'CREATE INDEX idx_messages_channel_cid ON messages (channel_cid)',
  );
  late final Index idxReactionsMessageId = Index(
    'idx_reactions_message_id',
    'CREATE INDEX idx_reactions_message_id ON reactions (message_id)',
  );
  late final Index idxMembersChannelCid = Index(
    'idx_members_channel_cid',
    'CREATE INDEX idx_members_channel_cid ON members (channel_cid)',
  );
  late final Index idxReadsChannelCid = Index(
    'idx_reads_channel_cid',
    'CREATE INDEX idx_reads_channel_cid ON reads (channel_cid)',
  );
  late final UserDao userDao = UserDao(this as DriftChatDatabase);
  late final ChannelDao channelDao = ChannelDao(this as DriftChatDatabase);
  late final MessageDao messageDao = MessageDao(this as DriftChatDatabase);
  late final DraftMessageDao draftMessageDao = DraftMessageDao(
    this as DriftChatDatabase,
  );
  late final LocationDao locationDao = LocationDao(this as DriftChatDatabase);
  late final PinnedMessageDao pinnedMessageDao = PinnedMessageDao(
    this as DriftChatDatabase,
  );
  late final PinnedMessageReactionDao pinnedMessageReactionDao = PinnedMessageReactionDao(this as DriftChatDatabase);
  late final MemberDao memberDao = MemberDao(this as DriftChatDatabase);
  late final PollDao pollDao = PollDao(this as DriftChatDatabase);
  late final PollVoteDao pollVoteDao = PollVoteDao(this as DriftChatDatabase);
  late final ReactionDao reactionDao = ReactionDao(this as DriftChatDatabase);
  late final ReadDao readDao = ReadDao(this as DriftChatDatabase);
  late final ChannelQueryDao channelQueryDao = ChannelQueryDao(
    this as DriftChatDatabase,
  );
  late final ConnectionEventDao connectionEventDao = ConnectionEventDao(
    this as DriftChatDatabase,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables => allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    channels,
    messages,
    draftMessages,
    locations,
    pinnedMessages,
    polls,
    pollVotes,
    pinnedMessageReactions,
    reactions,
    users,
    members,
    reads,
    channelQueries,
    channelQueriesMetadata,
    connectionEvents,
    idxMessagesChannelCid,
    idxReactionsMessageId,
    idxMembersChannelCid,
    idxReadsChannelCid,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'messages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('draft_messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('draft_messages', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('locations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'messages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('locations', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'polls',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('poll_votes', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'pinned_messages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [
        TableUpdate('pinned_message_reactions', kind: UpdateKind.delete),
      ],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'messages',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reactions', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('members', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'channels',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('reads', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$ChannelsTableCreateCompanionBuilder =
    ChannelsCompanion Function({
      required String id,
      required String type,
      required String cid,
      Value<List<String>?> ownCapabilities,
      required Map<String, dynamic> config,
      Value<bool> frozen,
      Value<DateTime?> lastMessageAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> memberCount,
      Value<int?> messageCount,
      Value<int?> activeMemberCount,
      Value<String?> createdById,
      Value<List<String>?> filterTags,
      Value<String?> team,
      Value<bool?> disabled,
      Value<bool?> hidden,
      Value<bool?> muted,
      Value<bool?> blocked,
      Value<DateTime?> truncatedAt,
      Value<String?> truncatedById,
      Value<bool?> autoTranslationEnabled,
      Value<String?> autoTranslationLanguage,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$ChannelsTableUpdateCompanionBuilder =
    ChannelsCompanion Function({
      Value<String> id,
      Value<String> type,
      Value<String> cid,
      Value<List<String>?> ownCapabilities,
      Value<Map<String, dynamic>> config,
      Value<bool> frozen,
      Value<DateTime?> lastMessageAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<DateTime?> deletedAt,
      Value<int> memberCount,
      Value<int?> messageCount,
      Value<int?> activeMemberCount,
      Value<String?> createdById,
      Value<List<String>?> filterTags,
      Value<String?> team,
      Value<bool?> disabled,
      Value<bool?> hidden,
      Value<bool?> muted,
      Value<bool?> blocked,
      Value<DateTime?> truncatedAt,
      Value<String?> truncatedById,
      Value<bool?> autoTranslationEnabled,
      Value<String?> autoTranslationLanguage,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$ChannelsTableReferences extends BaseReferences<_$DriftChatDatabase, $ChannelsTable, ChannelEntity> {
  $$ChannelsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$MessagesTable, List<MessageEntity>> _messagesRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.messages,
        aliasName: 'channels__cid__messages__channel_cid',
      );

  $$MessagesTableProcessedTableManager get messagesRefs {
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.channelCid.cid.sqlEquals($_itemColumn<String>('cid')!));

    final cache = $_typedResult.readTableOrNull(_messagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$DraftMessagesTable, List<DraftMessageEntity>> _draftMessagesRefsTable(
    _$DriftChatDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.draftMessages,
    aliasName: 'channels__cid__draft_messages__channel_cid',
  );

  $$DraftMessagesTableProcessedTableManager get draftMessagesRefs {
    final manager = $$DraftMessagesTableTableManager(
      $_db,
      $_db.draftMessages,
    ).filter((f) => f.channelCid.cid.sqlEquals($_itemColumn<String>('cid')!));

    final cache = $_typedResult.readTableOrNull(_draftMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LocationsTable, List<LocationEntity>> _locationsRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.locations,
        aliasName: 'channels__cid__locations__channel_cid',
      );

  $$LocationsTableProcessedTableManager get locationsRefs {
    final manager = $$LocationsTableTableManager(
      $_db,
      $_db.locations,
    ).filter((f) => f.channelCid.cid.sqlEquals($_itemColumn<String>('cid')!));

    final cache = $_typedResult.readTableOrNull(_locationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$MembersTable, List<MemberEntity>> _membersRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.members,
        aliasName: 'channels__cid__members__channel_cid',
      );

  $$MembersTableProcessedTableManager get membersRefs {
    final manager = $$MembersTableTableManager(
      $_db,
      $_db.members,
    ).filter((f) => f.channelCid.cid.sqlEquals($_itemColumn<String>('cid')!));

    final cache = $_typedResult.readTableOrNull(_membersRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReadsTable, List<ReadEntity>> _readsRefsTable(
    _$DriftChatDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.reads,
    aliasName: 'channels__cid__reads__channel_cid',
  );

  $$ReadsTableProcessedTableManager get readsRefs {
    final manager = $$ReadsTableTableManager(
      $_db,
      $_db.reads,
    ).filter((f) => f.channelCid.cid.sqlEquals($_itemColumn<String>('cid')!));

    final cache = $_typedResult.readTableOrNull(_readsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$ChannelsTableFilterComposer extends Composer<_$DriftChatDatabase, $ChannelsTable> {
  $$ChannelsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get cid => $composableBuilder(
    column: $table.cid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get ownCapabilities => $composableBuilder(
    column: $table.ownCapabilities,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>, Map<String, dynamic>, String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get frozen => $composableBuilder(
    column: $table.frozen,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get activeMemberCount => $composableBuilder(
    column: $table.activeMemberCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get filterTags => $composableBuilder(
    column: $table.filterTags,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get team => $composableBuilder(
    column: $table.team,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get disabled => $composableBuilder(
    column: $table.disabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get hidden => $composableBuilder(
    column: $table.hidden,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get muted => $composableBuilder(
    column: $table.muted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get blocked => $composableBuilder(
    column: $table.blocked,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get truncatedAt => $composableBuilder(
    column: $table.truncatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get truncatedById => $composableBuilder(
    column: $table.truncatedById,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get autoTranslationEnabled => $composableBuilder(
    column: $table.autoTranslationEnabled,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get autoTranslationLanguage => $composableBuilder(
    column: $table.autoTranslationLanguage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> messagesRefs(
    Expression<bool> Function($$MessagesTableFilterComposer f) f,
  ) {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> draftMessagesRefs(
    Expression<bool> Function($$DraftMessagesTableFilterComposer f) f,
  ) {
    final $$DraftMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.draftMessages,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DraftMessagesTableFilterComposer(
            $db: $db,
            $table: $db.draftMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> locationsRefs(
    Expression<bool> Function($$LocationsTableFilterComposer f) f,
  ) {
    final $$LocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableFilterComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> membersRefs(
    Expression<bool> Function($$MembersTableFilterComposer f) f,
  ) {
    final $$MembersTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableFilterComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> readsRefs(
    Expression<bool> Function($$ReadsTableFilterComposer f) f,
  ) {
    final $$ReadsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.reads,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadsTableFilterComposer(
            $db: $db,
            $table: $db.reads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableOrderingComposer extends Composer<_$DriftChatDatabase, $ChannelsTable> {
  $$ChannelsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get cid => $composableBuilder(
    column: $table.cid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownCapabilities => $composableBuilder(
    column: $table.ownCapabilities,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get config => $composableBuilder(
    column: $table.config,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get frozen => $composableBuilder(
    column: $table.frozen,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get activeMemberCount => $composableBuilder(
    column: $table.activeMemberCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filterTags => $composableBuilder(
    column: $table.filterTags,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get team => $composableBuilder(
    column: $table.team,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get disabled => $composableBuilder(
    column: $table.disabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get hidden => $composableBuilder(
    column: $table.hidden,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get muted => $composableBuilder(
    column: $table.muted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get blocked => $composableBuilder(
    column: $table.blocked,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get truncatedAt => $composableBuilder(
    column: $table.truncatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get truncatedById => $composableBuilder(
    column: $table.truncatedById,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get autoTranslationEnabled => $composableBuilder(
    column: $table.autoTranslationEnabled,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get autoTranslationLanguage => $composableBuilder(
    column: $table.autoTranslationLanguage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChannelsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $ChannelsTable> {
  $$ChannelsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get cid => $composableBuilder(column: $table.cid, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get ownCapabilities => $composableBuilder(
    column: $table.ownCapabilities,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>, String> get config =>
      $composableBuilder(column: $table.config, builder: (column) => column);

  GeneratedColumn<bool> get frozen => $composableBuilder(column: $table.frozen, builder: (column) => column);

  GeneratedColumn<DateTime> get lastMessageAt => $composableBuilder(
    column: $table.lastMessageAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<int> get memberCount => $composableBuilder(
    column: $table.memberCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get messageCount => $composableBuilder(
    column: $table.messageCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get activeMemberCount => $composableBuilder(
    column: $table.activeMemberCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get filterTags => $composableBuilder(
    column: $table.filterTags,
    builder: (column) => column,
  );

  GeneratedColumn<String> get team => $composableBuilder(column: $table.team, builder: (column) => column);

  GeneratedColumn<bool> get disabled => $composableBuilder(column: $table.disabled, builder: (column) => column);

  GeneratedColumn<bool> get hidden => $composableBuilder(column: $table.hidden, builder: (column) => column);

  GeneratedColumn<bool> get muted => $composableBuilder(column: $table.muted, builder: (column) => column);

  GeneratedColumn<bool> get blocked => $composableBuilder(column: $table.blocked, builder: (column) => column);

  GeneratedColumn<DateTime> get truncatedAt => $composableBuilder(
    column: $table.truncatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get truncatedById => $composableBuilder(
    column: $table.truncatedById,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get autoTranslationEnabled => $composableBuilder(
    column: $table.autoTranslationEnabled,
    builder: (column) => column,
  );

  GeneratedColumn<String> get autoTranslationLanguage => $composableBuilder(
    column: $table.autoTranslationLanguage,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  Expression<T> messagesRefs<T extends Object>(
    Expression<T> Function($$MessagesTableAnnotationComposer a) f,
  ) {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> draftMessagesRefs<T extends Object>(
    Expression<T> Function($$DraftMessagesTableAnnotationComposer a) f,
  ) {
    final $$DraftMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.draftMessages,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DraftMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.draftMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> locationsRefs<T extends Object>(
    Expression<T> Function($$LocationsTableAnnotationComposer a) f,
  ) {
    final $$LocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> membersRefs<T extends Object>(
    Expression<T> Function($$MembersTableAnnotationComposer a) f,
  ) {
    final $$MembersTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.members,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MembersTableAnnotationComposer(
            $db: $db,
            $table: $db.members,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> readsRefs<T extends Object>(
    Expression<T> Function($$ReadsTableAnnotationComposer a) f,
  ) {
    final $$ReadsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.cid,
      referencedTable: $db.reads,
      getReferencedColumn: (t) => t.channelCid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReadsTableAnnotationComposer(
            $db: $db,
            $table: $db.reads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$ChannelsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ChannelsTable,
          ChannelEntity,
          $$ChannelsTableFilterComposer,
          $$ChannelsTableOrderingComposer,
          $$ChannelsTableAnnotationComposer,
          $$ChannelsTableCreateCompanionBuilder,
          $$ChannelsTableUpdateCompanionBuilder,
          (ChannelEntity, $$ChannelsTableReferences),
          ChannelEntity,
          PrefetchHooks Function({
            bool messagesRefs,
            bool draftMessagesRefs,
            bool locationsRefs,
            bool membersRefs,
            bool readsRefs,
          })
        > {
  $$ChannelsTableTableManager(_$DriftChatDatabase db, $ChannelsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ChannelsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ChannelsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ChannelsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String> cid = const Value.absent(),
                Value<List<String>?> ownCapabilities = const Value.absent(),
                Value<Map<String, dynamic>> config = const Value.absent(),
                Value<bool> frozen = const Value.absent(),
                Value<DateTime?> lastMessageAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> memberCount = const Value.absent(),
                Value<int?> messageCount = const Value.absent(),
                Value<int?> activeMemberCount = const Value.absent(),
                Value<String?> createdById = const Value.absent(),
                Value<List<String>?> filterTags = const Value.absent(),
                Value<String?> team = const Value.absent(),
                Value<bool?> disabled = const Value.absent(),
                Value<bool?> hidden = const Value.absent(),
                Value<bool?> muted = const Value.absent(),
                Value<bool?> blocked = const Value.absent(),
                Value<DateTime?> truncatedAt = const Value.absent(),
                Value<String?> truncatedById = const Value.absent(),
                Value<bool?> autoTranslationEnabled = const Value.absent(),
                Value<String?> autoTranslationLanguage = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelsCompanion(
                id: id,
                type: type,
                cid: cid,
                ownCapabilities: ownCapabilities,
                config: config,
                frozen: frozen,
                lastMessageAt: lastMessageAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                memberCount: memberCount,
                messageCount: messageCount,
                activeMemberCount: activeMemberCount,
                createdById: createdById,
                filterTags: filterTags,
                team: team,
                disabled: disabled,
                hidden: hidden,
                muted: muted,
                blocked: blocked,
                truncatedAt: truncatedAt,
                truncatedById: truncatedById,
                autoTranslationEnabled: autoTranslationEnabled,
                autoTranslationLanguage: autoTranslationLanguage,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String type,
                required String cid,
                Value<List<String>?> ownCapabilities = const Value.absent(),
                required Map<String, dynamic> config,
                Value<bool> frozen = const Value.absent(),
                Value<DateTime?> lastMessageAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<int> memberCount = const Value.absent(),
                Value<int?> messageCount = const Value.absent(),
                Value<int?> activeMemberCount = const Value.absent(),
                Value<String?> createdById = const Value.absent(),
                Value<List<String>?> filterTags = const Value.absent(),
                Value<String?> team = const Value.absent(),
                Value<bool?> disabled = const Value.absent(),
                Value<bool?> hidden = const Value.absent(),
                Value<bool?> muted = const Value.absent(),
                Value<bool?> blocked = const Value.absent(),
                Value<DateTime?> truncatedAt = const Value.absent(),
                Value<String?> truncatedById = const Value.absent(),
                Value<bool?> autoTranslationEnabled = const Value.absent(),
                Value<String?> autoTranslationLanguage = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelsCompanion.insert(
                id: id,
                type: type,
                cid: cid,
                ownCapabilities: ownCapabilities,
                config: config,
                frozen: frozen,
                lastMessageAt: lastMessageAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedAt: deletedAt,
                memberCount: memberCount,
                messageCount: messageCount,
                activeMemberCount: activeMemberCount,
                createdById: createdById,
                filterTags: filterTags,
                team: team,
                disabled: disabled,
                hidden: hidden,
                muted: muted,
                blocked: blocked,
                truncatedAt: truncatedAt,
                truncatedById: truncatedById,
                autoTranslationEnabled: autoTranslationEnabled,
                autoTranslationLanguage: autoTranslationLanguage,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChannelsTable, ChannelEntity>(table),
                  $$ChannelsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                messagesRefs = false,
                draftMessagesRefs = false,
                locationsRefs = false,
                membersRefs = false,
                readsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (messagesRefs) db.messages,
                    if (draftMessagesRefs) db.draftMessages,
                    if (locationsRefs) db.locations,
                    if (membersRefs) db.members,
                    if (readsRefs) db.reads,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (messagesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChannelEntity,
                          $ChannelsTable,
                          MessageEntity,
                          $MessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences._messagesRefsTable(db),
                          managerFromTypedResult: (p0) => $$ChannelsTableReferences(
                            db,
                            table,
                            p0,
                          ).messagesRefs,
                          currentColumn: 'cid',
                          referencedColumn: 'channel_cid',
                          typedResults: items,
                        ),
                      if (draftMessagesRefs)
                        await $_getPrefetchedDataByColumns<
                          ChannelEntity,
                          $ChannelsTable,
                          DraftMessageEntity,
                          $DraftMessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences._draftMessagesRefsTable(db),
                          managerFromTypedResult: (p0) => $$ChannelsTableReferences(
                            db,
                            table,
                            p0,
                          ).draftMessagesRefs,
                          currentColumn: 'cid',
                          referencedColumn: 'channel_cid',
                          typedResults: items,
                        ),
                      if (locationsRefs)
                        await $_getPrefetchedDataByColumns<
                          ChannelEntity,
                          $ChannelsTable,
                          LocationEntity,
                          $LocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences._locationsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ChannelsTableReferences(
                            db,
                            table,
                            p0,
                          ).locationsRefs,
                          currentColumn: 'cid',
                          referencedColumn: 'channel_cid',
                          typedResults: items,
                        ),
                      if (membersRefs)
                        await $_getPrefetchedDataByColumns<ChannelEntity, $ChannelsTable, MemberEntity, $MembersTable>(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences._membersRefsTable(db),
                          managerFromTypedResult: (p0) => $$ChannelsTableReferences(
                            db,
                            table,
                            p0,
                          ).membersRefs,
                          currentColumn: 'cid',
                          referencedColumn: 'channel_cid',
                          typedResults: items,
                        ),
                      if (readsRefs)
                        await $_getPrefetchedDataByColumns<ChannelEntity, $ChannelsTable, ReadEntity, $ReadsTable>(
                          currentTable: table,
                          referencedTable: $$ChannelsTableReferences._readsRefsTable(db),
                          managerFromTypedResult: (p0) => $$ChannelsTableReferences(
                            db,
                            table,
                            p0,
                          ).readsRefs,
                          currentColumn: 'cid',
                          referencedColumn: 'channel_cid',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$ChannelsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ChannelsTable,
      ChannelEntity,
      $$ChannelsTableFilterComposer,
      $$ChannelsTableOrderingComposer,
      $$ChannelsTableAnnotationComposer,
      $$ChannelsTableCreateCompanionBuilder,
      $$ChannelsTableUpdateCompanionBuilder,
      (ChannelEntity, $$ChannelsTableReferences),
      ChannelEntity,
      PrefetchHooks Function({
        bool messagesRefs,
        bool draftMessagesRefs,
        bool locationsRefs,
        bool membersRefs,
        bool readsRefs,
      })
    >;
typedef $$MessagesTableCreateCompanionBuilder =
    MessagesCompanion Function({
      required String id,
      Value<String?> messageText,
      required List<String> attachments,
      required String state,
      Value<String> type,
      Value<bool?> mentionedChannel,
      Value<List<String>?> mentionedGroupIds,
      Value<List<String>?> mentionedGroups,
      Value<bool?> mentionedHere,
      Value<List<String>?> mentionedRoles,
      required List<String> mentionedUsers,
      Value<Map<String, ReactionGroup>?> reactionGroups,
      Value<Map<MessageMarkType, MarkGroup>?> markGroups,
      Value<List<String>?> ownMarks,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<int?> replyCount,
      Value<bool?> showInChannel,
      Value<bool> shadowed,
      Value<bool> silent,
      Value<String?> command,
      Value<DateTime?> localCreatedAt,
      Value<DateTime?> remoteCreatedAt,
      Value<DateTime?> localUpdatedAt,
      Value<DateTime?> remoteUpdatedAt,
      Value<DateTime?> localDeletedAt,
      Value<DateTime?> remoteDeletedAt,
      Value<bool?> deletedForMe,
      Value<DateTime?> messageTextUpdatedAt,
      Value<String?> userId,
      Value<String?> channelRole,
      Value<bool> pinned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> pinExpires,
      Value<String?> pinnedByUserId,
      required String channelCid,
      Value<Map<String, String>?> i18n,
      Value<List<String>?> restrictedVisibility,
      Value<String?> html,
      Value<String?> mml,
      Value<int?> deletedReplyCount,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$MessagesTableUpdateCompanionBuilder =
    MessagesCompanion Function({
      Value<String> id,
      Value<String?> messageText,
      Value<List<String>> attachments,
      Value<String> state,
      Value<String> type,
      Value<bool?> mentionedChannel,
      Value<List<String>?> mentionedGroupIds,
      Value<List<String>?> mentionedGroups,
      Value<bool?> mentionedHere,
      Value<List<String>?> mentionedRoles,
      Value<List<String>> mentionedUsers,
      Value<Map<String, ReactionGroup>?> reactionGroups,
      Value<Map<MessageMarkType, MarkGroup>?> markGroups,
      Value<List<String>?> ownMarks,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<int?> replyCount,
      Value<bool?> showInChannel,
      Value<bool> shadowed,
      Value<bool> silent,
      Value<String?> command,
      Value<DateTime?> localCreatedAt,
      Value<DateTime?> remoteCreatedAt,
      Value<DateTime?> localUpdatedAt,
      Value<DateTime?> remoteUpdatedAt,
      Value<DateTime?> localDeletedAt,
      Value<DateTime?> remoteDeletedAt,
      Value<bool?> deletedForMe,
      Value<DateTime?> messageTextUpdatedAt,
      Value<String?> userId,
      Value<String?> channelRole,
      Value<bool> pinned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> pinExpires,
      Value<String?> pinnedByUserId,
      Value<String> channelCid,
      Value<Map<String, String>?> i18n,
      Value<List<String>?> restrictedVisibility,
      Value<String?> html,
      Value<String?> mml,
      Value<int?> deletedReplyCount,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$MessagesTableReferences extends BaseReferences<_$DriftChatDatabase, $MessagesTable, MessageEntity> {
  $$MessagesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelCidTable(_$DriftChatDatabase db) =>
      db.channels.createAlias('messages__channel_cid__channels__cid');

  $$ChannelsTableProcessedTableManager get channelCid {
    final $_column = $_itemColumn<String>('channel_cid')!;

    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.cid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelCidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$DraftMessagesTable, List<DraftMessageEntity>> _draftMessagesRefsTable(
    _$DriftChatDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.draftMessages,
    aliasName: 'messages__id__draft_messages__parent_id',
  );

  $$DraftMessagesTableProcessedTableManager get draftMessagesRefs {
    final manager = $$DraftMessagesTableTableManager(
      $_db,
      $_db.draftMessages,
    ).filter((f) => f.parentId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_draftMessagesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$LocationsTable, List<LocationEntity>> _locationsRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.locations,
        aliasName: 'messages__id__locations__message_id',
      );

  $$LocationsTableProcessedTableManager get locationsRefs {
    final manager = $$LocationsTableTableManager(
      $_db,
      $_db.locations,
    ).filter((f) => f.messageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_locationsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ReactionsTable, List<ReactionEntity>> _reactionsRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.reactions,
        aliasName: 'messages__id__reactions__message_id',
      );

  $$ReactionsTableProcessedTableManager get reactionsRefs {
    final manager = $$ReactionsTableTableManager(
      $_db,
      $_db.reactions,
    ).filter((f) => f.messageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reactionsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$MessagesTableFilterComposer extends Composer<_$DriftChatDatabase, $MessagesTable> {
  $$MessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, ReactionGroup>?, Map<String, ReactionGroup>, String> get reactionGroups =>
      $composableBuilder(
        column: $table.reactionGroups,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Map<MessageMarkType, MarkGroup>?, Map<MessageMarkType, MarkGroup>, String>
  get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get ownMarks => $composableBuilder(
    column: $table.ownMarks,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shadowed => $composableBuilder(
    column: $table.shadowed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get i18n => $composableBuilder(
    column: $table.i18n,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get html => $composableBuilder(
    column: $table.html,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mml => $composableBuilder(
    column: $table.mml,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ChannelsTableFilterComposer get channelCid {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> draftMessagesRefs(
    Expression<bool> Function($$DraftMessagesTableFilterComposer f) f,
  ) {
    final $$DraftMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.draftMessages,
      getReferencedColumn: (t) => t.parentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DraftMessagesTableFilterComposer(
            $db: $db,
            $table: $db.draftMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> locationsRefs(
    Expression<bool> Function($$LocationsTableFilterComposer f) f,
  ) {
    final $$LocationsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableFilterComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reactionsRefs(
    Expression<bool> Function($$ReactionsTableFilterComposer f) f,
  ) {
    final $$ReactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reactions,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReactionsTableFilterComposer(
            $db: $db,
            $table: $db.reactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MessagesTableOrderingComposer extends Composer<_$DriftChatDatabase, $MessagesTable> {
  $$MessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reactionGroups => $composableBuilder(
    column: $table.reactionGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownMarks => $composableBuilder(
    column: $table.ownMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shadowed => $composableBuilder(
    column: $table.shadowed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get i18n => $composableBuilder(
    column: $table.i18n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get html => $composableBuilder(
    column: $table.html,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mml => $composableBuilder(
    column: $table.mml,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelCid {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MessagesTableAnnotationComposer extends Composer<_$DriftChatDatabase, $MessagesTable> {
  $$MessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state => $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, ReactionGroup>?, String> get reactionGroups => $composableBuilder(
    column: $table.reactionGroups,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<MessageMarkType, MarkGroup>?, String> get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get ownMarks =>
      $composableBuilder(column: $table.ownMarks, builder: (column) => column);

  GeneratedColumn<String> get parentId => $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pollId => $composableBuilder(column: $table.pollId, builder: (column) => column);

  GeneratedColumn<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shadowed => $composableBuilder(column: $table.shadowed, builder: (column) => column);

  GeneratedColumn<bool> get silent => $composableBuilder(column: $table.silent, builder: (column) => column);

  GeneratedColumn<String> get command => $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pinned => $composableBuilder(column: $table.pinned, builder: (column) => column);

  GeneratedColumn<DateTime> get pinnedAt => $composableBuilder(column: $table.pinnedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get i18n =>
      $composableBuilder(column: $table.i18n, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => column,
  );

  GeneratedColumn<String> get html => $composableBuilder(column: $table.html, builder: (column) => column);

  GeneratedColumn<String> get mml => $composableBuilder(column: $table.mml, builder: (column) => column);

  GeneratedColumn<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  $$ChannelsTableAnnotationComposer get channelCid {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> draftMessagesRefs<T extends Object>(
    Expression<T> Function($$DraftMessagesTableAnnotationComposer a) f,
  ) {
    final $$DraftMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.draftMessages,
      getReferencedColumn: (t) => t.parentId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$DraftMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.draftMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> locationsRefs<T extends Object>(
    Expression<T> Function($$LocationsTableAnnotationComposer a) f,
  ) {
    final $$LocationsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locations,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationsTableAnnotationComposer(
            $db: $db,
            $table: $db.locations,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reactionsRefs<T extends Object>(
    Expression<T> Function($$ReactionsTableAnnotationComposer a) f,
  ) {
    final $$ReactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reactions,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ReactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.reactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$MessagesTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $MessagesTable,
          MessageEntity,
          $$MessagesTableFilterComposer,
          $$MessagesTableOrderingComposer,
          $$MessagesTableAnnotationComposer,
          $$MessagesTableCreateCompanionBuilder,
          $$MessagesTableUpdateCompanionBuilder,
          (MessageEntity, $$MessagesTableReferences),
          MessageEntity,
          PrefetchHooks Function({
            bool channelCid,
            bool draftMessagesRefs,
            bool locationsRefs,
            bool reactionsRefs,
          })
        > {
  $$MessagesTableTableManager(_$DriftChatDatabase db, $MessagesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$MessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$MessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$MessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> messageText = const Value.absent(),
                Value<List<String>> attachments = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool?> mentionedChannel = const Value.absent(),
                Value<List<String>?> mentionedGroupIds = const Value.absent(),
                Value<List<String>?> mentionedGroups = const Value.absent(),
                Value<bool?> mentionedHere = const Value.absent(),
                Value<List<String>?> mentionedRoles = const Value.absent(),
                Value<List<String>> mentionedUsers = const Value.absent(),
                Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
                Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
                Value<List<String>?> ownMarks = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<int?> replyCount = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<bool> shadowed = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<DateTime?> localCreatedAt = const Value.absent(),
                Value<DateTime?> remoteCreatedAt = const Value.absent(),
                Value<DateTime?> localUpdatedAt = const Value.absent(),
                Value<DateTime?> remoteUpdatedAt = const Value.absent(),
                Value<DateTime?> localDeletedAt = const Value.absent(),
                Value<DateTime?> remoteDeletedAt = const Value.absent(),
                Value<bool?> deletedForMe = const Value.absent(),
                Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> channelRole = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> pinExpires = const Value.absent(),
                Value<String?> pinnedByUserId = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<Map<String, String>?> i18n = const Value.absent(),
                Value<List<String>?> restrictedVisibility = const Value.absent(),
                Value<String?> html = const Value.absent(),
                Value<String?> mml = const Value.absent(),
                Value<int?> deletedReplyCount = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessagesCompanion(
                id: id,
                messageText: messageText,
                attachments: attachments,
                state: state,
                type: type,
                mentionedChannel: mentionedChannel,
                mentionedGroupIds: mentionedGroupIds,
                mentionedGroups: mentionedGroups,
                mentionedHere: mentionedHere,
                mentionedRoles: mentionedRoles,
                mentionedUsers: mentionedUsers,
                reactionGroups: reactionGroups,
                markGroups: markGroups,
                ownMarks: ownMarks,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                replyCount: replyCount,
                showInChannel: showInChannel,
                shadowed: shadowed,
                silent: silent,
                command: command,
                localCreatedAt: localCreatedAt,
                remoteCreatedAt: remoteCreatedAt,
                localUpdatedAt: localUpdatedAt,
                remoteUpdatedAt: remoteUpdatedAt,
                localDeletedAt: localDeletedAt,
                remoteDeletedAt: remoteDeletedAt,
                deletedForMe: deletedForMe,
                messageTextUpdatedAt: messageTextUpdatedAt,
                userId: userId,
                channelRole: channelRole,
                pinned: pinned,
                pinnedAt: pinnedAt,
                pinExpires: pinExpires,
                pinnedByUserId: pinnedByUserId,
                channelCid: channelCid,
                i18n: i18n,
                restrictedVisibility: restrictedVisibility,
                html: html,
                mml: mml,
                deletedReplyCount: deletedReplyCount,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> messageText = const Value.absent(),
                required List<String> attachments,
                required String state,
                Value<String> type = const Value.absent(),
                Value<bool?> mentionedChannel = const Value.absent(),
                Value<List<String>?> mentionedGroupIds = const Value.absent(),
                Value<List<String>?> mentionedGroups = const Value.absent(),
                Value<bool?> mentionedHere = const Value.absent(),
                Value<List<String>?> mentionedRoles = const Value.absent(),
                required List<String> mentionedUsers,
                Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
                Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
                Value<List<String>?> ownMarks = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<int?> replyCount = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<bool> shadowed = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<DateTime?> localCreatedAt = const Value.absent(),
                Value<DateTime?> remoteCreatedAt = const Value.absent(),
                Value<DateTime?> localUpdatedAt = const Value.absent(),
                Value<DateTime?> remoteUpdatedAt = const Value.absent(),
                Value<DateTime?> localDeletedAt = const Value.absent(),
                Value<DateTime?> remoteDeletedAt = const Value.absent(),
                Value<bool?> deletedForMe = const Value.absent(),
                Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> channelRole = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> pinExpires = const Value.absent(),
                Value<String?> pinnedByUserId = const Value.absent(),
                required String channelCid,
                Value<Map<String, String>?> i18n = const Value.absent(),
                Value<List<String>?> restrictedVisibility = const Value.absent(),
                Value<String?> html = const Value.absent(),
                Value<String?> mml = const Value.absent(),
                Value<int?> deletedReplyCount = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MessagesCompanion.insert(
                id: id,
                messageText: messageText,
                attachments: attachments,
                state: state,
                type: type,
                mentionedChannel: mentionedChannel,
                mentionedGroupIds: mentionedGroupIds,
                mentionedGroups: mentionedGroups,
                mentionedHere: mentionedHere,
                mentionedRoles: mentionedRoles,
                mentionedUsers: mentionedUsers,
                reactionGroups: reactionGroups,
                markGroups: markGroups,
                ownMarks: ownMarks,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                replyCount: replyCount,
                showInChannel: showInChannel,
                shadowed: shadowed,
                silent: silent,
                command: command,
                localCreatedAt: localCreatedAt,
                remoteCreatedAt: remoteCreatedAt,
                localUpdatedAt: localUpdatedAt,
                remoteUpdatedAt: remoteUpdatedAt,
                localDeletedAt: localDeletedAt,
                remoteDeletedAt: remoteDeletedAt,
                deletedForMe: deletedForMe,
                messageTextUpdatedAt: messageTextUpdatedAt,
                userId: userId,
                channelRole: channelRole,
                pinned: pinned,
                pinnedAt: pinnedAt,
                pinExpires: pinExpires,
                pinnedByUserId: pinnedByUserId,
                channelCid: channelCid,
                i18n: i18n,
                restrictedVisibility: restrictedVisibility,
                html: html,
                mml: mml,
                deletedReplyCount: deletedReplyCount,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MessagesTable, MessageEntity>(table),
                  $$MessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                channelCid = false,
                draftMessagesRefs = false,
                locationsRefs = false,
                reactionsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (draftMessagesRefs) db.draftMessages,
                    if (locationsRefs) db.locations,
                    if (reactionsRefs) db.reactions,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (channelCid) {
                          state =
                              state.withJoin(
                                    currentTable: table,
                                    currentColumn: table.channelCid,
                                    referencedTable: $$MessagesTableReferences._channelCidTable(db),
                                    referencedColumn: $$MessagesTableReferences._channelCidTable(db).cid,
                                  )
                                  as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (draftMessagesRefs)
                        await $_getPrefetchedDataByColumns<
                          MessageEntity,
                          $MessagesTable,
                          DraftMessageEntity,
                          $DraftMessagesTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessagesTableReferences._draftMessagesRefsTable(db),
                          managerFromTypedResult: (p0) => $$MessagesTableReferences(
                            db,
                            table,
                            p0,
                          ).draftMessagesRefs,
                          currentColumn: 'id',
                          referencedColumn: 'parent_id',
                          typedResults: items,
                        ),
                      if (locationsRefs)
                        await $_getPrefetchedDataByColumns<
                          MessageEntity,
                          $MessagesTable,
                          LocationEntity,
                          $LocationsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessagesTableReferences._locationsRefsTable(db),
                          managerFromTypedResult: (p0) => $$MessagesTableReferences(
                            db,
                            table,
                            p0,
                          ).locationsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'message_id',
                          typedResults: items,
                        ),
                      if (reactionsRefs)
                        await $_getPrefetchedDataByColumns<
                          MessageEntity,
                          $MessagesTable,
                          ReactionEntity,
                          $ReactionsTable
                        >(
                          currentTable: table,
                          referencedTable: $$MessagesTableReferences._reactionsRefsTable(db),
                          managerFromTypedResult: (p0) => $$MessagesTableReferences(
                            db,
                            table,
                            p0,
                          ).reactionsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'message_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$MessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $MessagesTable,
      MessageEntity,
      $$MessagesTableFilterComposer,
      $$MessagesTableOrderingComposer,
      $$MessagesTableAnnotationComposer,
      $$MessagesTableCreateCompanionBuilder,
      $$MessagesTableUpdateCompanionBuilder,
      (MessageEntity, $$MessagesTableReferences),
      MessageEntity,
      PrefetchHooks Function({
        bool channelCid,
        bool draftMessagesRefs,
        bool locationsRefs,
        bool reactionsRefs,
      })
    >;
typedef $$DraftMessagesTableCreateCompanionBuilder =
    DraftMessagesCompanion Function({
      required String id,
      Value<String?> messageText,
      required List<String> attachments,
      Value<String> type,
      required List<String> mentionedUsers,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<bool?> showInChannel,
      Value<String?> command,
      Value<bool> silent,
      Value<DateTime> createdAt,
      required String channelCid,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$DraftMessagesTableUpdateCompanionBuilder =
    DraftMessagesCompanion Function({
      Value<String> id,
      Value<String?> messageText,
      Value<List<String>> attachments,
      Value<String> type,
      Value<List<String>> mentionedUsers,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<bool?> showInChannel,
      Value<String?> command,
      Value<bool> silent,
      Value<DateTime> createdAt,
      Value<String> channelCid,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$DraftMessagesTableReferences
    extends BaseReferences<_$DriftChatDatabase, $DraftMessagesTable, DraftMessageEntity> {
  $$DraftMessagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $MessagesTable _parentIdTable(_$DriftChatDatabase db) =>
      db.messages.createAlias('draft_messages__parent_id__messages__id');

  $$MessagesTableProcessedTableManager? get parentId {
    final $_column = $_itemColumn<String>('parent_id');
    if ($_column == null) return null;
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_parentIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $ChannelsTable _channelCidTable(_$DriftChatDatabase db) =>
      db.channels.createAlias('draft_messages__channel_cid__channels__cid');

  $$ChannelsTableProcessedTableManager get channelCid {
    final $_column = $_itemColumn<String>('channel_cid')!;

    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.cid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelCidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$DraftMessagesTableFilterComposer extends Composer<_$DriftChatDatabase, $DraftMessagesTable> {
  $$DraftMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$MessagesTableFilterComposer get parentId {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChannelsTableFilterComposer get channelCid {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DraftMessagesTableOrderingComposer extends Composer<_$DriftChatDatabase, $DraftMessagesTable> {
  $$DraftMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessagesTableOrderingComposer get parentId {
    final $$MessagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableOrderingComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChannelsTableOrderingComposer get channelCid {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DraftMessagesTableAnnotationComposer extends Composer<_$DriftChatDatabase, $DraftMessagesTable> {
  $$DraftMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => column,
  );

  GeneratedColumn<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pollId => $composableBuilder(column: $table.pollId, builder: (column) => column);

  GeneratedColumn<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => column,
  );

  GeneratedColumn<String> get command => $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<bool> get silent => $composableBuilder(column: $table.silent, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  $$MessagesTableAnnotationComposer get parentId {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.parentId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$ChannelsTableAnnotationComposer get channelCid {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$DraftMessagesTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $DraftMessagesTable,
          DraftMessageEntity,
          $$DraftMessagesTableFilterComposer,
          $$DraftMessagesTableOrderingComposer,
          $$DraftMessagesTableAnnotationComposer,
          $$DraftMessagesTableCreateCompanionBuilder,
          $$DraftMessagesTableUpdateCompanionBuilder,
          (DraftMessageEntity, $$DraftMessagesTableReferences),
          DraftMessageEntity,
          PrefetchHooks Function({bool parentId, bool channelCid})
        > {
  $$DraftMessagesTableTableManager(
    _$DriftChatDatabase db,
    $DraftMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$DraftMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$DraftMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$DraftMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> messageText = const Value.absent(),
                Value<List<String>> attachments = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<List<String>> mentionedUsers = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftMessagesCompanion(
                id: id,
                messageText: messageText,
                attachments: attachments,
                type: type,
                mentionedUsers: mentionedUsers,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                showInChannel: showInChannel,
                command: command,
                silent: silent,
                createdAt: createdAt,
                channelCid: channelCid,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> messageText = const Value.absent(),
                required List<String> attachments,
                Value<String> type = const Value.absent(),
                required List<String> mentionedUsers,
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                required String channelCid,
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => DraftMessagesCompanion.insert(
                id: id,
                messageText: messageText,
                attachments: attachments,
                type: type,
                mentionedUsers: mentionedUsers,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                showInChannel: showInChannel,
                command: command,
                silent: silent,
                createdAt: createdAt,
                channelCid: channelCid,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$DraftMessagesTable, DraftMessageEntity>(table),
                  $$DraftMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({parentId = false, channelCid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (parentId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.parentId,
                                referencedTable: $$DraftMessagesTableReferences._parentIdTable(db),
                                referencedColumn: $$DraftMessagesTableReferences._parentIdTable(db).id,
                              )
                              as T;
                    }
                    if (channelCid) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.channelCid,
                                referencedTable: $$DraftMessagesTableReferences._channelCidTable(db),
                                referencedColumn: $$DraftMessagesTableReferences._channelCidTable(db).cid,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$DraftMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $DraftMessagesTable,
      DraftMessageEntity,
      $$DraftMessagesTableFilterComposer,
      $$DraftMessagesTableOrderingComposer,
      $$DraftMessagesTableAnnotationComposer,
      $$DraftMessagesTableCreateCompanionBuilder,
      $$DraftMessagesTableUpdateCompanionBuilder,
      (DraftMessageEntity, $$DraftMessagesTableReferences),
      DraftMessageEntity,
      PrefetchHooks Function({bool parentId, bool channelCid})
    >;
typedef $$LocationsTableCreateCompanionBuilder =
    LocationsCompanion Function({
      Value<String?> channelCid,
      Value<String?> messageId,
      Value<String?> userId,
      required double latitude,
      required double longitude,
      Value<String?> createdByDeviceId,
      Value<DateTime?> endAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$LocationsTableUpdateCompanionBuilder =
    LocationsCompanion Function({
      Value<String?> channelCid,
      Value<String?> messageId,
      Value<String?> userId,
      Value<double> latitude,
      Value<double> longitude,
      Value<String?> createdByDeviceId,
      Value<DateTime?> endAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$LocationsTableReferences extends BaseReferences<_$DriftChatDatabase, $LocationsTable, LocationEntity> {
  $$LocationsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelCidTable(_$DriftChatDatabase db) =>
      db.channels.createAlias('locations__channel_cid__channels__cid');

  $$ChannelsTableProcessedTableManager? get channelCid {
    final $_column = $_itemColumn<String>('channel_cid');
    if ($_column == null) return null;
    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.cid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelCidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $MessagesTable _messageIdTable(_$DriftChatDatabase db) =>
      db.messages.createAlias('locations__message_id__messages__id');

  $$MessagesTableProcessedTableManager? get messageId {
    final $_column = $_itemColumn<String>('message_id');
    if ($_column == null) return null;
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocationsTableFilterComposer extends Composer<_$DriftChatDatabase, $LocationsTable> {
  $$LocationsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdByDeviceId => $composableBuilder(
    column: $table.createdByDeviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$ChannelsTableFilterComposer get channelCid {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MessagesTableFilterComposer get messageId {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationsTableOrderingComposer extends Composer<_$DriftChatDatabase, $LocationsTable> {
  $$LocationsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdByDeviceId => $composableBuilder(
    column: $table.createdByDeviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get endAt => $composableBuilder(
    column: $table.endAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelCid {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MessagesTableOrderingComposer get messageId {
    final $$MessagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableOrderingComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $LocationsTable> {
  $$LocationsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<double> get latitude => $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude => $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<String> get createdByDeviceId => $composableBuilder(
    column: $table.createdByDeviceId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get endAt => $composableBuilder(column: $table.endAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$ChannelsTableAnnotationComposer get channelCid {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$MessagesTableAnnotationComposer get messageId {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $LocationsTable,
          LocationEntity,
          $$LocationsTableFilterComposer,
          $$LocationsTableOrderingComposer,
          $$LocationsTableAnnotationComposer,
          $$LocationsTableCreateCompanionBuilder,
          $$LocationsTableUpdateCompanionBuilder,
          (LocationEntity, $$LocationsTableReferences),
          LocationEntity,
          PrefetchHooks Function({bool channelCid, bool messageId})
        > {
  $$LocationsTableTableManager(_$DriftChatDatabase db, $LocationsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$LocationsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$LocationsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$LocationsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> channelCid = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<String?> createdByDeviceId = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocationsCompanion(
                channelCid: channelCid,
                messageId: messageId,
                userId: userId,
                latitude: latitude,
                longitude: longitude,
                createdByDeviceId: createdByDeviceId,
                endAt: endAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> channelCid = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                required double latitude,
                required double longitude,
                Value<String?> createdByDeviceId = const Value.absent(),
                Value<DateTime?> endAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocationsCompanion.insert(
                channelCid: channelCid,
                messageId: messageId,
                userId: userId,
                latitude: latitude,
                longitude: longitude,
                createdByDeviceId: createdByDeviceId,
                endAt: endAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocationsTable, LocationEntity>(table),
                  $$LocationsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelCid = false, messageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (channelCid) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.channelCid,
                                referencedTable: $$LocationsTableReferences._channelCidTable(db),
                                referencedColumn: $$LocationsTableReferences._channelCidTable(db).cid,
                              )
                              as T;
                    }
                    if (messageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.messageId,
                                referencedTable: $$LocationsTableReferences._messageIdTable(db),
                                referencedColumn: $$LocationsTableReferences._messageIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LocationsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $LocationsTable,
      LocationEntity,
      $$LocationsTableFilterComposer,
      $$LocationsTableOrderingComposer,
      $$LocationsTableAnnotationComposer,
      $$LocationsTableCreateCompanionBuilder,
      $$LocationsTableUpdateCompanionBuilder,
      (LocationEntity, $$LocationsTableReferences),
      LocationEntity,
      PrefetchHooks Function({bool channelCid, bool messageId})
    >;
typedef $$PinnedMessagesTableCreateCompanionBuilder =
    PinnedMessagesCompanion Function({
      required String id,
      Value<String?> messageText,
      required List<String> attachments,
      required String state,
      Value<String> type,
      Value<bool?> mentionedChannel,
      Value<List<String>?> mentionedGroupIds,
      Value<List<String>?> mentionedGroups,
      Value<bool?> mentionedHere,
      Value<List<String>?> mentionedRoles,
      required List<String> mentionedUsers,
      Value<Map<String, ReactionGroup>?> reactionGroups,
      Value<Map<MessageMarkType, MarkGroup>?> markGroups,
      Value<List<String>?> ownMarks,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<int?> replyCount,
      Value<bool?> showInChannel,
      Value<bool> shadowed,
      Value<bool> silent,
      Value<String?> command,
      Value<DateTime?> localCreatedAt,
      Value<DateTime?> remoteCreatedAt,
      Value<DateTime?> localUpdatedAt,
      Value<DateTime?> remoteUpdatedAt,
      Value<DateTime?> localDeletedAt,
      Value<DateTime?> remoteDeletedAt,
      Value<bool?> deletedForMe,
      Value<DateTime?> messageTextUpdatedAt,
      Value<String?> userId,
      Value<String?> channelRole,
      Value<bool> pinned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> pinExpires,
      Value<String?> pinnedByUserId,
      required String channelCid,
      Value<Map<String, String>?> i18n,
      Value<List<String>?> restrictedVisibility,
      Value<String?> html,
      Value<String?> mml,
      Value<int?> deletedReplyCount,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$PinnedMessagesTableUpdateCompanionBuilder =
    PinnedMessagesCompanion Function({
      Value<String> id,
      Value<String?> messageText,
      Value<List<String>> attachments,
      Value<String> state,
      Value<String> type,
      Value<bool?> mentionedChannel,
      Value<List<String>?> mentionedGroupIds,
      Value<List<String>?> mentionedGroups,
      Value<bool?> mentionedHere,
      Value<List<String>?> mentionedRoles,
      Value<List<String>> mentionedUsers,
      Value<Map<String, ReactionGroup>?> reactionGroups,
      Value<Map<MessageMarkType, MarkGroup>?> markGroups,
      Value<List<String>?> ownMarks,
      Value<String?> parentId,
      Value<String?> quotedMessageId,
      Value<String?> pollId,
      Value<int?> replyCount,
      Value<bool?> showInChannel,
      Value<bool> shadowed,
      Value<bool> silent,
      Value<String?> command,
      Value<DateTime?> localCreatedAt,
      Value<DateTime?> remoteCreatedAt,
      Value<DateTime?> localUpdatedAt,
      Value<DateTime?> remoteUpdatedAt,
      Value<DateTime?> localDeletedAt,
      Value<DateTime?> remoteDeletedAt,
      Value<bool?> deletedForMe,
      Value<DateTime?> messageTextUpdatedAt,
      Value<String?> userId,
      Value<String?> channelRole,
      Value<bool> pinned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> pinExpires,
      Value<String?> pinnedByUserId,
      Value<String> channelCid,
      Value<Map<String, String>?> i18n,
      Value<List<String>?> restrictedVisibility,
      Value<String?> html,
      Value<String?> mml,
      Value<int?> deletedReplyCount,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$PinnedMessagesTableReferences
    extends BaseReferences<_$DriftChatDatabase, $PinnedMessagesTable, PinnedMessageEntity> {
  $$PinnedMessagesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PinnedMessageReactionsTable, List<PinnedMessageReactionEntity>>
  _pinnedMessageReactionsRefsTable(_$DriftChatDatabase db) => MultiTypedResultKey.fromTable(
    db.pinnedMessageReactions,
    aliasName: 'pinned_messages__id__pinned_message_reactions__message_id',
  );

  $$PinnedMessageReactionsTableProcessedTableManager get pinnedMessageReactionsRefs {
    final manager = $$PinnedMessageReactionsTableTableManager(
      $_db,
      $_db.pinnedMessageReactions,
    ).filter((f) => f.messageId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _pinnedMessageReactionsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PinnedMessagesTableFilterComposer extends Composer<_$DriftChatDatabase, $PinnedMessagesTable> {
  $$PinnedMessagesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, ReactionGroup>?, Map<String, ReactionGroup>, String> get reactionGroups =>
      $composableBuilder(
        column: $table.reactionGroups,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<Map<MessageMarkType, MarkGroup>?, Map<MessageMarkType, MarkGroup>, String>
  get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get ownMarks => $composableBuilder(
    column: $table.ownMarks,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shadowed => $composableBuilder(
    column: $table.shadowed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get i18n => $composableBuilder(
    column: $table.i18n,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>?, List<String>, String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get html => $composableBuilder(
    column: $table.html,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get mml => $composableBuilder(
    column: $table.mml,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> pinnedMessageReactionsRefs(
    Expression<bool> Function($$PinnedMessageReactionsTableFilterComposer f) f,
  ) {
    final $$PinnedMessageReactionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pinnedMessageReactions,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PinnedMessageReactionsTableFilterComposer(
            $db: $db,
            $table: $db.pinnedMessageReactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PinnedMessagesTableOrderingComposer extends Composer<_$DriftChatDatabase, $PinnedMessagesTable> {
  $$PinnedMessagesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reactionGroups => $composableBuilder(
    column: $table.reactionGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownMarks => $composableBuilder(
    column: $table.ownMarks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parentId => $composableBuilder(
    column: $table.parentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pollId => $composableBuilder(
    column: $table.pollId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shadowed => $composableBuilder(
    column: $table.shadowed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get silent => $composableBuilder(
    column: $table.silent,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get command => $composableBuilder(
    column: $table.command,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get pinned => $composableBuilder(
    column: $table.pinned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get i18n => $composableBuilder(
    column: $table.i18n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get html => $composableBuilder(
    column: $table.html,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get mml => $composableBuilder(
    column: $table.mml,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PinnedMessagesTableAnnotationComposer extends Composer<_$DriftChatDatabase, $PinnedMessagesTable> {
  $$PinnedMessagesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get messageText => $composableBuilder(
    column: $table.messageText,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get attachments => $composableBuilder(
    column: $table.attachments,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state => $composableBuilder(column: $table.state, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get mentionedChannel => $composableBuilder(
    column: $table.mentionedChannel,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedGroupIds => $composableBuilder(
    column: $table.mentionedGroupIds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedGroups => $composableBuilder(
    column: $table.mentionedGroups,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get mentionedHere => $composableBuilder(
    column: $table.mentionedHere,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get mentionedRoles => $composableBuilder(
    column: $table.mentionedRoles,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get mentionedUsers => $composableBuilder(
    column: $table.mentionedUsers,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, ReactionGroup>?, String> get reactionGroups => $composableBuilder(
    column: $table.reactionGroups,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<MessageMarkType, MarkGroup>?, String> get markGroups => $composableBuilder(
    column: $table.markGroups,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>?, String> get ownMarks =>
      $composableBuilder(column: $table.ownMarks, builder: (column) => column);

  GeneratedColumn<String> get parentId => $composableBuilder(column: $table.parentId, builder: (column) => column);

  GeneratedColumn<String> get quotedMessageId => $composableBuilder(
    column: $table.quotedMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pollId => $composableBuilder(column: $table.pollId, builder: (column) => column);

  GeneratedColumn<int> get replyCount => $composableBuilder(
    column: $table.replyCount,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showInChannel => $composableBuilder(
    column: $table.showInChannel,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shadowed => $composableBuilder(column: $table.shadowed, builder: (column) => column);

  GeneratedColumn<bool> get silent => $composableBuilder(column: $table.silent, builder: (column) => column);

  GeneratedColumn<String> get command => $composableBuilder(column: $table.command, builder: (column) => column);

  GeneratedColumn<DateTime> get localCreatedAt => $composableBuilder(
    column: $table.localCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteCreatedAt => $composableBuilder(
    column: $table.remoteCreatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get localUpdatedAt => $composableBuilder(
    column: $table.localUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteUpdatedAt => $composableBuilder(
    column: $table.remoteUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get localDeletedAt => $composableBuilder(
    column: $table.localDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get remoteDeletedAt => $composableBuilder(
    column: $table.remoteDeletedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get deletedForMe => $composableBuilder(
    column: $table.deletedForMe,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get messageTextUpdatedAt => $composableBuilder(
    column: $table.messageTextUpdatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get pinned => $composableBuilder(column: $table.pinned, builder: (column) => column);

  GeneratedColumn<DateTime> get pinnedAt => $composableBuilder(column: $table.pinnedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get pinExpires => $composableBuilder(
    column: $table.pinExpires,
    builder: (column) => column,
  );

  GeneratedColumn<String> get pinnedByUserId => $composableBuilder(
    column: $table.pinnedByUserId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get i18n =>
      $composableBuilder(column: $table.i18n, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>?, String> get restrictedVisibility => $composableBuilder(
    column: $table.restrictedVisibility,
    builder: (column) => column,
  );

  GeneratedColumn<String> get html => $composableBuilder(column: $table.html, builder: (column) => column);

  GeneratedColumn<String> get mml => $composableBuilder(column: $table.mml, builder: (column) => column);

  GeneratedColumn<int> get deletedReplyCount => $composableBuilder(
    column: $table.deletedReplyCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  Expression<T> pinnedMessageReactionsRefs<T extends Object>(
    Expression<T> Function($$PinnedMessageReactionsTableAnnotationComposer a) f,
  ) {
    final $$PinnedMessageReactionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pinnedMessageReactions,
      getReferencedColumn: (t) => t.messageId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PinnedMessageReactionsTableAnnotationComposer(
            $db: $db,
            $table: $db.pinnedMessageReactions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PinnedMessagesTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $PinnedMessagesTable,
          PinnedMessageEntity,
          $$PinnedMessagesTableFilterComposer,
          $$PinnedMessagesTableOrderingComposer,
          $$PinnedMessagesTableAnnotationComposer,
          $$PinnedMessagesTableCreateCompanionBuilder,
          $$PinnedMessagesTableUpdateCompanionBuilder,
          (PinnedMessageEntity, $$PinnedMessagesTableReferences),
          PinnedMessageEntity,
          PrefetchHooks Function({bool pinnedMessageReactionsRefs})
        > {
  $$PinnedMessagesTableTableManager(
    _$DriftChatDatabase db,
    $PinnedMessagesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PinnedMessagesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PinnedMessagesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PinnedMessagesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> messageText = const Value.absent(),
                Value<List<String>> attachments = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<bool?> mentionedChannel = const Value.absent(),
                Value<List<String>?> mentionedGroupIds = const Value.absent(),
                Value<List<String>?> mentionedGroups = const Value.absent(),
                Value<bool?> mentionedHere = const Value.absent(),
                Value<List<String>?> mentionedRoles = const Value.absent(),
                Value<List<String>> mentionedUsers = const Value.absent(),
                Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
                Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
                Value<List<String>?> ownMarks = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<int?> replyCount = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<bool> shadowed = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<DateTime?> localCreatedAt = const Value.absent(),
                Value<DateTime?> remoteCreatedAt = const Value.absent(),
                Value<DateTime?> localUpdatedAt = const Value.absent(),
                Value<DateTime?> remoteUpdatedAt = const Value.absent(),
                Value<DateTime?> localDeletedAt = const Value.absent(),
                Value<DateTime?> remoteDeletedAt = const Value.absent(),
                Value<bool?> deletedForMe = const Value.absent(),
                Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> channelRole = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> pinExpires = const Value.absent(),
                Value<String?> pinnedByUserId = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<Map<String, String>?> i18n = const Value.absent(),
                Value<List<String>?> restrictedVisibility = const Value.absent(),
                Value<String?> html = const Value.absent(),
                Value<String?> mml = const Value.absent(),
                Value<int?> deletedReplyCount = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PinnedMessagesCompanion(
                id: id,
                messageText: messageText,
                attachments: attachments,
                state: state,
                type: type,
                mentionedChannel: mentionedChannel,
                mentionedGroupIds: mentionedGroupIds,
                mentionedGroups: mentionedGroups,
                mentionedHere: mentionedHere,
                mentionedRoles: mentionedRoles,
                mentionedUsers: mentionedUsers,
                reactionGroups: reactionGroups,
                markGroups: markGroups,
                ownMarks: ownMarks,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                replyCount: replyCount,
                showInChannel: showInChannel,
                shadowed: shadowed,
                silent: silent,
                command: command,
                localCreatedAt: localCreatedAt,
                remoteCreatedAt: remoteCreatedAt,
                localUpdatedAt: localUpdatedAt,
                remoteUpdatedAt: remoteUpdatedAt,
                localDeletedAt: localDeletedAt,
                remoteDeletedAt: remoteDeletedAt,
                deletedForMe: deletedForMe,
                messageTextUpdatedAt: messageTextUpdatedAt,
                userId: userId,
                channelRole: channelRole,
                pinned: pinned,
                pinnedAt: pinnedAt,
                pinExpires: pinExpires,
                pinnedByUserId: pinnedByUserId,
                channelCid: channelCid,
                i18n: i18n,
                restrictedVisibility: restrictedVisibility,
                html: html,
                mml: mml,
                deletedReplyCount: deletedReplyCount,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> messageText = const Value.absent(),
                required List<String> attachments,
                required String state,
                Value<String> type = const Value.absent(),
                Value<bool?> mentionedChannel = const Value.absent(),
                Value<List<String>?> mentionedGroupIds = const Value.absent(),
                Value<List<String>?> mentionedGroups = const Value.absent(),
                Value<bool?> mentionedHere = const Value.absent(),
                Value<List<String>?> mentionedRoles = const Value.absent(),
                required List<String> mentionedUsers,
                Value<Map<String, ReactionGroup>?> reactionGroups = const Value.absent(),
                Value<Map<MessageMarkType, MarkGroup>?> markGroups = const Value.absent(),
                Value<List<String>?> ownMarks = const Value.absent(),
                Value<String?> parentId = const Value.absent(),
                Value<String?> quotedMessageId = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<int?> replyCount = const Value.absent(),
                Value<bool?> showInChannel = const Value.absent(),
                Value<bool> shadowed = const Value.absent(),
                Value<bool> silent = const Value.absent(),
                Value<String?> command = const Value.absent(),
                Value<DateTime?> localCreatedAt = const Value.absent(),
                Value<DateTime?> remoteCreatedAt = const Value.absent(),
                Value<DateTime?> localUpdatedAt = const Value.absent(),
                Value<DateTime?> remoteUpdatedAt = const Value.absent(),
                Value<DateTime?> localDeletedAt = const Value.absent(),
                Value<DateTime?> remoteDeletedAt = const Value.absent(),
                Value<bool?> deletedForMe = const Value.absent(),
                Value<DateTime?> messageTextUpdatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<String?> channelRole = const Value.absent(),
                Value<bool> pinned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> pinExpires = const Value.absent(),
                Value<String?> pinnedByUserId = const Value.absent(),
                required String channelCid,
                Value<Map<String, String>?> i18n = const Value.absent(),
                Value<List<String>?> restrictedVisibility = const Value.absent(),
                Value<String?> html = const Value.absent(),
                Value<String?> mml = const Value.absent(),
                Value<int?> deletedReplyCount = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PinnedMessagesCompanion.insert(
                id: id,
                messageText: messageText,
                attachments: attachments,
                state: state,
                type: type,
                mentionedChannel: mentionedChannel,
                mentionedGroupIds: mentionedGroupIds,
                mentionedGroups: mentionedGroups,
                mentionedHere: mentionedHere,
                mentionedRoles: mentionedRoles,
                mentionedUsers: mentionedUsers,
                reactionGroups: reactionGroups,
                markGroups: markGroups,
                ownMarks: ownMarks,
                parentId: parentId,
                quotedMessageId: quotedMessageId,
                pollId: pollId,
                replyCount: replyCount,
                showInChannel: showInChannel,
                shadowed: shadowed,
                silent: silent,
                command: command,
                localCreatedAt: localCreatedAt,
                remoteCreatedAt: remoteCreatedAt,
                localUpdatedAt: localUpdatedAt,
                remoteUpdatedAt: remoteUpdatedAt,
                localDeletedAt: localDeletedAt,
                remoteDeletedAt: remoteDeletedAt,
                deletedForMe: deletedForMe,
                messageTextUpdatedAt: messageTextUpdatedAt,
                userId: userId,
                channelRole: channelRole,
                pinned: pinned,
                pinnedAt: pinnedAt,
                pinExpires: pinExpires,
                pinnedByUserId: pinnedByUserId,
                channelCid: channelCid,
                i18n: i18n,
                restrictedVisibility: restrictedVisibility,
                html: html,
                mml: mml,
                deletedReplyCount: deletedReplyCount,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PinnedMessagesTable, PinnedMessageEntity>(table),
                  $$PinnedMessagesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pinnedMessageReactionsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (pinnedMessageReactionsRefs) db.pinnedMessageReactions,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pinnedMessageReactionsRefs)
                    await $_getPrefetchedDataByColumns<
                      PinnedMessageEntity,
                      $PinnedMessagesTable,
                      PinnedMessageReactionEntity,
                      $PinnedMessageReactionsTable
                    >(
                      currentTable: table,
                      referencedTable: $$PinnedMessagesTableReferences._pinnedMessageReactionsRefsTable(db),
                      managerFromTypedResult: (p0) => $$PinnedMessagesTableReferences(
                        db,
                        table,
                        p0,
                      ).pinnedMessageReactionsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'message_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PinnedMessagesTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $PinnedMessagesTable,
      PinnedMessageEntity,
      $$PinnedMessagesTableFilterComposer,
      $$PinnedMessagesTableOrderingComposer,
      $$PinnedMessagesTableAnnotationComposer,
      $$PinnedMessagesTableCreateCompanionBuilder,
      $$PinnedMessagesTableUpdateCompanionBuilder,
      (PinnedMessageEntity, $$PinnedMessagesTableReferences),
      PinnedMessageEntity,
      PrefetchHooks Function({bool pinnedMessageReactionsRefs})
    >;
typedef $$PollsTableCreateCompanionBuilder =
    PollsCompanion Function({
      required String id,
      required String name,
      Value<Map<String, String>?> nameI18n,
      Value<String?> description,
      Value<Map<String, String>?> descriptionI18n,
      required List<String> options,
      Value<VotingVisibility> votingVisibility,
      Value<bool> enforceUniqueVote,
      Value<int?> maxVotesAllowed,
      Value<bool> allowUserSuggestedOptions,
      Value<bool> allowAnswers,
      Value<bool> isClosed,
      Value<int> answersCount,
      required Map<String, int> voteCountsByOption,
      Value<int> voteCount,
      Value<String?> createdById,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$PollsTableUpdateCompanionBuilder =
    PollsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<Map<String, String>?> nameI18n,
      Value<String?> description,
      Value<Map<String, String>?> descriptionI18n,
      Value<List<String>> options,
      Value<VotingVisibility> votingVisibility,
      Value<bool> enforceUniqueVote,
      Value<int?> maxVotesAllowed,
      Value<bool> allowUserSuggestedOptions,
      Value<bool> allowAnswers,
      Value<bool> isClosed,
      Value<int> answersCount,
      Value<Map<String, int>> voteCountsByOption,
      Value<int> voteCount,
      Value<String?> createdById,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$PollsTableReferences extends BaseReferences<_$DriftChatDatabase, $PollsTable, PollEntity> {
  $$PollsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$PollVotesTable, List<PollVoteEntity>> _pollVotesRefsTable(_$DriftChatDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.pollVotes,
        aliasName: 'polls__id__poll_votes__poll_id',
      );

  $$PollVotesTableProcessedTableManager get pollVotesRefs {
    final manager = $$PollVotesTableTableManager(
      $_db,
      $_db.pollVotes,
    ).filter((f) => f.pollId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_pollVotesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PollsTableFilterComposer extends Composer<_$DriftChatDatabase, $PollsTable> {
  $$PollsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get nameI18n => $composableBuilder(
    column: $table.nameI18n,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get descriptionI18n =>
      $composableBuilder(
        column: $table.descriptionI18n,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<VotingVisibility, VotingVisibility, String> get votingVisibility => $composableBuilder(
    column: $table.votingVisibility,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get enforceUniqueVote => $composableBuilder(
    column: $table.enforceUniqueVote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get maxVotesAllowed => $composableBuilder(
    column: $table.maxVotesAllowed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowUserSuggestedOptions => $composableBuilder(
    column: $table.allowUserSuggestedOptions,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get allowAnswers => $composableBuilder(
    column: $table.allowAnswers,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isClosed => $composableBuilder(
    column: $table.isClosed,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get answersCount => $composableBuilder(
    column: $table.answersCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, int>, Map<String, int>, String> get voteCountsByOption =>
      $composableBuilder(
        column: $table.voteCountsByOption,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get voteCount => $composableBuilder(
    column: $table.voteCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  Expression<bool> pollVotesRefs(
    Expression<bool> Function($$PollVotesTableFilterComposer f) f,
  ) {
    final $$PollVotesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pollVotes,
      getReferencedColumn: (t) => t.pollId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PollVotesTableFilterComposer(
            $db: $db,
            $table: $db.pollVotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PollsTableOrderingComposer extends Composer<_$DriftChatDatabase, $PollsTable> {
  $$PollsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nameI18n => $composableBuilder(
    column: $table.nameI18n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get descriptionI18n => $composableBuilder(
    column: $table.descriptionI18n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get options => $composableBuilder(
    column: $table.options,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get votingVisibility => $composableBuilder(
    column: $table.votingVisibility,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get enforceUniqueVote => $composableBuilder(
    column: $table.enforceUniqueVote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get maxVotesAllowed => $composableBuilder(
    column: $table.maxVotesAllowed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowUserSuggestedOptions => $composableBuilder(
    column: $table.allowUserSuggestedOptions,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get allowAnswers => $composableBuilder(
    column: $table.allowAnswers,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isClosed => $composableBuilder(
    column: $table.isClosed,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get answersCount => $composableBuilder(
    column: $table.answersCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get voteCountsByOption => $composableBuilder(
    column: $table.voteCountsByOption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get voteCount => $composableBuilder(
    column: $table.voteCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$PollsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $PollsTable> {
  $$PollsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get nameI18n =>
      $composableBuilder(column: $table.nameI18n, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
    column: $table.description,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get descriptionI18n => $composableBuilder(
    column: $table.descriptionI18n,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get options =>
      $composableBuilder(column: $table.options, builder: (column) => column);

  GeneratedColumnWithTypeConverter<VotingVisibility, String> get votingVisibility => $composableBuilder(
    column: $table.votingVisibility,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get enforceUniqueVote => $composableBuilder(
    column: $table.enforceUniqueVote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get maxVotesAllowed => $composableBuilder(
    column: $table.maxVotesAllowed,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowUserSuggestedOptions => $composableBuilder(
    column: $table.allowUserSuggestedOptions,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get allowAnswers => $composableBuilder(
    column: $table.allowAnswers,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isClosed => $composableBuilder(column: $table.isClosed, builder: (column) => column);

  GeneratedColumn<int> get answersCount => $composableBuilder(
    column: $table.answersCount,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, int>, String> get voteCountsByOption => $composableBuilder(
    column: $table.voteCountsByOption,
    builder: (column) => column,
  );

  GeneratedColumn<int> get voteCount => $composableBuilder(column: $table.voteCount, builder: (column) => column);

  GeneratedColumn<String> get createdById => $composableBuilder(
    column: $table.createdById,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  Expression<T> pollVotesRefs<T extends Object>(
    Expression<T> Function($$PollVotesTableAnnotationComposer a) f,
  ) {
    final $$PollVotesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.pollVotes,
      getReferencedColumn: (t) => t.pollId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PollVotesTableAnnotationComposer(
            $db: $db,
            $table: $db.pollVotes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PollsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $PollsTable,
          PollEntity,
          $$PollsTableFilterComposer,
          $$PollsTableOrderingComposer,
          $$PollsTableAnnotationComposer,
          $$PollsTableCreateCompanionBuilder,
          $$PollsTableUpdateCompanionBuilder,
          (PollEntity, $$PollsTableReferences),
          PollEntity,
          PrefetchHooks Function({bool pollVotesRefs})
        > {
  $$PollsTableTableManager(_$DriftChatDatabase db, $PollsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PollsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PollsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PollsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<Map<String, String>?> nameI18n = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<Map<String, String>?> descriptionI18n = const Value.absent(),
                Value<List<String>> options = const Value.absent(),
                Value<VotingVisibility> votingVisibility = const Value.absent(),
                Value<bool> enforceUniqueVote = const Value.absent(),
                Value<int?> maxVotesAllowed = const Value.absent(),
                Value<bool> allowUserSuggestedOptions = const Value.absent(),
                Value<bool> allowAnswers = const Value.absent(),
                Value<bool> isClosed = const Value.absent(),
                Value<int> answersCount = const Value.absent(),
                Value<Map<String, int>> voteCountsByOption = const Value.absent(),
                Value<int> voteCount = const Value.absent(),
                Value<String?> createdById = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PollsCompanion(
                id: id,
                name: name,
                nameI18n: nameI18n,
                description: description,
                descriptionI18n: descriptionI18n,
                options: options,
                votingVisibility: votingVisibility,
                enforceUniqueVote: enforceUniqueVote,
                maxVotesAllowed: maxVotesAllowed,
                allowUserSuggestedOptions: allowUserSuggestedOptions,
                allowAnswers: allowAnswers,
                isClosed: isClosed,
                answersCount: answersCount,
                voteCountsByOption: voteCountsByOption,
                voteCount: voteCount,
                createdById: createdById,
                createdAt: createdAt,
                updatedAt: updatedAt,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                Value<Map<String, String>?> nameI18n = const Value.absent(),
                Value<String?> description = const Value.absent(),
                Value<Map<String, String>?> descriptionI18n = const Value.absent(),
                required List<String> options,
                Value<VotingVisibility> votingVisibility = const Value.absent(),
                Value<bool> enforceUniqueVote = const Value.absent(),
                Value<int?> maxVotesAllowed = const Value.absent(),
                Value<bool> allowUserSuggestedOptions = const Value.absent(),
                Value<bool> allowAnswers = const Value.absent(),
                Value<bool> isClosed = const Value.absent(),
                Value<int> answersCount = const Value.absent(),
                required Map<String, int> voteCountsByOption,
                Value<int> voteCount = const Value.absent(),
                Value<String?> createdById = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PollsCompanion.insert(
                id: id,
                name: name,
                nameI18n: nameI18n,
                description: description,
                descriptionI18n: descriptionI18n,
                options: options,
                votingVisibility: votingVisibility,
                enforceUniqueVote: enforceUniqueVote,
                maxVotesAllowed: maxVotesAllowed,
                allowUserSuggestedOptions: allowUserSuggestedOptions,
                allowAnswers: allowAnswers,
                isClosed: isClosed,
                answersCount: answersCount,
                voteCountsByOption: voteCountsByOption,
                voteCount: voteCount,
                createdById: createdById,
                createdAt: createdAt,
                updatedAt: updatedAt,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PollsTable, PollEntity>(table),
                  $$PollsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pollVotesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (pollVotesRefs) db.pollVotes],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (pollVotesRefs)
                    await $_getPrefetchedDataByColumns<PollEntity, $PollsTable, PollVoteEntity, $PollVotesTable>(
                      currentTable: table,
                      referencedTable: $$PollsTableReferences._pollVotesRefsTable(db),
                      managerFromTypedResult: (p0) => $$PollsTableReferences(db, table, p0).pollVotesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'poll_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$PollsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $PollsTable,
      PollEntity,
      $$PollsTableFilterComposer,
      $$PollsTableOrderingComposer,
      $$PollsTableAnnotationComposer,
      $$PollsTableCreateCompanionBuilder,
      $$PollsTableUpdateCompanionBuilder,
      (PollEntity, $$PollsTableReferences),
      PollEntity,
      PrefetchHooks Function({bool pollVotesRefs})
    >;
typedef $$PollVotesTableCreateCompanionBuilder =
    PollVotesCompanion Function({
      Value<String?> id,
      Value<String?> pollId,
      Value<String?> optionId,
      Value<String?> answerText,
      Value<Map<String, String>?> answerTextI18n,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String?> userId,
      Value<int> rowid,
    });
typedef $$PollVotesTableUpdateCompanionBuilder =
    PollVotesCompanion Function({
      Value<String?> id,
      Value<String?> pollId,
      Value<String?> optionId,
      Value<String?> answerText,
      Value<Map<String, String>?> answerTextI18n,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<String?> userId,
      Value<int> rowid,
    });

final class $$PollVotesTableReferences extends BaseReferences<_$DriftChatDatabase, $PollVotesTable, PollVoteEntity> {
  $$PollVotesTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $PollsTable _pollIdTable(_$DriftChatDatabase db) => db.polls.createAlias('poll_votes__poll_id__polls__id');

  $$PollsTableProcessedTableManager? get pollId {
    final $_column = $_itemColumn<String>('poll_id');
    if ($_column == null) return null;
    final manager = $$PollsTableTableManager(
      $_db,
      $_db.polls,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_pollIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PollVotesTableFilterComposer extends Composer<_$DriftChatDatabase, $PollVotesTable> {
  $$PollVotesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get optionId => $composableBuilder(
    column: $table.optionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get answerTextI18n =>
      $composableBuilder(
        column: $table.answerTextI18n,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  $$PollsTableFilterComposer get pollId {
    final $$PollsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pollId,
      referencedTable: $db.polls,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PollsTableFilterComposer(
            $db: $db,
            $table: $db.polls,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PollVotesTableOrderingComposer extends Composer<_$DriftChatDatabase, $PollVotesTable> {
  $$PollVotesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get optionId => $composableBuilder(
    column: $table.optionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get answerTextI18n => $composableBuilder(
    column: $table.answerTextI18n,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  $$PollsTableOrderingComposer get pollId {
    final $$PollsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pollId,
      referencedTable: $db.polls,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PollsTableOrderingComposer(
            $db: $db,
            $table: $db.polls,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PollVotesTableAnnotationComposer extends Composer<_$DriftChatDatabase, $PollVotesTable> {
  $$PollVotesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get optionId => $composableBuilder(column: $table.optionId, builder: (column) => column);

  GeneratedColumn<String> get answerText => $composableBuilder(
    column: $table.answerText,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get answerTextI18n => $composableBuilder(
    column: $table.answerTextI18n,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  $$PollsTableAnnotationComposer get pollId {
    final $$PollsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.pollId,
      referencedTable: $db.polls,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PollsTableAnnotationComposer(
            $db: $db,
            $table: $db.polls,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PollVotesTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $PollVotesTable,
          PollVoteEntity,
          $$PollVotesTableFilterComposer,
          $$PollVotesTableOrderingComposer,
          $$PollVotesTableAnnotationComposer,
          $$PollVotesTableCreateCompanionBuilder,
          $$PollVotesTableUpdateCompanionBuilder,
          (PollVoteEntity, $$PollVotesTableReferences),
          PollVoteEntity,
          PrefetchHooks Function({bool pollId})
        > {
  $$PollVotesTableTableManager(_$DriftChatDatabase db, $PollVotesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PollVotesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$PollVotesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$PollVotesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<String?> optionId = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                Value<Map<String, String>?> answerTextI18n = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PollVotesCompanion(
                id: id,
                pollId: pollId,
                optionId: optionId,
                answerText: answerText,
                answerTextI18n: answerTextI18n,
                createdAt: createdAt,
                updatedAt: updatedAt,
                userId: userId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> id = const Value.absent(),
                Value<String?> pollId = const Value.absent(),
                Value<String?> optionId = const Value.absent(),
                Value<String?> answerText = const Value.absent(),
                Value<Map<String, String>?> answerTextI18n = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<String?> userId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PollVotesCompanion.insert(
                id: id,
                pollId: pollId,
                optionId: optionId,
                answerText: answerText,
                answerTextI18n: answerTextI18n,
                createdAt: createdAt,
                updatedAt: updatedAt,
                userId: userId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PollVotesTable, PollVoteEntity>(table),
                  $$PollVotesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({pollId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (pollId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.pollId,
                                referencedTable: $$PollVotesTableReferences._pollIdTable(db),
                                referencedColumn: $$PollVotesTableReferences._pollIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PollVotesTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $PollVotesTable,
      PollVoteEntity,
      $$PollVotesTableFilterComposer,
      $$PollVotesTableOrderingComposer,
      $$PollVotesTableAnnotationComposer,
      $$PollVotesTableCreateCompanionBuilder,
      $$PollVotesTableUpdateCompanionBuilder,
      (PollVoteEntity, $$PollVotesTableReferences),
      PollVoteEntity,
      PrefetchHooks Function({bool pollId})
    >;
typedef $$PinnedMessageReactionsTableCreateCompanionBuilder =
    PinnedMessageReactionsCompanion Function({
      Value<String?> userId,
      Value<String?> messageId,
      required String type,
      Value<String?> emojiCode,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> score,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$PinnedMessageReactionsTableUpdateCompanionBuilder =
    PinnedMessageReactionsCompanion Function({
      Value<String?> userId,
      Value<String?> messageId,
      Value<String> type,
      Value<String?> emojiCode,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> score,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$PinnedMessageReactionsTableReferences
    extends BaseReferences<_$DriftChatDatabase, $PinnedMessageReactionsTable, PinnedMessageReactionEntity> {
  $$PinnedMessageReactionsTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PinnedMessagesTable _messageIdTable(_$DriftChatDatabase db) =>
      db.pinnedMessages.createAlias('pinned_message_reactions__message_id__pinned_messages__id');

  $$PinnedMessagesTableProcessedTableManager? get messageId {
    final $_column = $_itemColumn<String>('message_id');
    if ($_column == null) return null;
    final manager = $$PinnedMessagesTableTableManager(
      $_db,
      $_db.pinnedMessages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$PinnedMessageReactionsTableFilterComposer extends Composer<_$DriftChatDatabase, $PinnedMessageReactionsTable> {
  $$PinnedMessageReactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emojiCode => $composableBuilder(
    column: $table.emojiCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$PinnedMessagesTableFilterComposer get messageId {
    final $$PinnedMessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.pinnedMessages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PinnedMessagesTableFilterComposer(
            $db: $db,
            $table: $db.pinnedMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PinnedMessageReactionsTableOrderingComposer
    extends Composer<_$DriftChatDatabase, $PinnedMessageReactionsTable> {
  $$PinnedMessageReactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emojiCode => $composableBuilder(
    column: $table.emojiCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );

  $$PinnedMessagesTableOrderingComposer get messageId {
    final $$PinnedMessagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.pinnedMessages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PinnedMessagesTableOrderingComposer(
            $db: $db,
            $table: $db.pinnedMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PinnedMessageReactionsTableAnnotationComposer
    extends Composer<_$DriftChatDatabase, $PinnedMessageReactionsTable> {
  $$PinnedMessageReactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get emojiCode => $composableBuilder(column: $table.emojiCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get score => $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  $$PinnedMessagesTableAnnotationComposer get messageId {
    final $$PinnedMessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.pinnedMessages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PinnedMessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.pinnedMessages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PinnedMessageReactionsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $PinnedMessageReactionsTable,
          PinnedMessageReactionEntity,
          $$PinnedMessageReactionsTableFilterComposer,
          $$PinnedMessageReactionsTableOrderingComposer,
          $$PinnedMessageReactionsTableAnnotationComposer,
          $$PinnedMessageReactionsTableCreateCompanionBuilder,
          $$PinnedMessageReactionsTableUpdateCompanionBuilder,
          (
            PinnedMessageReactionEntity,
            $$PinnedMessageReactionsTableReferences,
          ),
          PinnedMessageReactionEntity,
          PrefetchHooks Function({bool messageId})
        > {
  $$PinnedMessageReactionsTableTableManager(
    _$DriftChatDatabase db,
    $PinnedMessageReactionsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$PinnedMessageReactionsTableFilterComposer(
            $db: db,
            $table: table,
          ),
          createOrderingComposer: () => $$PinnedMessageReactionsTableOrderingComposer(
            $db: db,
            $table: table,
          ),
          createComputedFieldComposer: () => $$PinnedMessageReactionsTableAnnotationComposer(
            $db: db,
            $table: table,
          ),
          updateCompanionCallback:
              ({
                Value<String?> userId = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> emojiCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PinnedMessageReactionsCompanion(
                userId: userId,
                messageId: messageId,
                type: type,
                emojiCode: emojiCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                score: score,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> userId = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                required String type,
                Value<String?> emojiCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PinnedMessageReactionsCompanion.insert(
                userId: userId,
                messageId: messageId,
                type: type,
                emojiCode: emojiCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                score: score,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PinnedMessageReactionsTable, PinnedMessageReactionEntity>(table),
                  $$PinnedMessageReactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (messageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.messageId,
                                referencedTable: $$PinnedMessageReactionsTableReferences._messageIdTable(db),
                                referencedColumn: $$PinnedMessageReactionsTableReferences._messageIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$PinnedMessageReactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $PinnedMessageReactionsTable,
      PinnedMessageReactionEntity,
      $$PinnedMessageReactionsTableFilterComposer,
      $$PinnedMessageReactionsTableOrderingComposer,
      $$PinnedMessageReactionsTableAnnotationComposer,
      $$PinnedMessageReactionsTableCreateCompanionBuilder,
      $$PinnedMessageReactionsTableUpdateCompanionBuilder,
      (PinnedMessageReactionEntity, $$PinnedMessageReactionsTableReferences),
      PinnedMessageReactionEntity,
      PrefetchHooks Function({bool messageId})
    >;
typedef $$ReactionsTableCreateCompanionBuilder =
    ReactionsCompanion Function({
      Value<String?> userId,
      Value<String?> messageId,
      required String type,
      Value<String?> emojiCode,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> score,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });
typedef $$ReactionsTableUpdateCompanionBuilder =
    ReactionsCompanion Function({
      Value<String?> userId,
      Value<String?> messageId,
      Value<String> type,
      Value<String?> emojiCode,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<int> score,
      Value<Map<String, dynamic>?> custom,
      Value<int> rowid,
    });

final class $$ReactionsTableReferences extends BaseReferences<_$DriftChatDatabase, $ReactionsTable, ReactionEntity> {
  $$ReactionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $MessagesTable _messageIdTable(_$DriftChatDatabase db) =>
      db.messages.createAlias('reactions__message_id__messages__id');

  $$MessagesTableProcessedTableManager? get messageId {
    final $_column = $_itemColumn<String>('message_id');
    if ($_column == null) return null;
    final manager = $$MessagesTableTableManager(
      $_db,
      $_db.messages,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_messageIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReactionsTableFilterComposer extends Composer<_$DriftChatDatabase, $ReactionsTable> {
  $$ReactionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get emojiCode => $composableBuilder(
    column: $table.emojiCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$MessagesTableFilterComposer get messageId {
    final $$MessagesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableFilterComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReactionsTableOrderingComposer extends Composer<_$DriftChatDatabase, $ReactionsTable> {
  $$ReactionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get emojiCode => $composableBuilder(
    column: $table.emojiCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get score => $composableBuilder(
    column: $table.score,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );

  $$MessagesTableOrderingComposer get messageId {
    final $$MessagesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableOrderingComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReactionsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $ReactionsTable> {
  $$ReactionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<String> get emojiCode => $composableBuilder(column: $table.emojiCode, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<int> get score => $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  $$MessagesTableAnnotationComposer get messageId {
    final $$MessagesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.messageId,
      referencedTable: $db.messages,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$MessagesTableAnnotationComposer(
            $db: $db,
            $table: $db.messages,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReactionsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ReactionsTable,
          ReactionEntity,
          $$ReactionsTableFilterComposer,
          $$ReactionsTableOrderingComposer,
          $$ReactionsTableAnnotationComposer,
          $$ReactionsTableCreateCompanionBuilder,
          $$ReactionsTableUpdateCompanionBuilder,
          (ReactionEntity, $$ReactionsTableReferences),
          ReactionEntity,
          PrefetchHooks Function({bool messageId})
        > {
  $$ReactionsTableTableManager(_$DriftChatDatabase db, $ReactionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ReactionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ReactionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ReactionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String?> userId = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<String?> emojiCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReactionsCompanion(
                userId: userId,
                messageId: messageId,
                type: type,
                emojiCode: emojiCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                score: score,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                Value<String?> userId = const Value.absent(),
                Value<String?> messageId = const Value.absent(),
                required String type,
                Value<String?> emojiCode = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> score = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReactionsCompanion.insert(
                userId: userId,
                messageId: messageId,
                type: type,
                emojiCode: emojiCode,
                createdAt: createdAt,
                updatedAt: updatedAt,
                score: score,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReactionsTable, ReactionEntity>(table),
                  $$ReactionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({messageId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (messageId) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.messageId,
                                referencedTable: $$ReactionsTableReferences._messageIdTable(db),
                                referencedColumn: $$ReactionsTableReferences._messageIdTable(db).id,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReactionsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ReactionsTable,
      ReactionEntity,
      $$ReactionsTableFilterComposer,
      $$ReactionsTableOrderingComposer,
      $$ReactionsTableAnnotationComposer,
      $$ReactionsTableCreateCompanionBuilder,
      $$ReactionsTableUpdateCompanionBuilder,
      (ReactionEntity, $$ReactionsTableReferences),
      ReactionEntity,
      PrefetchHooks Function({bool messageId})
    >;
typedef $$UsersTableCreateCompanionBuilder =
    UsersCompanion Function({
      required String id,
      Value<String?> role,
      Value<String?> language,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastActive,
      Value<bool> online,
      Value<bool> banned,
      Value<Map<String, String>?> teamsRole,
      Value<int?> avgResponseTime,
      Value<String?> name,
      Value<String?> image,
      Value<DateTime?> deactivatedAt,
      Value<DateTime?> deletedAt,
      Value<bool?> shadowBanned,
      required List<String> blockedUserIds,
      required Map<String, dynamic> custom,
      Value<int> rowid,
    });
typedef $$UsersTableUpdateCompanionBuilder =
    UsersCompanion Function({
      Value<String> id,
      Value<String?> role,
      Value<String?> language,
      Value<DateTime?> createdAt,
      Value<DateTime?> updatedAt,
      Value<DateTime?> lastActive,
      Value<bool> online,
      Value<bool> banned,
      Value<Map<String, String>?> teamsRole,
      Value<int?> avgResponseTime,
      Value<String?> name,
      Value<String?> image,
      Value<DateTime?> deactivatedAt,
      Value<DateTime?> deletedAt,
      Value<bool?> shadowBanned,
      Value<List<String>> blockedUserIds,
      Value<Map<String, dynamic>> custom,
      Value<int> rowid,
    });

class $$UsersTableFilterComposer extends Composer<_$DriftChatDatabase, $UsersTable> {
  $$UsersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastActive => $composableBuilder(
    column: $table.lastActive,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get online => $composableBuilder(
    column: $table.online,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get banned => $composableBuilder(
    column: $table.banned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, String>?, Map<String, String>, String> get teamsRole => $composableBuilder(
    column: $table.teamsRole,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get avgResponseTime => $composableBuilder(
    column: $table.avgResponseTime,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get blockedUserIds => $composableBuilder(
    column: $table.blockedUserIds,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$UsersTableOrderingComposer extends Composer<_$DriftChatDatabase, $UsersTable> {
  $$UsersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get role => $composableBuilder(
    column: $table.role,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get language => $composableBuilder(
    column: $table.language,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastActive => $composableBuilder(
    column: $table.lastActive,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get online => $composableBuilder(
    column: $table.online,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get banned => $composableBuilder(
    column: $table.banned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get teamsRole => $composableBuilder(
    column: $table.teamsRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get avgResponseTime => $composableBuilder(
    column: $table.avgResponseTime,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get blockedUserIds => $composableBuilder(
    column: $table.blockedUserIds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UsersTableAnnotationComposer extends Composer<_$DriftChatDatabase, $UsersTable> {
  $$UsersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get role => $composableBuilder(column: $table.role, builder: (column) => column);

  GeneratedColumn<String> get language => $composableBuilder(column: $table.language, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get lastActive => $composableBuilder(
    column: $table.lastActive,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get online => $composableBuilder(column: $table.online, builder: (column) => column);

  GeneratedColumn<bool> get banned => $composableBuilder(column: $table.banned, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, String>?, String> get teamsRole =>
      $composableBuilder(column: $table.teamsRole, builder: (column) => column);

  GeneratedColumn<int> get avgResponseTime => $composableBuilder(
    column: $table.avgResponseTime,
    builder: (column) => column,
  );

  GeneratedColumn<String> get name => $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get image => $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<DateTime> get deactivatedAt => $composableBuilder(
    column: $table.deactivatedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<List<String>, String> get blockedUserIds => $composableBuilder(
    column: $table.blockedUserIds,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);
}

class $$UsersTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $UsersTable,
          UserEntity,
          $$UsersTableFilterComposer,
          $$UsersTableOrderingComposer,
          $$UsersTableAnnotationComposer,
          $$UsersTableCreateCompanionBuilder,
          $$UsersTableUpdateCompanionBuilder,
          (
            UserEntity,
            BaseReferences<_$DriftChatDatabase, $UsersTable, UserEntity>,
          ),
          UserEntity,
          PrefetchHooks Function()
        > {
  $$UsersTableTableManager(_$DriftChatDatabase db, $UsersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$UsersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$UsersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$UsersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String?> role = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastActive = const Value.absent(),
                Value<bool> online = const Value.absent(),
                Value<bool> banned = const Value.absent(),
                Value<Map<String, String>?> teamsRole = const Value.absent(),
                Value<int?> avgResponseTime = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> image = const Value.absent(),
                Value<DateTime?> deactivatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<bool?> shadowBanned = const Value.absent(),
                Value<List<String>> blockedUserIds = const Value.absent(),
                Value<Map<String, dynamic>> custom = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion(
                id: id,
                role: role,
                language: language,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastActive: lastActive,
                online: online,
                banned: banned,
                teamsRole: teamsRole,
                avgResponseTime: avgResponseTime,
                name: name,
                image: image,
                deactivatedAt: deactivatedAt,
                deletedAt: deletedAt,
                shadowBanned: shadowBanned,
                blockedUserIds: blockedUserIds,
                custom: custom,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                Value<String?> role = const Value.absent(),
                Value<String?> language = const Value.absent(),
                Value<DateTime?> createdAt = const Value.absent(),
                Value<DateTime?> updatedAt = const Value.absent(),
                Value<DateTime?> lastActive = const Value.absent(),
                Value<bool> online = const Value.absent(),
                Value<bool> banned = const Value.absent(),
                Value<Map<String, String>?> teamsRole = const Value.absent(),
                Value<int?> avgResponseTime = const Value.absent(),
                Value<String?> name = const Value.absent(),
                Value<String?> image = const Value.absent(),
                Value<DateTime?> deactivatedAt = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<bool?> shadowBanned = const Value.absent(),
                required List<String> blockedUserIds,
                required Map<String, dynamic> custom,
                Value<int> rowid = const Value.absent(),
              }) => UsersCompanion.insert(
                id: id,
                role: role,
                language: language,
                createdAt: createdAt,
                updatedAt: updatedAt,
                lastActive: lastActive,
                online: online,
                banned: banned,
                teamsRole: teamsRole,
                avgResponseTime: avgResponseTime,
                name: name,
                image: image,
                deactivatedAt: deactivatedAt,
                deletedAt: deletedAt,
                shadowBanned: shadowBanned,
                blockedUserIds: blockedUserIds,
                custom: custom,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UsersTable, UserEntity>(table),
                  BaseReferences<_$DriftChatDatabase, $UsersTable, UserEntity>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UsersTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $UsersTable,
      UserEntity,
      $$UsersTableFilterComposer,
      $$UsersTableOrderingComposer,
      $$UsersTableAnnotationComposer,
      $$UsersTableCreateCompanionBuilder,
      $$UsersTableUpdateCompanionBuilder,
      (
        UserEntity,
        BaseReferences<_$DriftChatDatabase, $UsersTable, UserEntity>,
      ),
      UserEntity,
      PrefetchHooks Function()
    >;
typedef $$MembersTableCreateCompanionBuilder =
    MembersCompanion Function({
      required String userId,
      required String channelCid,
      Value<String?> channelRole,
      Value<DateTime?> inviteAcceptedAt,
      Value<DateTime?> inviteRejectedAt,
      Value<bool> invited,
      Value<bool> banned,
      Value<DateTime?> banExpires,
      Value<bool> shadowBanned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> archivedAt,
      Value<bool> isModerator,
      Value<Map<String, dynamic>?> custom,
      Value<bool?> notificationsMuted,
      Value<String?> status,
      Value<bool?> banFromFutureChannels,
      Value<DateTime?> futureChannelBanExpires,
      Value<DateTime?> deletedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      required List<String> deletedMessages,
      Value<int> rowid,
    });
typedef $$MembersTableUpdateCompanionBuilder =
    MembersCompanion Function({
      Value<String> userId,
      Value<String> channelCid,
      Value<String?> channelRole,
      Value<DateTime?> inviteAcceptedAt,
      Value<DateTime?> inviteRejectedAt,
      Value<bool> invited,
      Value<bool> banned,
      Value<DateTime?> banExpires,
      Value<bool> shadowBanned,
      Value<DateTime?> pinnedAt,
      Value<DateTime?> archivedAt,
      Value<bool> isModerator,
      Value<Map<String, dynamic>?> custom,
      Value<bool?> notificationsMuted,
      Value<String?> status,
      Value<bool?> banFromFutureChannels,
      Value<DateTime?> futureChannelBanExpires,
      Value<DateTime?> deletedAt,
      Value<DateTime> createdAt,
      Value<DateTime> updatedAt,
      Value<List<String>> deletedMessages,
      Value<int> rowid,
    });

final class $$MembersTableReferences extends BaseReferences<_$DriftChatDatabase, $MembersTable, MemberEntity> {
  $$MembersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelCidTable(_$DriftChatDatabase db) =>
      db.channels.createAlias('members__channel_cid__channels__cid');

  $$ChannelsTableProcessedTableManager get channelCid {
    final $_column = $_itemColumn<String>('channel_cid')!;

    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.cid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelCidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$MembersTableFilterComposer extends Composer<_$DriftChatDatabase, $MembersTable> {
  $$MembersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get inviteAcceptedAt => $composableBuilder(
    column: $table.inviteAcceptedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get inviteRejectedAt => $composableBuilder(
    column: $table.inviteRejectedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get invited => $composableBuilder(
    column: $table.invited,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get banned => $composableBuilder(
    column: $table.banned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get banExpires => $composableBuilder(
    column: $table.banExpires,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isModerator => $composableBuilder(
    column: $table.isModerator,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<bool> get notificationsMuted => $composableBuilder(
    column: $table.notificationsMuted,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get banFromFutureChannels => $composableBuilder(
    column: $table.banFromFutureChannels,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get futureChannelBanExpires => $composableBuilder(
    column: $table.futureChannelBanExpires,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<List<String>, List<String>, String> get deletedMessages => $composableBuilder(
    column: $table.deletedMessages,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  $$ChannelsTableFilterComposer get channelCid {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembersTableOrderingComposer extends Composer<_$DriftChatDatabase, $MembersTable> {
  $$MembersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get inviteAcceptedAt => $composableBuilder(
    column: $table.inviteAcceptedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get inviteRejectedAt => $composableBuilder(
    column: $table.inviteRejectedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get invited => $composableBuilder(
    column: $table.invited,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get banned => $composableBuilder(
    column: $table.banned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get banExpires => $composableBuilder(
    column: $table.banExpires,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get pinnedAt => $composableBuilder(
    column: $table.pinnedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isModerator => $composableBuilder(
    column: $table.isModerator,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get custom => $composableBuilder(
    column: $table.custom,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get notificationsMuted => $composableBuilder(
    column: $table.notificationsMuted,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get banFromFutureChannels => $composableBuilder(
    column: $table.banFromFutureChannels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get futureChannelBanExpires => $composableBuilder(
    column: $table.futureChannelBanExpires,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get deletedAt => $composableBuilder(
    column: $table.deletedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deletedMessages => $composableBuilder(
    column: $table.deletedMessages,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelCid {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembersTableAnnotationComposer extends Composer<_$DriftChatDatabase, $MembersTable> {
  $$MembersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<String> get channelRole => $composableBuilder(
    column: $table.channelRole,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get inviteAcceptedAt => $composableBuilder(
    column: $table.inviteAcceptedAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get inviteRejectedAt => $composableBuilder(
    column: $table.inviteRejectedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get invited => $composableBuilder(column: $table.invited, builder: (column) => column);

  GeneratedColumn<bool> get banned => $composableBuilder(column: $table.banned, builder: (column) => column);

  GeneratedColumn<DateTime> get banExpires => $composableBuilder(
    column: $table.banExpires,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get shadowBanned => $composableBuilder(
    column: $table.shadowBanned,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get pinnedAt => $composableBuilder(column: $table.pinnedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get archivedAt => $composableBuilder(
    column: $table.archivedAt,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isModerator => $composableBuilder(
    column: $table.isModerator,
    builder: (column) => column,
  );

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get custom =>
      $composableBuilder(column: $table.custom, builder: (column) => column);

  GeneratedColumn<bool> get notificationsMuted => $composableBuilder(
    column: $table.notificationsMuted,
    builder: (column) => column,
  );

  GeneratedColumn<String> get status => $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<bool> get banFromFutureChannels => $composableBuilder(
    column: $table.banFromFutureChannels,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get futureChannelBanExpires => $composableBuilder(
    column: $table.futureChannelBanExpires,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get deletedAt => $composableBuilder(column: $table.deletedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt => $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt => $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<String>, String> get deletedMessages => $composableBuilder(
    column: $table.deletedMessages,
    builder: (column) => column,
  );

  $$ChannelsTableAnnotationComposer get channelCid {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$MembersTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $MembersTable,
          MemberEntity,
          $$MembersTableFilterComposer,
          $$MembersTableOrderingComposer,
          $$MembersTableAnnotationComposer,
          $$MembersTableCreateCompanionBuilder,
          $$MembersTableUpdateCompanionBuilder,
          (MemberEntity, $$MembersTableReferences),
          MemberEntity,
          PrefetchHooks Function({bool channelCid})
        > {
  $$MembersTableTableManager(_$DriftChatDatabase db, $MembersTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$MembersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$MembersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$MembersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> userId = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<String?> channelRole = const Value.absent(),
                Value<DateTime?> inviteAcceptedAt = const Value.absent(),
                Value<DateTime?> inviteRejectedAt = const Value.absent(),
                Value<bool> invited = const Value.absent(),
                Value<bool> banned = const Value.absent(),
                Value<DateTime?> banExpires = const Value.absent(),
                Value<bool> shadowBanned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<bool> isModerator = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<bool?> notificationsMuted = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool?> banFromFutureChannels = const Value.absent(),
                Value<DateTime?> futureChannelBanExpires = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<List<String>> deletedMessages = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion(
                userId: userId,
                channelCid: channelCid,
                channelRole: channelRole,
                inviteAcceptedAt: inviteAcceptedAt,
                inviteRejectedAt: inviteRejectedAt,
                invited: invited,
                banned: banned,
                banExpires: banExpires,
                shadowBanned: shadowBanned,
                pinnedAt: pinnedAt,
                archivedAt: archivedAt,
                isModerator: isModerator,
                custom: custom,
                notificationsMuted: notificationsMuted,
                status: status,
                banFromFutureChannels: banFromFutureChannels,
                futureChannelBanExpires: futureChannelBanExpires,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedMessages: deletedMessages,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String userId,
                required String channelCid,
                Value<String?> channelRole = const Value.absent(),
                Value<DateTime?> inviteAcceptedAt = const Value.absent(),
                Value<DateTime?> inviteRejectedAt = const Value.absent(),
                Value<bool> invited = const Value.absent(),
                Value<bool> banned = const Value.absent(),
                Value<DateTime?> banExpires = const Value.absent(),
                Value<bool> shadowBanned = const Value.absent(),
                Value<DateTime?> pinnedAt = const Value.absent(),
                Value<DateTime?> archivedAt = const Value.absent(),
                Value<bool> isModerator = const Value.absent(),
                Value<Map<String, dynamic>?> custom = const Value.absent(),
                Value<bool?> notificationsMuted = const Value.absent(),
                Value<String?> status = const Value.absent(),
                Value<bool?> banFromFutureChannels = const Value.absent(),
                Value<DateTime?> futureChannelBanExpires = const Value.absent(),
                Value<DateTime?> deletedAt = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                required List<String> deletedMessages,
                Value<int> rowid = const Value.absent(),
              }) => MembersCompanion.insert(
                userId: userId,
                channelCid: channelCid,
                channelRole: channelRole,
                inviteAcceptedAt: inviteAcceptedAt,
                inviteRejectedAt: inviteRejectedAt,
                invited: invited,
                banned: banned,
                banExpires: banExpires,
                shadowBanned: shadowBanned,
                pinnedAt: pinnedAt,
                archivedAt: archivedAt,
                isModerator: isModerator,
                custom: custom,
                notificationsMuted: notificationsMuted,
                status: status,
                banFromFutureChannels: banFromFutureChannels,
                futureChannelBanExpires: futureChannelBanExpires,
                deletedAt: deletedAt,
                createdAt: createdAt,
                updatedAt: updatedAt,
                deletedMessages: deletedMessages,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$MembersTable, MemberEntity>(table),
                  $$MembersTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelCid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (channelCid) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.channelCid,
                                referencedTable: $$MembersTableReferences._channelCidTable(db),
                                referencedColumn: $$MembersTableReferences._channelCidTable(db).cid,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$MembersTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $MembersTable,
      MemberEntity,
      $$MembersTableFilterComposer,
      $$MembersTableOrderingComposer,
      $$MembersTableAnnotationComposer,
      $$MembersTableCreateCompanionBuilder,
      $$MembersTableUpdateCompanionBuilder,
      (MemberEntity, $$MembersTableReferences),
      MemberEntity,
      PrefetchHooks Function({bool channelCid})
    >;
typedef $$ReadsTableCreateCompanionBuilder =
    ReadsCompanion Function({
      required DateTime lastRead,
      required String userId,
      required String channelCid,
      Value<int> unreadMessages,
      Value<String?> lastReadMessageId,
      Value<DateTime?> lastDeliveredAt,
      Value<String?> lastDeliveredMessageId,
      Value<int> rowid,
    });
typedef $$ReadsTableUpdateCompanionBuilder =
    ReadsCompanion Function({
      Value<DateTime> lastRead,
      Value<String> userId,
      Value<String> channelCid,
      Value<int> unreadMessages,
      Value<String?> lastReadMessageId,
      Value<DateTime?> lastDeliveredAt,
      Value<String?> lastDeliveredMessageId,
      Value<int> rowid,
    });

final class $$ReadsTableReferences extends BaseReferences<_$DriftChatDatabase, $ReadsTable, ReadEntity> {
  $$ReadsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $ChannelsTable _channelCidTable(_$DriftChatDatabase db) =>
      db.channels.createAlias('reads__channel_cid__channels__cid');

  $$ChannelsTableProcessedTableManager get channelCid {
    final $_column = $_itemColumn<String>('channel_cid')!;

    final manager = $$ChannelsTableTableManager(
      $_db,
      $_db.channels,
    ).filter((f) => f.cid.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_channelCidTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ReadsTableFilterComposer extends Composer<_$DriftChatDatabase, $ReadsTable> {
  $$ReadsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<DateTime> get lastRead => $composableBuilder(
    column: $table.lastRead,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadMessages => $composableBuilder(
    column: $table.unreadMessages,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastDeliveredAt => $composableBuilder(
    column: $table.lastDeliveredAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastDeliveredMessageId => $composableBuilder(
    column: $table.lastDeliveredMessageId,
    builder: (column) => ColumnFilters(column),
  );

  $$ChannelsTableFilterComposer get channelCid {
    final $$ChannelsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableFilterComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadsTableOrderingComposer extends Composer<_$DriftChatDatabase, $ReadsTable> {
  $$ReadsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<DateTime> get lastRead => $composableBuilder(
    column: $table.lastRead,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get userId => $composableBuilder(
    column: $table.userId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadMessages => $composableBuilder(
    column: $table.unreadMessages,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastDeliveredAt => $composableBuilder(
    column: $table.lastDeliveredAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastDeliveredMessageId => $composableBuilder(
    column: $table.lastDeliveredMessageId,
    builder: (column) => ColumnOrderings(column),
  );

  $$ChannelsTableOrderingComposer get channelCid {
    final $$ChannelsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableOrderingComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $ReadsTable> {
  $$ReadsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<DateTime> get lastRead => $composableBuilder(column: $table.lastRead, builder: (column) => column);

  GeneratedColumn<String> get userId => $composableBuilder(column: $table.userId, builder: (column) => column);

  GeneratedColumn<int> get unreadMessages => $composableBuilder(
    column: $table.unreadMessages,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastReadMessageId => $composableBuilder(
    column: $table.lastReadMessageId,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastDeliveredAt => $composableBuilder(
    column: $table.lastDeliveredAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastDeliveredMessageId => $composableBuilder(
    column: $table.lastDeliveredMessageId,
    builder: (column) => column,
  );

  $$ChannelsTableAnnotationComposer get channelCid {
    final $$ChannelsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.channelCid,
      referencedTable: $db.channels,
      getReferencedColumn: (t) => t.cid,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ChannelsTableAnnotationComposer(
            $db: $db,
            $table: $db.channels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer: $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ReadsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ReadsTable,
          ReadEntity,
          $$ReadsTableFilterComposer,
          $$ReadsTableOrderingComposer,
          $$ReadsTableAnnotationComposer,
          $$ReadsTableCreateCompanionBuilder,
          $$ReadsTableUpdateCompanionBuilder,
          (ReadEntity, $$ReadsTableReferences),
          ReadEntity,
          PrefetchHooks Function({bool channelCid})
        > {
  $$ReadsTableTableManager(_$DriftChatDatabase db, $ReadsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ReadsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ReadsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ReadsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> lastRead = const Value.absent(),
                Value<String> userId = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<int> unreadMessages = const Value.absent(),
                Value<String?> lastReadMessageId = const Value.absent(),
                Value<DateTime?> lastDeliveredAt = const Value.absent(),
                Value<String?> lastDeliveredMessageId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadsCompanion(
                lastRead: lastRead,
                userId: userId,
                channelCid: channelCid,
                unreadMessages: unreadMessages,
                lastReadMessageId: lastReadMessageId,
                lastDeliveredAt: lastDeliveredAt,
                lastDeliveredMessageId: lastDeliveredMessageId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime lastRead,
                required String userId,
                required String channelCid,
                Value<int> unreadMessages = const Value.absent(),
                Value<String?> lastReadMessageId = const Value.absent(),
                Value<DateTime?> lastDeliveredAt = const Value.absent(),
                Value<String?> lastDeliveredMessageId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReadsCompanion.insert(
                lastRead: lastRead,
                userId: userId,
                channelCid: channelCid,
                unreadMessages: unreadMessages,
                lastReadMessageId: lastReadMessageId,
                lastDeliveredAt: lastDeliveredAt,
                lastDeliveredMessageId: lastDeliveredMessageId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ReadsTable, ReadEntity>(table),
                  $$ReadsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({channelCid = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (channelCid) {
                      state =
                          state.withJoin(
                                currentTable: table,
                                currentColumn: table.channelCid,
                                referencedTable: $$ReadsTableReferences._channelCidTable(db),
                                referencedColumn: $$ReadsTableReferences._channelCidTable(db).cid,
                              )
                              as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$ReadsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ReadsTable,
      ReadEntity,
      $$ReadsTableFilterComposer,
      $$ReadsTableOrderingComposer,
      $$ReadsTableAnnotationComposer,
      $$ReadsTableCreateCompanionBuilder,
      $$ReadsTableUpdateCompanionBuilder,
      (ReadEntity, $$ReadsTableReferences),
      ReadEntity,
      PrefetchHooks Function({bool channelCid})
    >;
typedef $$ChannelQueriesTableCreateCompanionBuilder =
    ChannelQueriesCompanion Function({
      required String queryHash,
      required String channelCid,
      Value<int> rowid,
    });
typedef $$ChannelQueriesTableUpdateCompanionBuilder =
    ChannelQueriesCompanion Function({
      Value<String> queryHash,
      Value<String> channelCid,
      Value<int> rowid,
    });

class $$ChannelQueriesTableFilterComposer extends Composer<_$DriftChatDatabase, $ChannelQueriesTable> {
  $$ChannelQueriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get queryHash => $composableBuilder(
    column: $table.queryHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ChannelQueriesTableOrderingComposer extends Composer<_$DriftChatDatabase, $ChannelQueriesTable> {
  $$ChannelQueriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get queryHash => $composableBuilder(
    column: $table.queryHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChannelQueriesTableAnnotationComposer extends Composer<_$DriftChatDatabase, $ChannelQueriesTable> {
  $$ChannelQueriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get queryHash => $composableBuilder(column: $table.queryHash, builder: (column) => column);

  GeneratedColumn<String> get channelCid => $composableBuilder(
    column: $table.channelCid,
    builder: (column) => column,
  );
}

class $$ChannelQueriesTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ChannelQueriesTable,
          ChannelQueryEntity,
          $$ChannelQueriesTableFilterComposer,
          $$ChannelQueriesTableOrderingComposer,
          $$ChannelQueriesTableAnnotationComposer,
          $$ChannelQueriesTableCreateCompanionBuilder,
          $$ChannelQueriesTableUpdateCompanionBuilder,
          (
            ChannelQueryEntity,
            BaseReferences<_$DriftChatDatabase, $ChannelQueriesTable, ChannelQueryEntity>,
          ),
          ChannelQueryEntity,
          PrefetchHooks Function()
        > {
  $$ChannelQueriesTableTableManager(
    _$DriftChatDatabase db,
    $ChannelQueriesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ChannelQueriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ChannelQueriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ChannelQueriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> queryHash = const Value.absent(),
                Value<String> channelCid = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelQueriesCompanion(
                queryHash: queryHash,
                channelCid: channelCid,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String queryHash,
                required String channelCid,
                Value<int> rowid = const Value.absent(),
              }) => ChannelQueriesCompanion.insert(
                queryHash: queryHash,
                channelCid: channelCid,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChannelQueriesTable, ChannelQueryEntity>(table),
                  BaseReferences<_$DriftChatDatabase, $ChannelQueriesTable, ChannelQueryEntity>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChannelQueriesTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ChannelQueriesTable,
      ChannelQueryEntity,
      $$ChannelQueriesTableFilterComposer,
      $$ChannelQueriesTableOrderingComposer,
      $$ChannelQueriesTableAnnotationComposer,
      $$ChannelQueriesTableCreateCompanionBuilder,
      $$ChannelQueriesTableUpdateCompanionBuilder,
      (
        ChannelQueryEntity,
        BaseReferences<_$DriftChatDatabase, $ChannelQueriesTable, ChannelQueryEntity>,
      ),
      ChannelQueryEntity,
      PrefetchHooks Function()
    >;
typedef $$ChannelQueriesMetadataTableCreateCompanionBuilder =
    ChannelQueriesMetadataCompanion Function({
      required String queryHash,
      Value<ChannelFilter?> filter,
      required List<ChannelSort> sort,
      Value<int> rowid,
    });
typedef $$ChannelQueriesMetadataTableUpdateCompanionBuilder =
    ChannelQueriesMetadataCompanion Function({
      Value<String> queryHash,
      Value<ChannelFilter?> filter,
      Value<List<ChannelSort>> sort,
      Value<int> rowid,
    });

class $$ChannelQueriesMetadataTableFilterComposer extends Composer<_$DriftChatDatabase, $ChannelQueriesMetadataTable> {
  $$ChannelQueriesMetadataTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get queryHash => $composableBuilder(
    column: $table.queryHash,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<ChannelFilter?, ChannelFilter, String> get filter => $composableBuilder(
    column: $table.filter,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnWithTypeConverterFilters<List<ChannelSort>, List<ChannelSort>, String> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );
}

class $$ChannelQueriesMetadataTableOrderingComposer
    extends Composer<_$DriftChatDatabase, $ChannelQueriesMetadataTable> {
  $$ChannelQueriesMetadataTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get queryHash => $composableBuilder(
    column: $table.queryHash,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get filter => $composableBuilder(
    column: $table.filter,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get sort => $composableBuilder(
    column: $table.sort,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ChannelQueriesMetadataTableAnnotationComposer
    extends Composer<_$DriftChatDatabase, $ChannelQueriesMetadataTable> {
  $$ChannelQueriesMetadataTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get queryHash => $composableBuilder(column: $table.queryHash, builder: (column) => column);

  GeneratedColumnWithTypeConverter<ChannelFilter?, String> get filter =>
      $composableBuilder(column: $table.filter, builder: (column) => column);

  GeneratedColumnWithTypeConverter<List<ChannelSort>, String> get sort =>
      $composableBuilder(column: $table.sort, builder: (column) => column);
}

class $$ChannelQueriesMetadataTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ChannelQueriesMetadataTable,
          ChannelQueryMetadataEntity,
          $$ChannelQueriesMetadataTableFilterComposer,
          $$ChannelQueriesMetadataTableOrderingComposer,
          $$ChannelQueriesMetadataTableAnnotationComposer,
          $$ChannelQueriesMetadataTableCreateCompanionBuilder,
          $$ChannelQueriesMetadataTableUpdateCompanionBuilder,
          (
            ChannelQueryMetadataEntity,
            BaseReferences<_$DriftChatDatabase, $ChannelQueriesMetadataTable, ChannelQueryMetadataEntity>,
          ),
          ChannelQueryMetadataEntity,
          PrefetchHooks Function()
        > {
  $$ChannelQueriesMetadataTableTableManager(
    _$DriftChatDatabase db,
    $ChannelQueriesMetadataTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ChannelQueriesMetadataTableFilterComposer(
            $db: db,
            $table: table,
          ),
          createOrderingComposer: () => $$ChannelQueriesMetadataTableOrderingComposer(
            $db: db,
            $table: table,
          ),
          createComputedFieldComposer: () => $$ChannelQueriesMetadataTableAnnotationComposer(
            $db: db,
            $table: table,
          ),
          updateCompanionCallback:
              ({
                Value<String> queryHash = const Value.absent(),
                Value<ChannelFilter?> filter = const Value.absent(),
                Value<List<ChannelSort>> sort = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ChannelQueriesMetadataCompanion(
                queryHash: queryHash,
                filter: filter,
                sort: sort,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String queryHash,
                Value<ChannelFilter?> filter = const Value.absent(),
                required List<ChannelSort> sort,
                Value<int> rowid = const Value.absent(),
              }) => ChannelQueriesMetadataCompanion.insert(
                queryHash: queryHash,
                filter: filter,
                sort: sort,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ChannelQueriesMetadataTable, ChannelQueryMetadataEntity>(table),
                  BaseReferences<_$DriftChatDatabase, $ChannelQueriesMetadataTable, ChannelQueryMetadataEntity>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ChannelQueriesMetadataTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ChannelQueriesMetadataTable,
      ChannelQueryMetadataEntity,
      $$ChannelQueriesMetadataTableFilterComposer,
      $$ChannelQueriesMetadataTableOrderingComposer,
      $$ChannelQueriesMetadataTableAnnotationComposer,
      $$ChannelQueriesMetadataTableCreateCompanionBuilder,
      $$ChannelQueriesMetadataTableUpdateCompanionBuilder,
      (
        ChannelQueryMetadataEntity,
        BaseReferences<_$DriftChatDatabase, $ChannelQueriesMetadataTable, ChannelQueryMetadataEntity>,
      ),
      ChannelQueryMetadataEntity,
      PrefetchHooks Function()
    >;
typedef $$ConnectionEventsTableCreateCompanionBuilder =
    ConnectionEventsCompanion Function({
      Value<int> id,
      required String type,
      Value<Map<String, dynamic>?> ownUser,
      Value<int?> totalUnreadCount,
      Value<int?> unreadChannels,
      Value<DateTime?> lastEventAt,
      Value<DateTime?> lastSyncAt,
    });
typedef $$ConnectionEventsTableUpdateCompanionBuilder =
    ConnectionEventsCompanion Function({
      Value<int> id,
      Value<String> type,
      Value<Map<String, dynamic>?> ownUser,
      Value<int?> totalUnreadCount,
      Value<int?> unreadChannels,
      Value<DateTime?> lastEventAt,
      Value<DateTime?> lastSyncAt,
    });

class $$ConnectionEventsTableFilterComposer extends Composer<_$DriftChatDatabase, $ConnectionEventsTable> {
  $$ConnectionEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnFilters(column),
  );

  ColumnWithTypeConverterFilters<Map<String, dynamic>?, Map<String, dynamic>, String> get ownUser => $composableBuilder(
    column: $table.ownUser,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get totalUnreadCount => $composableBuilder(
    column: $table.totalUnreadCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get unreadChannels => $composableBuilder(
    column: $table.unreadChannels,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastEventAt => $composableBuilder(
    column: $table.lastEventAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ConnectionEventsTableOrderingComposer extends Composer<_$DriftChatDatabase, $ConnectionEventsTable> {
  $$ConnectionEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get type => $composableBuilder(
    column: $table.type,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get ownUser => $composableBuilder(
    column: $table.ownUser,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get totalUnreadCount => $composableBuilder(
    column: $table.totalUnreadCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get unreadChannels => $composableBuilder(
    column: $table.unreadChannels,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastEventAt => $composableBuilder(
    column: $table.lastEventAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ConnectionEventsTableAnnotationComposer extends Composer<_$DriftChatDatabase, $ConnectionEventsTable> {
  $$ConnectionEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id => $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get type => $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumnWithTypeConverter<Map<String, dynamic>?, String> get ownUser =>
      $composableBuilder(column: $table.ownUser, builder: (column) => column);

  GeneratedColumn<int> get totalUnreadCount => $composableBuilder(
    column: $table.totalUnreadCount,
    builder: (column) => column,
  );

  GeneratedColumn<int> get unreadChannels => $composableBuilder(
    column: $table.unreadChannels,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastEventAt => $composableBuilder(
    column: $table.lastEventAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get lastSyncAt => $composableBuilder(
    column: $table.lastSyncAt,
    builder: (column) => column,
  );
}

class $$ConnectionEventsTableTableManager
    extends
        RootTableManager<
          _$DriftChatDatabase,
          $ConnectionEventsTable,
          ConnectionEventEntity,
          $$ConnectionEventsTableFilterComposer,
          $$ConnectionEventsTableOrderingComposer,
          $$ConnectionEventsTableAnnotationComposer,
          $$ConnectionEventsTableCreateCompanionBuilder,
          $$ConnectionEventsTableUpdateCompanionBuilder,
          (
            ConnectionEventEntity,
            BaseReferences<_$DriftChatDatabase, $ConnectionEventsTable, ConnectionEventEntity>,
          ),
          ConnectionEventEntity,
          PrefetchHooks Function()
        > {
  $$ConnectionEventsTableTableManager(
    _$DriftChatDatabase db,
    $ConnectionEventsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () => $$ConnectionEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () => $$ConnectionEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () => $$ConnectionEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> type = const Value.absent(),
                Value<Map<String, dynamic>?> ownUser = const Value.absent(),
                Value<int?> totalUnreadCount = const Value.absent(),
                Value<int?> unreadChannels = const Value.absent(),
                Value<DateTime?> lastEventAt = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
              }) => ConnectionEventsCompanion(
                id: id,
                type: type,
                ownUser: ownUser,
                totalUnreadCount: totalUnreadCount,
                unreadChannels: unreadChannels,
                lastEventAt: lastEventAt,
                lastSyncAt: lastSyncAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String type,
                Value<Map<String, dynamic>?> ownUser = const Value.absent(),
                Value<int?> totalUnreadCount = const Value.absent(),
                Value<int?> unreadChannels = const Value.absent(),
                Value<DateTime?> lastEventAt = const Value.absent(),
                Value<DateTime?> lastSyncAt = const Value.absent(),
              }) => ConnectionEventsCompanion.insert(
                id: id,
                type: type,
                ownUser: ownUser,
                totalUnreadCount: totalUnreadCount,
                unreadChannels: unreadChannels,
                lastEventAt: lastEventAt,
                lastSyncAt: lastSyncAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ConnectionEventsTable, ConnectionEventEntity>(
                    table,
                  ),
                  BaseReferences<_$DriftChatDatabase, $ConnectionEventsTable, ConnectionEventEntity>(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ConnectionEventsTableProcessedTableManager =
    ProcessedTableManager<
      _$DriftChatDatabase,
      $ConnectionEventsTable,
      ConnectionEventEntity,
      $$ConnectionEventsTableFilterComposer,
      $$ConnectionEventsTableOrderingComposer,
      $$ConnectionEventsTableAnnotationComposer,
      $$ConnectionEventsTableCreateCompanionBuilder,
      $$ConnectionEventsTableUpdateCompanionBuilder,
      (
        ConnectionEventEntity,
        BaseReferences<_$DriftChatDatabase, $ConnectionEventsTable, ConnectionEventEntity>,
      ),
      ConnectionEventEntity,
      PrefetchHooks Function()
    >;

class $DriftChatDatabaseManager {
  final _$DriftChatDatabase _db;
  $DriftChatDatabaseManager(this._db);
  $$ChannelsTableTableManager get channels => $$ChannelsTableTableManager(_db, _db.channels);
  $$MessagesTableTableManager get messages => $$MessagesTableTableManager(_db, _db.messages);
  $$DraftMessagesTableTableManager get draftMessages => $$DraftMessagesTableTableManager(_db, _db.draftMessages);
  $$LocationsTableTableManager get locations => $$LocationsTableTableManager(_db, _db.locations);
  $$PinnedMessagesTableTableManager get pinnedMessages => $$PinnedMessagesTableTableManager(_db, _db.pinnedMessages);
  $$PollsTableTableManager get polls => $$PollsTableTableManager(_db, _db.polls);
  $$PollVotesTableTableManager get pollVotes => $$PollVotesTableTableManager(_db, _db.pollVotes);
  $$PinnedMessageReactionsTableTableManager get pinnedMessageReactions => $$PinnedMessageReactionsTableTableManager(
    _db,
    _db.pinnedMessageReactions,
  );
  $$ReactionsTableTableManager get reactions => $$ReactionsTableTableManager(_db, _db.reactions);
  $$UsersTableTableManager get users => $$UsersTableTableManager(_db, _db.users);
  $$MembersTableTableManager get members => $$MembersTableTableManager(_db, _db.members);
  $$ReadsTableTableManager get reads => $$ReadsTableTableManager(_db, _db.reads);
  $$ChannelQueriesTableTableManager get channelQueries => $$ChannelQueriesTableTableManager(_db, _db.channelQueries);
  $$ChannelQueriesMetadataTableTableManager get channelQueriesMetadata => $$ChannelQueriesMetadataTableTableManager(
    _db,
    _db.channelQueriesMetadata,
  );
  $$ConnectionEventsTableTableManager get connectionEvents =>
      $$ConnectionEventsTableTableManager(_db, _db.connectionEvents);
}
