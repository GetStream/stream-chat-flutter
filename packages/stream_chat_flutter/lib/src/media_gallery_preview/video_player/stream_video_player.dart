import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

import '../../../stream_chat_flutter.dart';
import '../../utils/playback_start_tracker.dart';

/// Plays a chat video attachment inside a [StreamMediaGalleryPreview].
///
/// Hosts a platform-appropriate playback backend behind a single widget;
/// the player pauses itself when its page is no longer the active one in
/// the enclosing preview, and resumes if the user had it playing before
/// (or on first activation when [autoplay] is true).
///
/// Must be hosted inside a [StreamMediaGalleryPreview] — playback relies
/// on the preview to know which page is currently visible.
///
/// {@tool snippet}
///
/// Wire from a custom preview item builder:
///
/// ```dart
/// StreamVideoPlayer(
///   attachment: attachment,
///   pageIndex: index,
///   autoplay: true,
/// )
/// ```
/// {@end-tool}
///
/// See also:
///
///  * [StreamVideoPlayerProps], which configures this widget.
///  * [DefaultStreamVideoPlayer], the default implementation.
///  * [StreamMediaGalleryPreview], the host viewer this widget plays into.
///  * [StreamMediaGalleryPreviewItem], which routes video attachments here.
class StreamVideoPlayer extends StatelessWidget {
  /// Creates a [StreamVideoPlayer].
  StreamVideoPlayer({
    super.key,
    required Attachment attachment,
    required int pageIndex,
    bool autoplay = false,
    OnPlaybackStarted? onPlaybackStarted,
  }) : props = StreamVideoPlayerProps(
         attachment: attachment,
         pageIndex: pageIndex,
         autoplay: autoplay,
         onPlaybackStarted: onPlaybackStarted,
       );

  /// The properties that configure this video player.
  final StreamVideoPlayerProps props;

  @override
  Widget build(BuildContext context) {
    final builder = context.chatComponentBuilder<StreamVideoPlayerProps>();
    if (builder != null) return builder(context, props);
    return DefaultStreamVideoPlayer(props: props);
  }
}

/// Properties for configuring a [StreamVideoPlayer].
///
/// This class holds all the configuration options for a video player,
/// allowing them to be passed through the [StreamComponentFactory].
///
/// See also:
///
///  * [StreamVideoPlayer], which uses these properties.
///  * [DefaultStreamVideoPlayer], the default implementation.
@immutable
class StreamVideoPlayerProps {
  /// Creates properties for a video player.
  const StreamVideoPlayerProps({
    required this.attachment,
    required this.pageIndex,
    this.autoplay = false,
    this.onPlaybackStarted,
  });

  /// The video attachment to play.
  final Attachment attachment;

  /// The 0-based index of this page in the enclosing
  /// [StreamMediaGalleryPreview].
  ///
  /// Forwarded to the backend so it can compare against the gallery's
  /// active index and pause when off-screen.
  final int pageIndex;

  /// Whether playback should auto-start the first time this page becomes
  /// active. Already-paused-by-user state is preserved on re-activation.
  final bool autoplay;

  /// Called each time playback starts.
  ///
  /// Covers playback started from the controls and from [autoplay]. A custom
  /// player built through [StreamComponentFactory] must call it, with
  /// [attachment] in the [PlaybackStartedDetails], to mark its videos played.
  final OnPlaybackStarted? onPlaybackStarted;
}

/// Video player used on Android, iOS, macOS, and web inside a
/// [StreamMediaGalleryPreview].
///
/// Pauses itself when the enclosing preview swipes away from this page
/// and resumes on return if the user had it playing before.
///
/// Routed to internally by [StreamVideoPlayer]; you generally don't need
/// to construct this directly.
class DefaultStreamVideoPlayer extends StatefulWidget {
  /// Creates a [DefaultStreamVideoPlayer].
  const DefaultStreamVideoPlayer({
    super.key,
    required this.props,
  });

  /// The properties that configure this video player.
  final StreamVideoPlayerProps props;

  /// The video attachment to play.
  Attachment get attachment => props.attachment;

  /// The 0-based index of this page in the enclosing
  /// [StreamMediaGalleryPreview].
  int get pageIndex => props.pageIndex;

  /// Whether playback should auto-start when this page first becomes
  /// active.
  bool get autoplay => props.autoplay;

  @override
  State<DefaultStreamVideoPlayer> createState() => _StreamVideoPlayerDefaultState();
}

class _StreamVideoPlayerDefaultState extends State<DefaultStreamVideoPlayer>
    with
        StreamVideoPlayerActivityMixin<DefaultStreamVideoPlayer>,
        AutomaticKeepAliveClientMixin<DefaultStreamVideoPlayer> {
  Object? _error;
  late final _player = _ChewieVideoPlayer(onChanged: _handlePlayerChanged);
  late final _playbackTracker = PlaybackStartTracker<Attachment>(onStarted: _handlePlaybackStarted);

  @override
  int get pageIndex => widget.pageIndex;

  @override
  bool get autoplay => widget.autoplay;

  @override
  bool get isPlayerReady => _player.isReady;

  @override
  bool get isPlaying => _player.isPlaying;

  @override
  void play() => _player.play();

  @override
  void pause() => _player.pause();

  // Keep the page mounted in the enclosing PageView once the controller is
  // ready, so swiping away and back doesn't re-initialise and replay the
  // loading spinner.
  @override
  bool get wantKeepAlive => _player.isReady;

  @override
  void initState() {
    super.initState();
    _initialize();
  }

  Future<void> _initialize() async {
    try {
      await _player.open(widget.attachment);
      if (!mounted) return;
      setState(() {});
      updateKeepAlive();
      syncPlayState();
    } catch (error) {
      if (!mounted) return;
      setState(() => _error = error);
    }
  }

  void _handlePlayerChanged() {
    final playing = _player.isPlaying ? widget.attachment : null;
    _playbackTracker.handleUpdate(
      playing: playing,
      position: _player.position,
    );
  }

  void _handlePlaybackStarted(Attachment attachment) {
    final onPlaybackStarted = widget.props.onPlaybackStarted;
    if (onPlaybackStarted == null) return;

    final details = PlaybackStartedDetails(attachment: attachment);
    onPlaybackStarted(details);
  }

  @override
  void dispose() {
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (_error != null) return const Center(child: StreamImageErrorPlaceholder());
    if (_player.controller case final controller?) {
      // chewie releases before 1.18.0 build their controls with Flutter's own
      // Material library, which reads its own Theme and MaterialLocalizations.
      // The bridge maps both from material_ui so those controls keep working.
      //
      // TODO(material-ui): drop once the minimum Flutter version allows
      // requiring chewie ^1.18.0, which is built on material_ui.
      // ignore: deprecated_member_use
      return MaterialUiCompatibilityBridge(child: Chewie(controller: controller));
    }
    return const Center(child: StreamScrollViewLoadingWidget());
  }
}

/// Holds the [VideoPlayerController] / [ChewieController] pair so the
/// state class doesn't have to coordinate them inline.
///
/// [controller] is the public ready signal — non-null once [open]
/// resolves successfully, null while loading or after [dispose].
class _ChewieVideoPlayer {
  _ChewieVideoPlayer({required this.onChanged});

  /// Called whenever the video's position or playing state changes.
  final VoidCallback onChanged;

  VideoPlayerController? _video;
  ChewieController? _chewie;
  bool _disposed = false;

  /// The chewie controller used for playback once initialisation has
  /// completed. `null` until [open] resolves.
  ChewieController? get controller => _chewie;

  /// Whether the underlying video player is ready for playback.
  bool get isReady => _chewie != null;

  /// Whether the underlying video player is currently playing.
  bool get isPlaying => _video?.value.isPlaying ?? false;

  /// The current playback position, or zero until [open] resolves.
  Duration get position => _video?.value.position ?? Duration.zero;

  /// Initialises the controller pair for [attachment]. Throws when there
  /// is no usable source URL.
  Future<void> open(Attachment attachment) async {
    final localUri = attachment.localUri;
    final assetUrl = attachment.assetUrl;
    if (localUri == null && assetUrl == null) {
      throw StateError('No video source on attachment ${attachment.id}');
    }

    // Local files take precedence over the network asset; on web the
    // local branch is unreachable since `localUri` is always null there.
    final video = localUri != null
        ? VideoPlayerController.file(File.fromUri(localUri))
        : VideoPlayerController.networkUrl(Uri.parse(assetUrl!));
    await video.initialize();

    // The state may have been disposed while awaiting initialization; avoid
    // wiring up a Chewie controller around an already torn-down controller.
    if (_disposed) {
      return video.dispose();
    }

    _video = video;
    _video?.addListener(onChanged);
    _chewie = ChewieController(
      videoPlayerController: video,
      autoInitialize: true,
      aspectRatio: video.value.aspectRatio,
      routePageBuilder: _buildFullScreenPage,
    );
  }

  // Chewie pushes its fullscreen page as a route of its own, outside the
  // compatibility bridge around the inline player, so the page needs a bridge
  // too. Otherwise the same as chewie's default fullscreen page.
  //
  // TODO(material-ui): drop together with the bridge around the inline player.
  static Widget _buildFullScreenPage(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    ChewieControllerProvider controllerProvider,
  ) {
    // ignore: deprecated_member_use
    return MaterialUiCompatibilityBridge(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: ColoredBox(
          color: const Color(0xFF000000),
          child: Center(child: controllerProvider),
        ),
      ),
    );
  }

  /// Starts playback. No-op if not yet ready.
  void play() => _chewie?.play();

  /// Pauses playback. No-op if not yet ready.
  void pause() => _chewie?.pause();

  /// Releases both controllers.
  void dispose() {
    _disposed = true;
    _video?.removeListener(onChanged);
    _chewie?.dispose();
    _video?.dispose();
  }
}
