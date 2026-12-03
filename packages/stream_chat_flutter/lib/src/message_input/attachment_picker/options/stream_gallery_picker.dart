import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:photo_manager/photo_manager.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';
import 'package:stream_core/stream_core.dart' show runSafely;
import 'package:stream_core_flutter/chat.dart';

import '../../../scroll_view/photo_gallery/stream_photo_gallery.dart';
import '../../../scroll_view/photo_gallery/stream_photo_gallery_controller.dart';
import '../../../utils/utils.dart';
import '../stream_attachment_picker.dart';
import '../stream_attachment_picker_option.dart';

/// Max image resolution which can be resized by the CDN.
/// Taken from https://getstream.io/chat/docs/flutter-dart/file_uploads/?language=dart#image-resizing
const maxCDNImageResolution = 16800000;

/// Widget used to pick media from the device gallery.
class StreamGalleryPicker extends StatefulWidget {
  /// Creates a [StreamGalleryPicker] widget.
  const StreamGalleryPicker({
    super.key,
    this.limit = 50,
    this.mediaType = RequestType.common,
    GalleryPickerConfig? config,
    required this.selectedMediaItems,
    required this.onMediaItemSelected,
  }) : config = config ?? const GalleryPickerConfig();

  /// The attachment picker types a device gallery can show.
  static const supportedTypes = [
    AttachmentPickerType.images,
    AttachmentPickerType.videos,
  ];

  /// Maximum number of media items that can be selected.
  final int limit;

  /// The type of media to show in the gallery.
  ///
  /// Defaults to [RequestType.common], which shows both images and videos.
  final RequestType mediaType;

  /// Configuration for the gallery picker.
  final GalleryPickerConfig config;

  /// List of selected media items.
  final Iterable<String> selectedMediaItems;

  /// Callback called when an media item is selected.
  final ValueSetter<AssetEntity> onMediaItemSelected;

  @override
  State<StreamGalleryPicker> createState() => _StreamGalleryPickerState();
}

class _StreamGalleryPickerState extends State<StreamGalleryPicker> {
  Future<PermissionState>? requestPermission;
  late var _controller = _createController();

  @override
  void initState() {
    super.initState();
    requestPermission = runInPermissionRequestLock(PhotoManager.requestPermissionExtend);
  }

  @override
  void didUpdateWidget(StreamGalleryPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.limit != oldWidget.limit || widget.mediaType != oldWidget.mediaType) {
      _controller.dispose();
      _controller = _createController();
    }
  }

  StreamPhotoGalleryController _createController() {
    return StreamPhotoGalleryController(
      limit: widget.limit,
      mediaType: widget.mediaType,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<PermissionState>(
      future: requestPermission,
      builder: (context, snapshot) {
        if (!snapshot.hasData) return const SizedBox.expand();

        final spacing = context.streamSpacing;
        final textTheme = context.streamTextTheme;
        final colorScheme = context.streamColorScheme;

        // Available on both Android and iOS.
        final isAuthorized = snapshot.data == PermissionState.authorized;
        // Only available on iOS.
        final isLimited = snapshot.data == PermissionState.limited;

        final isPermissionGranted = isAuthorized || isLimited;

        return OptionDrawer(
          margin: .zero,
          child: Builder(
            builder: (context) {
              if (!isPermissionGranted) {
                final child = Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        size: 32,
                        context.streamIcons.imageLarge,
                        color: colorScheme.textTertiary,
                      ),
                      SizedBox(height: spacing.xs),
                      Text(
                        context.translations.enablePhotoAndVideoAccessMessage,
                        style: textTheme.bodyDefault.copyWith(color: colorScheme.textSecondary),
                        textAlign: TextAlign.center,
                      ),
                      SizedBox(height: spacing.md),
                      StreamButton(
                        size: .medium,
                        type: .outline,
                        style: .secondary,
                        onPressed: PhotoManager.openSetting,
                        child: Text(context.translations.allowGalleryAccessMessage),
                      ),
                    ],
                  ),
                );

                return MergeSemantics(child: child);
              }

              return MediaQuery.removePadding(
                context: context,
                // Workaround for the bottom padding issue.
                // Link: https://github.com/flutter/flutter/issues/156149
                removeTop: true,
                removeBottom: true,
                child: StreamPhotoGallery(
                  controller: _controller,
                  onMediaTap: widget.onMediaItemSelected,
                  loadMoreTriggerIndex: 10,
                  thumbnailSize: widget.config.mediaThumbnailSize,
                  thumbnailFormat: widget.config.mediaThumbnailFormat,
                  thumbnailQuality: widget.config.mediaThumbnailQuality,
                  thumbnailScale: widget.config.mediaThumbnailScale,
                  addMoreBuilder: switch (isLimited) {
                    true => (context) => _AddMoreTile(
                      onTap: () => PhotoManager.presentLimited().then((_) => _controller.doInitialLoad()).ignore(),
                    ),
                    _ => null,
                  },
                  itemBuilder: (context, mediaItems, index, defaultWidget) {
                    final media = mediaItems[index];
                    return defaultWidget.copyWith(
                      selected: widget.selectedMediaItems.contains(media.id),
                    );
                  },
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _AddMoreTile extends StatelessWidget {
  const _AddMoreTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.streamColorScheme;
    final textTheme = context.streamTextTheme;
    final spacing = context.streamSpacing;

    final addMoreTile = Material(
      color: colorScheme.backgroundSurfaceCard,
      child: InkWell(
        onTap: onTap,
        overlayColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.pressed)) return colorScheme.backgroundPressed;
          if (states.contains(WidgetState.hovered)) return colorScheme.backgroundHover;
          return StreamColors.transparent;
        }),
        child: Padding(
          padding: .all(spacing.xs),
          child: Column(
            spacing: spacing.xs,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                size: 20,
                context.streamIcons.plus,
                color: colorScheme.textTertiary,
              ),
              Text(
                context.translations.addMoreFilesLabel,
                style: textTheme.captionEmphasis.copyWith(color: colorScheme.textTertiary),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );

    return Semantics(
      button: true,
      label: context.translations.addMoreFilesLabel,
      excludeSemantics: true,
      onTap: onTap,
      child: addMoreTile,
    );
  }
}

/// Configuration for the [StreamGalleryPicker].
class GalleryPickerConfig {
  /// Creates a [GalleryPickerConfig] instance.
  const GalleryPickerConfig({
    this.mediaThumbnailSize,
    this.mediaThumbnailFormat = ThumbnailFormat.jpeg,
    this.mediaThumbnailQuality = 100,
    this.mediaThumbnailScale = 1,
  });

  /// Size of the attachment thumbnails in pixels.
  ///
  /// When null (the default), each tile auto-calculates its size from its
  /// own layout constraints and the device pixel ratio.
  final ThumbnailSize? mediaThumbnailSize;

  /// Format of the attachment thumbnails.
  final ThumbnailFormat mediaThumbnailFormat;

  /// The quality value for the attachment thumbnails.
  final int mediaThumbnailQuality;

  /// The scale to apply on the [mediaThumbnailSize].
  final double mediaThumbnailScale;
}

/// Adds the media a [StreamGalleryPicker] picks to the composer.
extension StreamImagePickerX on StreamMessageComposerController {
  /// Adds [asset] to the message.
  ///
  /// An image over [maxCDNImageResolution] pixels is resized down to it first.
  ///
  /// Returns what was added, which is nothing for an asset with no file.
  /// Fails with the [StreamAttachmentValidationError] that refuses it, or the
  /// error reading the asset threw.
  Future<Result<AttachmentsResult>> addAssetAttachment(AssetEntity asset) {
    return runSafely(() async {
      final mediaFile = await asset.originFile;
      if (mediaFile == null) return const AttachmentsResult();

      final resized = await _resizedIfTooLarge(asset, mediaFile);
      final file =
          resized ??
          AttachmentFile(
            path: mediaFile.path,
            size: await mediaFile.length(),
          );

      final mimeType = file.mediaType?.mimeType;
      final isVideo = asset.type == AssetType.video;
      final attachment = Attachment(
        id: asset.id,
        file: file,
        type: asset.type.toAttachmentType(),
        extraData: {
          'mime_type': ?mimeType,
          'file_size': ?file.size,
          if (isVideo) 'duration': asset.videoDuration.inSeconds,
        },
      );

      final result = await addAttachment(attachment);
      if (result.rejected.firstOrNull case final rejected?) throw rejected.reason;
      return result;
    });
  }

  // An image larger than the CDN serves, resized down to it.
  Future<AttachmentFile?> _resizedIfTooLarge(
    AssetEntity asset,
    File mediaFile,
  ) async {
    if (asset.type != AssetType.image) return null;

    final imageResolution = asset.width * asset.height;
    if (imageResolution <= maxCDNImageResolution) return null;

    final aspect = imageResolution / maxCDNImageResolution;
    final updatedSize = asset.size / math.sqrt(aspect);
    final resized = await asset.thumbnailDataWithSize(
      ThumbnailSize(updatedSize.width.floor(), updatedSize.height.floor()),
      quality: 70,
    );
    if (resized == null) return null;

    return AttachmentFile(
      name: p.basename(mediaFile.path),
      size: resized.length,
      bytes: resized,
    );
  }

  /// Removes [asset] from the message, and the copy of its file.
  void removeAssetAttachment(AssetEntity asset) => removeAttachment(asset.id);
}

///
extension AssetTypeX on AssetType {
  ///
  String toAttachmentType() {
    switch (this) {
      case AssetType.image:
        return 'image';
      case AssetType.video:
        return 'video';
      case AssetType.audio:
        return 'audio';
      case AssetType.other:
        return 'file';
    }
  }
}
