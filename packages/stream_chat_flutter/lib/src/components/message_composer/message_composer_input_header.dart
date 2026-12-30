import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_core_flutter/chat.dart' as core;

import '../../../stream_chat_flutter.dart';

/// A widget that shows the input header of the message composer.
/// Uses the factory to show custom components or used the default implementation.
class StreamMessageComposerInputHeader extends StatelessWidget {
  /// Creates a new instance of [StreamMessageComposerInputHeader].
  /// [props] contains the properties for the message composer component.
  const StreamMessageComposerInputHeader({super.key, required this.props});

  /// The properties for the message composer component.
  final MessageComposerComponentProps props;

  @override
  Widget build(BuildContext context) {
    final headerProps = MessageComposerInputHeaderProps.from(props);

    return context.chatComponentBuilder<MessageComposerInputHeaderProps>()?.call(context, headerProps) ??
        _DefaultStreamMessageComposerInputHeader(props: headerProps);
  }
}

class _DefaultStreamMessageComposerInputHeader extends StatelessWidget {
  const _DefaultStreamMessageComposerInputHeader({required this.props});

  final MessageComposerComponentProps props;
  StreamMessageComposerController get controller => props.controller;

  @override
  Widget build(BuildContext context) {
    // The header doesn't show the text, so typing doesn't rebuild it.
    return ValueListenableBuilder(
      valueListenable: controller.content,
      builder: (context, _, _) => _buildContent(context, controller.value),
    );
  }

  Widget _buildContent(BuildContext context, MessageComposerValue value) {
    final editingMessage = value.messageBeingEdited;
    final isEditing = editingMessage != null;
    final quotedMessage = value.quotedMessage;
    final ogAttachment = value.linkPreview;
    final nonOGAttachments = value.attachments
        .where((it) => it.type != AttachmentType.voiceRecording)
        .toList(growable: false);
    final voiceRecordings = value.attachments
        .where((it) {
          return it.type == AttachmentType.voiceRecording;
        })
        .toList(growable: false);

    final hasAttachments = nonOGAttachments.isNotEmpty;
    final location = isEditing ? null : value.sharedLocation;
    final hasContent =
        isEditing ||
        quotedMessage != null ||
        hasAttachments ||
        ogAttachment != null ||
        voiceRecordings.isNotEmpty ||
        location != null;

    final spacing = context.streamSpacing;
    final contentPadding = EdgeInsets.only(
      left: spacing.xs,
      right: spacing.xs,
    );

    return AnimatedSize(
      duration: const Duration(milliseconds: 200),
      alignment: Alignment.topCenter,
      child: Padding(
        padding: EdgeInsets.only(
          top: hasContent ? spacing.xs : 0,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (editingMessage != null)
              Padding(
                padding: contentPadding,
                child: _EditMessageInHeader(
                  message: editingMessage,
                  onRemovePressed: controller.cancelEdit,
                ),
              )
            else if (quotedMessage != null)
              Padding(
                padding: contentPadding,
                child: _QuotedMessageInHeader(
                  quotedMessage: quotedMessage,
                  onRemovePressed: controller.clearQuote,
                  currentUserId: controller.channel.client.state.currentUser?.id,
                ),
              ),
            if (voiceRecordings.isNotEmpty)
              Padding(
                padding: contentPadding,
                child: StreamVoiceRecordingAttachmentPlaylist(
                  voiceRecordings: voiceRecordings,
                  voiceRecordingTitle: context.translations.voiceRecordingText,
                  message: value.toMessage(),
                  itemDecorator: (context, index, child) {
                    final attachment = voiceRecordings.elementAtOrNull(index);
                    if (attachment == null) return child;

                    final durationSecs = attachment.custom['duration'] as num?;
                    final duration = durationSecs != null ? Duration(seconds: durationSecs.round()) : null;

                    final a11y = context.translations.accessibility;
                    return core.StreamMessageComposerAttachment(
                      onRemovePressed: () => _onAttachmentRemovePressed(attachment),
                      semanticLabel: a11y.voiceRecordingAttachmentLabel(duration: duration),
                      child: ExcludeSemantics(child: child),
                    );
                  },
                ),
              ),
            if (hasAttachments)
              StreamMessageComposerAttachmentList(
                attachments: nonOGAttachments,
                onRemovePressed: _onAttachmentRemovePressed,
              ),
            if (ogAttachment != null)
              Padding(
                padding: contentPadding,
                child: core.StreamMessageComposerLinkPreviewAttachment(
                  title: ogAttachment.title != null ? Text(ogAttachment.title!) : null,
                  subtitle: ogAttachment.text != null ? Text(ogAttachment.text!) : null,
                  caption: switch (ogAttachment.titleLink ?? ogAttachment.ogScrapeUrl) {
                    final link? => Text(link),
                    null => null,
                  },
                  thumbnail: switch (ogAttachment.imageUrl) {
                    final imageUrl? when imageUrl.isNotEmpty => core.StreamNetworkImage(imageUrl, fit: .cover),
                    _ => null,
                  },
                  onRemovePressed: controller.dismissLinkPreview,
                ),
              ),
            if (location != null)
              Padding(
                padding: contentPadding,
                child: core.StreamMessageComposerLinkPreviewAttachment(
                  title: Text(context.translations.locationLabel(isLive: location.endAt != null)),
                  thumbnail: Icon(context.streamIcons.location),
                  onRemovePressed: controller.removeSharedLocation,
                ),
              ),
          ],
        ),
      ),
    );
  }

  // Default callback for removing an attachment.
  void _onAttachmentRemovePressed(Attachment attachment) {
    controller.removeAttachment(attachment.id);
  }
}

class _EditMessageInHeader extends StatelessWidget {
  const _EditMessageInHeader({
    required this.message,
    required this.onRemovePressed,
  });

  final Message message;
  final VoidCallback onRemovePressed;

  @override
  Widget build(BuildContext context) {
    return core.StreamMessageComposerEditMessageAttachment(
      title: Text(context.translations.editMessageLabel),
      subtitle: _HeaderMessagePreviewText(message: message),
      onRemovePressed: onRemovePressed,
    );
  }
}

class _QuotedMessageInHeader extends StatelessWidget {
  const _QuotedMessageInHeader({
    required this.quotedMessage,
    required this.onRemovePressed,
    required this.currentUserId,
  });

  final Message quotedMessage;
  final VoidCallback onRemovePressed;
  final String? currentUserId;

  Widget? _buildThumbnail(BuildContext context, Message message) {
    final attachments = message.attachments;
    if (attachments.isEmpty || attachments.length > 1) return null;

    final attachment = attachments.first;
    final type = attachment.type;

    if (type == .image || type == .video || type == .giphy) {
      return StreamMediaAttachmentThumbnail(media: attachment, fit: .cover);
    }

    if (type == .file) {
      // Only show a single file-type icon when every file shares a mime type.
      final mimeType = attachment.mimeType;
      if (mimeType == null) return null;
      if (attachments.any((it) => it.mimeType != mimeType)) return null;
      return StreamFileTypeIcon.fromMimeType(mimeType: mimeType, size: .lg);
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final isIncoming = currentUserId != quotedMessage.user?.id;

    final translations = context.translations;
    final title = switch (isIncoming) {
      true => translations.replyToUserLabel(quotedMessage.user?.nameOrId ?? ''),
      false => translations.youText,
    };

    return core.StreamMessageComposerReplyAttachment(
      title: Text(title),
      subtitle: _HeaderMessagePreviewText(message: quotedMessage),
      onRemovePressed: onRemovePressed,
      thumbnail: _buildThumbnail(context, quotedMessage),
      direction: isIncoming ? .incoming : .outgoing,
    );
  }
}

// The preview of the message being replied to or edited, with the smaller
// icons the composer header uses.
class _HeaderMessagePreviewText extends StatelessWidget {
  const _HeaderMessagePreviewText({required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    const previewTextTheme = StreamMessagePreviewTextThemeData(iconSize: 12);
    final effectiveMessagePreviewTextTheme = previewTextTheme.merge(StreamMessagePreviewTextTheme.of(context));

    return StreamMessagePreviewTextTheme(
      data: effectiveMessagePreviewTextTheme,
      child: StreamMessagePreviewText(message: message),
    );
  }
}
