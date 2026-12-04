import '../../stream_chat_flutter.dart';

/// {@template streamVoiceTranscriptConfiguration}
/// Configures how the transcripts of voice recordings show in messages.
///
/// Pass an instance to [StreamChatConfigurationData.voiceTranscript]:
///
/// ```dart
/// StreamChat(
///   client: client,
///   configData: StreamChatConfigurationData(
///     voiceTranscript: const StreamVoiceTranscriptConfiguration(
///       showLanguages: true,
///     ),
///   ),
///   child: ChannelListPage(),
/// )
/// ```
/// {@endtemplate}
class StreamVoiceTranscriptConfiguration {
  /// {@macro streamVoiceTranscriptConfiguration}
  const StreamVoiceTranscriptConfiguration({
    this.characterLimit = StreamVoiceTranscript.defaultCharacterLimit,
    this.showLanguages = false,
  }) : assert(characterLimit >= 0, 'characterLimit must not be negative');

  /// The number of characters of a transcript shown in a message.
  ///
  /// A longer transcript is cut at the last whole word within the limit, with
  /// a link that opens the full transcript. Defaults to
  /// [StreamVoiceTranscript.defaultCharacterLimit].
  final int characterLimit;

  /// Whether the languages detected in a transcript are listed under its
  /// text.
  ///
  /// Defaults to `false`.
  final bool showLanguages;

  /// Returns a copy of this configuration with the given fields replaced.
  StreamVoiceTranscriptConfiguration copyWith({
    int? characterLimit,
    bool? showLanguages,
  }) {
    return StreamVoiceTranscriptConfiguration(
      characterLimit: characterLimit ?? this.characterLimit,
      showLanguages: showLanguages ?? this.showLanguages,
    );
  }
}
