import 'package:collection/collection.dart';
import 'package:flutter/material.dart';

import '../../stream_chat_flutter.dart';
import '../audio/audio_playlist_controller.dart';
import '../audio/audio_playlist_state.dart';
import '../utils/playback_start_tracker.dart';

/// Signature for decorating each voice recording item in a playlist.
///
/// The [child] is the default [StreamVoiceRecordingAttachment] widget built
/// by the playlist. Return a widget that wraps [child] with the desired
/// container.
///
/// See also:
///
///  * [StreamVoiceRecordingAttachmentPlaylist.itemDecorator], which uses this
///    typedef.
typedef StreamVoiceRecordingItemDecorator = Widget Function(BuildContext context, int index, Widget child);

/// A playlist container for multiple voice recording attachments.
///
/// [StreamVoiceRecordingAttachmentPlaylist] manages audio playback across
/// multiple voice recordings using a shared controller, ensuring only one
/// recording plays at a time.
///
/// {@tool snippet}
///
/// Basic usage:
///
/// ```dart
/// StreamVoiceRecordingAttachmentPlaylist(
///   message: message,
///   voiceRecordings: voiceRecordingAttachments,
/// )
/// ```
/// {@end-tool}
///
/// {@tool snippet}
///
/// With a decorator to wrap each item in a message attachment container:
///
/// ```dart
/// StreamVoiceRecordingAttachmentPlaylist(
///   message: message,
///   voiceRecordings: voiceRecordingAttachments,
///   itemDecorator: (context, index, child) {
///     return StreamMessageAttachment(style: style, child: child);
///   },
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [StreamVoiceRecordingAttachment], the individual voice recording widget
///    used for each item in the playlist.
class StreamVoiceRecordingAttachmentPlaylist extends StatefulWidget {
  /// Creates a [StreamVoiceRecordingAttachmentPlaylist].
  const StreamVoiceRecordingAttachmentPlaylist({
    super.key,
    required this.message,
    required this.voiceRecordings,
    this.padding,
    this.itemBuilder,
    this.itemDecorator,
    this.separatorBuilder = _defaultVoiceRecordingPlaylistSeparatorBuilder,
    this.constraints,
    this.voiceRecordingTitle,
    this.onPlaybackStarted,
  });

  /// The [Message] that the voice recordings are attached to.
  final Message message;

  /// The list of [Attachment] objects containing the voice recording
  /// information.
  final List<Attachment> voiceRecordings;

  /// The constraints to use when displaying each voice recording.
  final BoxConstraints? constraints;

  /// The amount of space by which to inset the children.
  final EdgeInsetsGeometry? padding;

  /// The builder to use for each voice recording.
  ///
  /// If not provided, a default implementation using
  /// [StreamVoiceRecordingAttachment] will be used.
  ///
  /// When provided, [itemDecorator] is ignored since the builder has full
  /// control over the item widget. Playing a recording through a custom item
  /// does not call [onPlaybackStarted].
  final IndexedWidgetBuilder? itemBuilder;

  /// Optional decorator that wraps each default voice recording item.
  ///
  /// Use this to provide context-specific containers around each
  /// [StreamVoiceRecordingAttachment] without replacing the default
  /// item building logic.
  ///
  /// Ignored when [itemBuilder] is provided.
  final StreamVoiceRecordingItemDecorator? itemDecorator;

  /// The separator to use between the voice recordings.
  final IndexedWidgetBuilder separatorBuilder;

  /// The title to use for each voice recording.
  final String? voiceRecordingTitle;

  /// Called each time playback of one of the [voiceRecordings] starts.
  final OnAttachmentPlaybackStarted? onPlaybackStarted;

  // Default separator builder for the voice recording playlist.
  static Widget _defaultVoiceRecordingPlaylistSeparatorBuilder(
    BuildContext context,
    int index,
  ) {
    final spacing = context.streamSpacing;
    return SizedBox(height: spacing.xxs);
  }

  @override
  State<StreamVoiceRecordingAttachmentPlaylist> createState() => _StreamVoiceRecordingAttachmentPlaylistState();
}

class _StreamVoiceRecordingAttachmentPlaylistState extends State<StreamVoiceRecordingAttachmentPlaylist>
    with WidgetsBindingObserver {
  // Tracks the playing index, which stays put when its attachment updates.
  late final _playbackTracker = PlaybackStartTracker<int>(
    onStarted: _handlePlaybackStarted,
  );

  late final _controller = StreamAudioPlaylistController(
    widget.voiceRecordings.toPlaylist(),
  );

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _controller
      ..addListener(_handlePlaylistChanged)
      ..initialize();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Pause playback when the app goes to background or is detached.
    final isBackground = ![AppLifecycleState.resumed, AppLifecycleState.inactive].contains(state);
    if (isBackground) _controller.pause();
  }

  @override
  void didUpdateWidget(
    covariant StreamVoiceRecordingAttachmentPlaylist oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);
    final newPlaylist = widget.voiceRecordings.toPlaylist();
    final oldPlaylist = oldWidget.voiceRecordings.toPlaylist();
    if (!const ListEquality().equals(newPlaylist, oldPlaylist)) {
      // If the playlist have changed, update the playlist.
      _controller.updatePlaylist(newPlaylist);
    }
  }

  void _handlePlaylistChanged() {
    if (!mounted) return;

    final tracks = _controller.value.tracks;
    final index = tracks.indexWhere((it) => it.state.isPlaying);
    _playbackTracker.handleUpdate(
      playing: index == -1 ? null : index,
      position: index == -1 ? Duration.zero : tracks[index].position,
    );
  }

  void _handlePlaybackStarted(int index) {
    final onPlaybackStarted = widget.onPlaybackStarted;
    if (onPlaybackStarted == null) return;

    final attachment = _attachmentOf(_controller.value.tracks[index]);
    if (attachment == null) return;

    final details = AttachmentPlaybackStartedDetails(
      message: widget.message,
      attachment: attachment,
    );
    onPlaybackStarted(details);
  }

  // Each track is keyed by the attachment it plays.
  Attachment? _attachmentOf(PlaylistTrack track) {
    final key = track.key;
    return key is Attachment ? key : null;
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: _controller,
      builder: (context, state, _) {
        return MediaQuery.removePadding(
          context: context,
          // Workaround for the bottom padding issue.
          // Link: https://github.com/flutter/flutter/issues/156149
          removeTop: true,
          removeBottom: true,
          child: ListView.separated(
            shrinkWrap: true,
            padding: widget.padding,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.tracks.length,
            separatorBuilder: widget.separatorBuilder,
            itemBuilder: (context, index) {
              if (widget.itemBuilder case final builder?) {
                return builder(context, index);
              }

              final track = state.tracks[index];

              final attachment = _attachmentOf(track);
              final child = StreamVoiceRecordingAttachment(
                track: track,
                transcript: attachment?.voiceTranscript,
                onTranscribe: attachment != null ? _transcribeCallback(attachment) : null,
                speed: state.speed,
                showTitle: false,
                title: widget.voiceRecordingTitle,
                constraints: widget.constraints ?? const BoxConstraints(),
                onTrackPause: _controller.pause,
                onChangeSpeed: _controller.setSpeed,
                onTrackPlay: () async {
                  // Play the track directly if it is already loaded.
                  if (state.currentIndex == index) return _controller.play();
                  // Otherwise, load the track first and then play it.
                  return _controller.skipToItem(index);
                },
                // Only allow seeking if the current track is the one being
                // interacted with.
                onTrackSeekStart: (_) async {
                  if (state.currentIndex != index) return;
                  return _controller.pause();
                },
                onTrackSeekChanged: (progress) async {
                  if (state.currentIndex != index) return;

                  final duration = track.duration.inMicroseconds;
                  final seekPosition = (duration * progress).toInt();
                  final seekDuration = Duration(microseconds: seekPosition);

                  await _controller.seek(seekDuration);
                },
              );

              if (widget.itemDecorator case final decorator?) {
                return decorator(context, index, child);
              }

              return child;
            },
          ),
        );
      },
    );
  }

  // Asking for a transcript is offered only for a sent recording without one,
  // in a channel that doesn't transcribe on its own, to a user who may ask.
  VoidCallback? _transcribeCallback(Attachment recording) {
    if (recording.voiceTranscript != null) return null;

    final channel = StreamChannel.maybeOf(context)?.channel;
    if (channel == null || channel.state == null) return null;
    if (channel.config?.voiceTranscription ?? false) return null;
    if (!channel.canTranscribeVoiceMessage) return null;

    final message = widget.message;
    if (!message.state.isCompleted) return null;
    if (!<MessageType>[.regular, .reply].contains(message.type)) return null;
    if (!recording.uploadState.isSuccess) return null;

    return () => _transcribe(channel, message);
  }

  Future<void> _transcribe(Channel channel, Message message) async {
    try {
      await channel.transcribeMessage(message);
    } catch (_) {
      if (!mounted) return;
      final messenger = StreamSnackbarMessenger.maybeOf(context);
      final error = context.translations.transcribeVoiceMessageError;
      messenger?.show(StreamSnackbar(message: Text(error), variant: .error));
    }
  }
}
