/// What an AI assistant is doing while it answers in a channel.
///
/// Any state an assistant reports is kept as it is, including ones the SDK
/// has no constant for.
extension type const AITypingState(String _) implements String {
  /// An assistant that is idle.
  static const idle = AITypingState('AI_STATE_IDLE');

  /// An assistant that could not answer.
  static const error = AITypingState('AI_STATE_ERROR');

  /// An assistant checking sources.
  ///
  /// Assistants also report this as [checkingExternalSources]; consider
  /// [isCheckingSources] to match either.
  static const checkingSources = AITypingState('AI_STATE_CHECKING_SOURCES');

  /// An assistant checking external sources.
  ///
  /// Assistants also report this as [checkingSources]; consider
  /// [isCheckingSources] to match either.
  static const checkingExternalSources = AITypingState('AI_STATE_EXTERNAL_SOURCES');

  /// An assistant thinking.
  static const thinking = AITypingState('AI_STATE_THINKING');

  /// An assistant generating its answer.
  static const generating = AITypingState('AI_STATE_GENERATING');

  /// Whether the assistant is checking sources, in either of the two ways it
  /// can report it.
  bool get isCheckingSources => this == checkingSources || this == checkingExternalSources;
}
