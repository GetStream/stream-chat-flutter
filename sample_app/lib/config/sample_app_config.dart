import 'package:flutter/material.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';
import 'package:stream_chat_localizations/stream_chat_localizations.dart';
import 'package:streaming_shared_preferences/streaming_shared_preferences.dart';

// ---------------------------------------------------------------------------
// Preference keys
// ---------------------------------------------------------------------------

const _kThemeMode = 'config.themeMode';
const _kSurfaceStyle = 'config.surfaceStyle';
const _kAppBarSurfaceStyle = 'config.appBarSurfaceStyle';
const _kBottomAppBarSurfaceStyle = 'config.bottomAppBarSurfaceStyle';
const _kBottomNavBarSurfaceStyle = 'config.bottomNavBarSurfaceStyle';
const _kComposerSurfaceStyle = 'config.composerSurfaceStyle';
const _kChannelHeaderSurfaceStyle = 'config.channelHeaderSurfaceStyle';
const _kThreadHeaderSurfaceStyle = 'config.threadHeaderSurfaceStyle';
const _kForceRtl = 'config.forceRtl';
const _kEnableDynamicColor = 'config.enableDynamicColor';
const _kEnableReminderActions = 'config.enableReminderActions';
const _kEnableScheduledMessages = 'config.enableScheduledMessages';
const _kEnableDeleteForMe = 'config.enableDeleteForMe';
const _kEnableMessageInfo = 'config.enableMessageInfo';
const _kEnableMessageTranslation = 'config.enableMessageTranslation';
const _kEnableLocationSharing = 'config.enableLocationSharing';
const _kEnableUnifiedSearch = 'config.enableUnifiedSearch';
const _kUnifiedSearchPeople = 'config.unifiedSearchPeople';
const _kUnifiedSearchMemberNames = 'config.unifiedSearchMemberNames';
const _kShowTranscriptLanguages = 'config.showTranscriptLanguages';
const _kDraftMessagesEnabled = 'config.draftMessagesEnabled';
const _kEnforceUniqueReactions = 'config.enforceUniqueReactions';
const _kReactionType = 'config.reactionType';
const _kReactionPosition = 'config.reactionPosition';
const _kLocale = 'config.locale';

const _sentinel = Object();

/// Locales supported by the sample app, derived from
/// [kStreamChatSupportedLanguages].
final supportedLocales = kStreamChatSupportedLanguages.map(Locale.new).toList();

// ---------------------------------------------------------------------------
// SampleAppConfigData
// ---------------------------------------------------------------------------

/// Immutable configuration data for the sample app.
///
/// Holds both sample-app-specific flags and chat configuration flags.
@immutable
class SampleAppConfigData {
  /// Creates a configuration with sensible defaults.
  factory SampleAppConfigData({
    Locale? locale,
    ThemeMode themeMode = .system,
    StreamSurfaceStyle surfaceStyle = .regular,
    StreamSurfaceStyle? appBarSurfaceStyle,
    StreamSurfaceStyle? bottomAppBarSurfaceStyle,
    StreamSurfaceStyle? bottomNavBarSurfaceStyle,
    StreamSurfaceStyle? composerSurfaceStyle,
    StreamSurfaceStyle? channelHeaderSurfaceStyle,
    StreamSurfaceStyle? threadHeaderSurfaceStyle,
    bool forceRtl = false,
    bool enableDynamicColor = false,
    bool enableReminderActions = false,
    bool enableScheduledMessages = false,
    bool enableDeleteForMe = false,
    bool enableMessageInfo = false,
    bool enableMessageTranslation = false,
    bool enableLocationSharing = false,
    bool enableUnifiedSearch = true,
    bool unifiedSearchPeople = true,
    bool unifiedSearchMemberNames = false,
    bool showTranscriptLanguages = false,
    bool draftMessagesEnabled = true,
    bool enforceUniqueReactions = false,
    StreamReactionsType? reactionType,
    StreamReactionsPosition? reactionPosition,
  }) {
    return SampleAppConfigData.raw(
      themeMode: themeMode,
      surfaceStyle: surfaceStyle,
      appBarSurfaceStyle: appBarSurfaceStyle,
      bottomAppBarSurfaceStyle: bottomAppBarSurfaceStyle,
      bottomNavBarSurfaceStyle: bottomNavBarSurfaceStyle,
      composerSurfaceStyle: composerSurfaceStyle,
      channelHeaderSurfaceStyle: channelHeaderSurfaceStyle,
      threadHeaderSurfaceStyle: threadHeaderSurfaceStyle,
      locale: locale,
      forceRtl: forceRtl,
      enableDynamicColor: enableDynamicColor,
      enableReminderActions: enableReminderActions,
      enableScheduledMessages: enableScheduledMessages,
      enableDeleteForMe: enableDeleteForMe,
      enableMessageInfo: enableMessageInfo,
      enableMessageTranslation: enableMessageTranslation,
      enableLocationSharing: enableLocationSharing,
      enableUnifiedSearch: enableUnifiedSearch,
      unifiedSearchPeople: unifiedSearchPeople,
      unifiedSearchMemberNames: unifiedSearchMemberNames,
      showTranscriptLanguages: showTranscriptLanguages,
      draftMessagesEnabled: draftMessagesEnabled,
      enforceUniqueReactions: enforceUniqueReactions,
      reactionType: reactionType,
      reactionPosition: reactionPosition,
    );
  }

  /// Raw constructor used internally and by persistence.
  const SampleAppConfigData.raw({
    required this.themeMode,
    required this.surfaceStyle,
    required this.appBarSurfaceStyle,
    required this.bottomAppBarSurfaceStyle,
    required this.bottomNavBarSurfaceStyle,
    required this.composerSurfaceStyle,
    required this.channelHeaderSurfaceStyle,
    required this.threadHeaderSurfaceStyle,
    required this.locale,
    required this.forceRtl,
    required this.enableDynamicColor,
    required this.enableReminderActions,
    required this.enableScheduledMessages,
    required this.enableDeleteForMe,
    required this.enableMessageInfo,
    required this.enableMessageTranslation,
    required this.enableLocationSharing,
    required this.enableUnifiedSearch,
    required this.unifiedSearchPeople,
    required this.unifiedSearchMemberNames,
    required this.showTranscriptLanguages,
    required this.draftMessagesEnabled,
    required this.enforceUniqueReactions,
    required this.reactionType,
    required this.reactionPosition,
  });

  /// Loads config from [StreamingSharedPreferences], falling back to defaults.
  factory SampleAppConfigData.fromPreferences(StreamingSharedPreferences prefs) {
    final localeStr = prefs.getString(_kLocale, defaultValue: '').getValue();
    final surfaceStyleIndex = prefs.getInt(_kSurfaceStyle, defaultValue: StreamSurfaceStyle.regular.index).getValue();
    return SampleAppConfigData.raw(
      themeMode: ThemeMode.values[prefs.getInt(_kThemeMode, defaultValue: ThemeMode.system.index).getValue()],
      surfaceStyle: StreamSurfaceStyle.values[surfaceStyleIndex.clamp(0, StreamSurfaceStyle.values.length - 1)],
      appBarSurfaceStyle: _intToSurfaceStyle(prefs.getInt(_kAppBarSurfaceStyle, defaultValue: -1).getValue()),
      bottomAppBarSurfaceStyle: _intToSurfaceStyle(
        prefs.getInt(_kBottomAppBarSurfaceStyle, defaultValue: -1).getValue(),
      ),
      bottomNavBarSurfaceStyle: _intToSurfaceStyle(
        prefs.getInt(_kBottomNavBarSurfaceStyle, defaultValue: -1).getValue(),
      ),
      composerSurfaceStyle: _intToSurfaceStyle(prefs.getInt(_kComposerSurfaceStyle, defaultValue: -1).getValue()),
      channelHeaderSurfaceStyle: _intToSurfaceStyle(
        prefs.getInt(_kChannelHeaderSurfaceStyle, defaultValue: -1).getValue(),
      ),
      threadHeaderSurfaceStyle: _intToSurfaceStyle(
        prefs.getInt(_kThreadHeaderSurfaceStyle, defaultValue: -1).getValue(),
      ),
      locale: localeStr.isEmpty ? null : Locale(localeStr),
      forceRtl: prefs.getBool(_kForceRtl, defaultValue: false).getValue(),
      enableDynamicColor: prefs.getBool(_kEnableDynamicColor, defaultValue: false).getValue(),
      enableReminderActions: prefs.getBool(_kEnableReminderActions, defaultValue: false).getValue(),
      enableScheduledMessages: prefs.getBool(_kEnableScheduledMessages, defaultValue: false).getValue(),
      enableDeleteForMe: prefs.getBool(_kEnableDeleteForMe, defaultValue: false).getValue(),
      enableMessageInfo: prefs.getBool(_kEnableMessageInfo, defaultValue: false).getValue(),
      enableMessageTranslation: prefs.getBool(_kEnableMessageTranslation, defaultValue: false).getValue(),
      enableLocationSharing: prefs.getBool(_kEnableLocationSharing, defaultValue: false).getValue(),
      enableUnifiedSearch: prefs.getBool(_kEnableUnifiedSearch, defaultValue: true).getValue(),
      unifiedSearchPeople: prefs.getBool(_kUnifiedSearchPeople, defaultValue: true).getValue(),
      unifiedSearchMemberNames: prefs.getBool(_kUnifiedSearchMemberNames, defaultValue: false).getValue(),
      showTranscriptLanguages: prefs.getBool(_kShowTranscriptLanguages, defaultValue: false).getValue(),
      draftMessagesEnabled: prefs.getBool(_kDraftMessagesEnabled, defaultValue: false).getValue(),
      enforceUniqueReactions: prefs.getBool(_kEnforceUniqueReactions, defaultValue: false).getValue(),
      reactionType: _intToReactionType(prefs.getInt(_kReactionType, defaultValue: -1).getValue()),
      reactionPosition: _intToReactionPosition(prefs.getInt(_kReactionPosition, defaultValue: -1).getValue()),
    );
  }

  // -- Sample-app-only flags ------------------------------------------------

  /// The theme mode for the app (system, light, dark).
  final ThemeMode themeMode;

  /// The visual style for the app chrome (app bar, composer, bottom bar).
  final StreamSurfaceStyle surfaceStyle;

  /// Per-component override for the app bar's surface style.
  ///
  /// Null leaves the component on [surfaceStyle].
  final StreamSurfaceStyle? appBarSurfaceStyle;

  /// Per-component override for the bottom app bar's surface style.
  ///
  /// Null leaves the component on [surfaceStyle].
  final StreamSurfaceStyle? bottomAppBarSurfaceStyle;

  /// Per-component override for the bottom nav bar's surface style.
  ///
  /// Null leaves the component on [surfaceStyle].
  final StreamSurfaceStyle? bottomNavBarSurfaceStyle;

  /// Per-component override for the message composer's surface style.
  ///
  /// Null leaves the component on [surfaceStyle].
  final StreamSurfaceStyle? composerSurfaceStyle;

  /// Per-component override for the channel header, applied through the SDK's
  /// own `channelHeaderTheme` rather than `StreamAppBarTheme`.
  ///
  /// A separate resolution path worth exercising: it reaches the header's chrome
  /// through the chat theme, and the body inset through the page.
  ///
  /// Null leaves the header on [appBarSurfaceStyle], then [surfaceStyle].
  final StreamSurfaceStyle? channelHeaderSurfaceStyle;

  /// Per-component override for the thread header, applied through the SDK's own
  /// `threadHeaderTheme`.
  ///
  /// Null leaves the header on [appBarSurfaceStyle], then [surfaceStyle].
  final StreamSurfaceStyle? threadHeaderSurfaceStyle;

  /// The locale override for the app. When null, the system locale is used.
  final Locale? locale;

  /// Whether to force RTL layout direction.
  final bool forceRtl;

  /// Whether dynamic colors (derived from the OS/device palette) are used
  /// for theming, on platforms that support it.
  final bool enableDynamicColor;

  /// Whether reminder actions appear in the message context menu.
  final bool enableReminderActions;

  /// Whether the scheduled messages banner, tab and channel info entries
  /// appear.
  final bool enableScheduledMessages;

  /// Whether the "Delete for Me" action appears in the message context menu.
  final bool enableDeleteForMe;

  /// Whether the "Message Info" action appears in the message context menu.
  final bool enableMessageInfo;

  /// Whether message translations are surfaced: the "Translate Message"
  /// action in the message context menu, the SDK rendering a message's
  /// translation in place of its original text, and the translation
  /// annotation on messages that show one.
  ///
  /// When off, messages always render their original text, even if the
  /// backend already translated them.
  final bool enableMessageTranslation;

  /// Whether location sharing (attachment builder + picker) is enabled.
  final bool enableLocationSharing;

  /// Whether the channel list opens a unified search.
  final bool enableUnifiedSearch;

  /// Whether unified search also searches people.
  final bool unifiedSearchPeople;

  /// Whether unified search also finds channels by the names of their members.
  final bool unifiedSearchMemberNames;

  /// Whether voice message transcripts list the languages detected in them.
  final bool showTranscriptLanguages;

  // -- Chat config flags ----------------------------------------------------

  /// Whether draft messages are enabled.
  final bool draftMessagesEnabled;

  /// Whether a new reaction replaces the existing one.
  final bool enforceUniqueReactions;

  /// The visual type of the reactions display.
  final StreamReactionsType? reactionType;

  /// Where reactions appear relative to the message bubble.
  final StreamReactionsPosition? reactionPosition;

  // -- copyWith -------------------------------------------------------------

  /// Creates a copy with the given fields replaced.
  ///
  /// For nullable fields ([locale], [reactionType], [reactionPosition]),
  /// pass explicitly as `null` to reset to default/system.
  SampleAppConfigData copyWith({
    ThemeMode? themeMode,
    StreamSurfaceStyle? surfaceStyle,
    Object? appBarSurfaceStyle = _sentinel,
    Object? bottomAppBarSurfaceStyle = _sentinel,
    Object? bottomNavBarSurfaceStyle = _sentinel,
    Object? composerSurfaceStyle = _sentinel,
    Object? channelHeaderSurfaceStyle = _sentinel,
    Object? threadHeaderSurfaceStyle = _sentinel,
    Object? locale = _sentinel,
    bool? forceRtl,
    bool? enableDynamicColor,
    bool? enableReminderActions,
    bool? enableScheduledMessages,
    bool? enableDeleteForMe,
    bool? enableMessageInfo,
    bool? enableMessageTranslation,
    bool? enableLocationSharing,
    bool? enableUnifiedSearch,
    bool? unifiedSearchPeople,
    bool? unifiedSearchMemberNames,
    bool? showTranscriptLanguages,
    bool? draftMessagesEnabled,
    bool? enforceUniqueReactions,
    Object? reactionType = _sentinel,
    Object? reactionPosition = _sentinel,
  }) {
    return SampleAppConfigData.raw(
      themeMode: themeMode ?? this.themeMode,
      surfaceStyle: surfaceStyle ?? this.surfaceStyle,
      appBarSurfaceStyle: appBarSurfaceStyle == _sentinel
          ? this.appBarSurfaceStyle
          : appBarSurfaceStyle as StreamSurfaceStyle?,
      bottomAppBarSurfaceStyle: bottomAppBarSurfaceStyle == _sentinel
          ? this.bottomAppBarSurfaceStyle
          : bottomAppBarSurfaceStyle as StreamSurfaceStyle?,
      bottomNavBarSurfaceStyle: bottomNavBarSurfaceStyle == _sentinel
          ? this.bottomNavBarSurfaceStyle
          : bottomNavBarSurfaceStyle as StreamSurfaceStyle?,
      composerSurfaceStyle: composerSurfaceStyle == _sentinel
          ? this.composerSurfaceStyle
          : composerSurfaceStyle as StreamSurfaceStyle?,
      channelHeaderSurfaceStyle: channelHeaderSurfaceStyle == _sentinel
          ? this.channelHeaderSurfaceStyle
          : channelHeaderSurfaceStyle as StreamSurfaceStyle?,
      threadHeaderSurfaceStyle: threadHeaderSurfaceStyle == _sentinel
          ? this.threadHeaderSurfaceStyle
          : threadHeaderSurfaceStyle as StreamSurfaceStyle?,
      locale: locale == _sentinel ? this.locale : locale as Locale?,
      forceRtl: forceRtl ?? this.forceRtl,
      enableDynamicColor: enableDynamicColor ?? this.enableDynamicColor,
      enableReminderActions: enableReminderActions ?? this.enableReminderActions,
      enableScheduledMessages: enableScheduledMessages ?? this.enableScheduledMessages,
      enableDeleteForMe: enableDeleteForMe ?? this.enableDeleteForMe,
      enableMessageInfo: enableMessageInfo ?? this.enableMessageInfo,
      enableMessageTranslation: enableMessageTranslation ?? this.enableMessageTranslation,
      enableLocationSharing: enableLocationSharing ?? this.enableLocationSharing,
      enableUnifiedSearch: enableUnifiedSearch ?? this.enableUnifiedSearch,
      unifiedSearchPeople: unifiedSearchPeople ?? this.unifiedSearchPeople,
      unifiedSearchMemberNames: unifiedSearchMemberNames ?? this.unifiedSearchMemberNames,
      showTranscriptLanguages: showTranscriptLanguages ?? this.showTranscriptLanguages,
      draftMessagesEnabled: draftMessagesEnabled ?? this.draftMessagesEnabled,
      enforceUniqueReactions: enforceUniqueReactions ?? this.enforceUniqueReactions,
      reactionType: reactionType == _sentinel ? this.reactionType : reactionType as StreamReactionsType?,
      reactionPosition: reactionPosition == _sentinel
          ? this.reactionPosition
          : reactionPosition as StreamReactionsPosition?,
    );
  }

  // -- Persistence ----------------------------------------------------------

  /// Persists all fields to [StreamingSharedPreferences].
  void saveToPreferences(StreamingSharedPreferences prefs) {
    prefs.setInt(_kThemeMode, themeMode.index);
    prefs.setInt(_kSurfaceStyle, surfaceStyle.index);
    prefs.setInt(_kAppBarSurfaceStyle, _surfaceStyleToInt(appBarSurfaceStyle));
    prefs.setInt(_kBottomAppBarSurfaceStyle, _surfaceStyleToInt(bottomAppBarSurfaceStyle));
    prefs.setInt(_kBottomNavBarSurfaceStyle, _surfaceStyleToInt(bottomNavBarSurfaceStyle));
    prefs.setInt(_kComposerSurfaceStyle, _surfaceStyleToInt(composerSurfaceStyle));
    prefs.setInt(_kChannelHeaderSurfaceStyle, _surfaceStyleToInt(channelHeaderSurfaceStyle));
    prefs.setInt(_kThreadHeaderSurfaceStyle, _surfaceStyleToInt(threadHeaderSurfaceStyle));
    prefs.setString(_kLocale, locale?.languageCode ?? '');
    prefs.setBool(_kForceRtl, forceRtl);
    prefs.setBool(_kEnableDynamicColor, enableDynamicColor);
    prefs.setBool(_kEnableReminderActions, enableReminderActions);
    prefs.setBool(_kEnableScheduledMessages, enableScheduledMessages);
    prefs.setBool(_kEnableDeleteForMe, enableDeleteForMe);
    prefs.setBool(_kEnableMessageInfo, enableMessageInfo);
    prefs.setBool(_kEnableMessageTranslation, enableMessageTranslation);
    prefs.setBool(_kEnableLocationSharing, enableLocationSharing);
    prefs.setBool(_kEnableUnifiedSearch, enableUnifiedSearch);
    prefs.setBool(_kUnifiedSearchPeople, unifiedSearchPeople);
    prefs.setBool(_kUnifiedSearchMemberNames, unifiedSearchMemberNames);
    prefs.setBool(_kShowTranscriptLanguages, showTranscriptLanguages);
    prefs.setBool(_kDraftMessagesEnabled, draftMessagesEnabled);
    prefs.setBool(_kEnforceUniqueReactions, enforceUniqueReactions);
    prefs.setInt(_kReactionType, _reactionTypeToInt(reactionType));
    prefs.setInt(_kReactionPosition, _reactionPositionToInt(reactionPosition));
  }

  static StreamSurfaceStyle? _intToSurfaceStyle(int value) {
    if (value < 0 || value >= StreamSurfaceStyle.values.length) return null;
    return StreamSurfaceStyle.values[value];
  }

  static int _surfaceStyleToInt(StreamSurfaceStyle? value) => value?.index ?? -1;

  static StreamReactionsType? _intToReactionType(int value) {
    if (value < 0 || value >= StreamReactionsType.values.length) return null;
    return StreamReactionsType.values[value];
  }

  static StreamReactionsPosition? _intToReactionPosition(int value) {
    if (value < 0 || value >= StreamReactionsPosition.values.length) return null;
    return StreamReactionsPosition.values[value];
  }

  static int _reactionTypeToInt(StreamReactionsType? type) => type?.index ?? -1;

  static int _reactionPositionToInt(StreamReactionsPosition? position) => position?.index ?? -1;
}

// ---------------------------------------------------------------------------
// SampleAppConfig (StatefulWidget + InheritedWidget)
// ---------------------------------------------------------------------------

/// Provides [SampleAppConfigData] to the widget tree and manages mutable state.
///
/// Wraps its child in a private [_SampleAppConfigScope] [InheritedWidget].
/// Access the config via [SampleAppConfig.of] or the [SampleAppConfigExtension].
class SampleAppConfig extends StatefulWidget {
  /// Creates a sample app config provider.
  const SampleAppConfig({
    super.key,
    required this.preferences,
    this.initialConfig,
    required this.child,
  });

  /// The shared preferences instance used for persistence.
  final StreamingSharedPreferences preferences;

  /// The initial configuration. If null, defaults are loaded from [preferences].
  final SampleAppConfigData? initialConfig;

  /// The child widget.
  final Widget child;

  /// Returns the [SampleAppConfigData] from the nearest ancestor, or defaults.
  static SampleAppConfigData of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<_SampleAppConfigScope>();
    return scope?.config ?? SampleAppConfigData();
  }

  /// Updates the config in the nearest ancestor [SampleAppConfig].
  static void update(BuildContext context, SampleAppConfigData config) {
    context.findAncestorStateOfType<_SampleAppConfigState>()?.update(config);
  }

  @override
  State<SampleAppConfig> createState() => _SampleAppConfigState();
}

class _SampleAppConfigState extends State<SampleAppConfig> {
  late SampleAppConfigData _config;

  @override
  void initState() {
    super.initState();
    _config = widget.initialConfig ?? SampleAppConfigData.fromPreferences(widget.preferences);
  }

  void update(SampleAppConfigData config) {
    setState(() => _config = config);
    config.saveToPreferences(widget.preferences);
  }

  @override
  Widget build(BuildContext context) {
    return _SampleAppConfigScope(
      config: _config,
      child: widget.child,
    );
  }
}

class _SampleAppConfigScope extends InheritedWidget {
  const _SampleAppConfigScope({
    required this.config,
    required super.child,
  });

  final SampleAppConfigData config;

  @override
  bool updateShouldNotify(_SampleAppConfigScope oldWidget) {
    return config != oldWidget.config;
  }
}

// ---------------------------------------------------------------------------
// BuildContext extension
// ---------------------------------------------------------------------------

/// Convenient access to [SampleAppConfigData] from any [BuildContext].
extension SampleAppConfigExtension on BuildContext {
  /// Returns the [SampleAppConfigData] from the nearest [SampleAppConfig].
  SampleAppConfigData get sampleAppConfig => SampleAppConfig.of(this);
}
