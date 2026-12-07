import 'package:equatable/equatable.dart';

import '../../stream_chat_flutter.dart';

/// {@template streamVoiceTranscriptConfiguration}
/// Options for how the transcripts of voice recordings show in messages.
///
/// An instance is set on [StreamChatConfigurationData.voiceTranscript]:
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
///
/// See also:
///
///  * [StreamVoiceTranscript], which shows a transcript with these options.
///  * [StreamChatConfigurationData.voiceTranscript], which holds it.
class StreamVoiceTranscriptConfiguration extends Equatable {
  /// {@macro streamVoiceTranscriptConfiguration}
  const StreamVoiceTranscriptConfiguration({
    this.characterLimit = StreamVoiceTranscript.defaultCharacterLimit,
    this.showLanguages = false,
  }) : assert(characterLimit >= 0, 'characterLimit must not be negative');

  /// The number of characters of a transcript shown in a message.
  ///
  /// A longer transcript is cut, on a word boundary where it has one, with a
  /// link that opens the full transcript. Defaults to
  /// [StreamVoiceTranscript.defaultCharacterLimit].
  final int characterLimit;

  /// Whether a transcript lists the languages detected in it.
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

  @override
  List<Object?> get props => [characterLimit, showLanguages];
}
