import 'package:flutter/widgets.dart';
import '../../stream_chat_flutter.dart';

/// Builds the list of component builders for the stream chat components.
Iterable<StreamComponentBuilderExtension<Object>> streamChatComponentBuilders({
  // ── Channel / thread / scheduled message list ────────────────────────────
  StreamComponentBuilder<StreamChannelListItemProps>? channelListItem,
  StreamComponentBuilder<StreamThreadListTileProps>? threadListItem,
  StreamComponentBuilder<StreamScheduledMessageListItemProps>? scheduledMessageListItem,

  // ── Unified search ───────────────────────────────────────────────────────
  StreamComponentBuilder<StreamUnifiedSearchUserItemProps>? unifiedSearchUserItem,
  StreamComponentBuilder<StreamUnifiedSearchChannelItemProps>? unifiedSearchChannelItem,
  StreamComponentBuilder<StreamUnifiedSearchMessageItemProps>? unifiedSearchMessageItem,

  // ── Message composer ─────────────────────────────────────────────────────
  StreamComponentBuilder<MessageComposerProps>? messageComposer,
  StreamComponentBuilder<MessageComposerLeadingProps>? messageComposerLeading,
  StreamComponentBuilder<MessageComposerTrailingProps>? messageComposerTrailing,
  StreamComponentBuilder<MessageComposerInputProps>? messageComposerInput,
  StreamComponentBuilder<MessageComposerInputCenterProps>? messageComposerInputCenter,
  StreamComponentBuilder<MessageComposerInputLeadingProps>? messageComposerInputLeading,
  StreamComponentBuilder<MessageComposerInputHeaderProps>? messageComposerInputHeader,
  StreamComponentBuilder<MessageComposerInputTrailingProps>? messageComposerInputTrailing,
  StreamComponentBuilder<StreamMessageItemProps>? messageItem,
  StreamComponentBuilder<StreamMessageLeadingProps>? messageLeading,
  StreamComponentBuilder<StreamMessageHeaderProps>? messageHeader,
  StreamComponentBuilder<StreamMessageFooterProps>? messageFooter,
  StreamComponentBuilder<StreamMessageComposerAttachmentListProps>? messageComposerAttachmentList,
  StreamComponentBuilder<StreamMessageComposerAttachmentProps>? messageComposerAttachment,
  StreamComponentBuilder<StreamMentionItemProps>? mentionItem,
  StreamComponentBuilder<StreamScheduledMessagesBannerProps>? scheduledMessagesBanner,

  // ── Attachments ──────────────────────────────────────────────────────────
  StreamComponentBuilder<StreamImageAttachmentProps>? imageAttachment,
  StreamComponentBuilder<StreamVideoAttachmentProps>? videoAttachment,
  StreamComponentBuilder<StreamGiphyAttachmentProps>? giphyAttachment,
  StreamComponentBuilder<StreamGalleryAttachmentProps>? galleryAttachment,
  StreamComponentBuilder<StreamFileAttachmentProps>? fileAttachment,
  StreamComponentBuilder<StreamLinkPreviewAttachmentProps>? linkPreviewAttachment,
  StreamComponentBuilder<StreamVoiceRecordingAttachmentProps>? voiceRecordingAttachment,
  StreamComponentBuilder<StreamPollAttachmentProps>? pollAttachment,
  StreamComponentBuilder<StreamQuotedMessageProps>? quotedMessage,
  StreamComponentBuilder<StreamUnsupportedAttachmentProps>? unsupportedAttachment,
  StreamComponentBuilder<StreamMediaGalleryProps>? mediaGallery,
  StreamComponentBuilder<StreamMediaGalleryPreviewProps>? mediaGalleryPreview,
  StreamComponentBuilder<StreamVideoPlayerProps>? videoPlayer,
}) {
  final builders = [
    if (channelListItem != null) StreamComponentBuilderExtension(builder: channelListItem),
    if (threadListItem != null) StreamComponentBuilderExtension(builder: threadListItem),
    if (scheduledMessageListItem != null) StreamComponentBuilderExtension(builder: scheduledMessageListItem),
    if (unifiedSearchUserItem != null) StreamComponentBuilderExtension(builder: unifiedSearchUserItem),
    if (unifiedSearchChannelItem != null) StreamComponentBuilderExtension(builder: unifiedSearchChannelItem),
    if (unifiedSearchMessageItem != null) StreamComponentBuilderExtension(builder: unifiedSearchMessageItem),
    if (messageComposer != null) StreamComponentBuilderExtension(builder: messageComposer),
    if (messageComposerLeading != null) StreamComponentBuilderExtension(builder: messageComposerLeading),
    if (messageComposerTrailing != null) StreamComponentBuilderExtension(builder: messageComposerTrailing),
    if (messageComposerInput != null) StreamComponentBuilderExtension(builder: messageComposerInput),
    if (messageComposerInputCenter != null) StreamComponentBuilderExtension(builder: messageComposerInputCenter),
    if (messageComposerInputLeading != null) StreamComponentBuilderExtension(builder: messageComposerInputLeading),
    if (messageComposerInputHeader != null) StreamComponentBuilderExtension(builder: messageComposerInputHeader),
    if (messageComposerInputTrailing != null) StreamComponentBuilderExtension(builder: messageComposerInputTrailing),
    if (messageItem != null) StreamComponentBuilderExtension(builder: messageItem),
    if (messageLeading != null) StreamComponentBuilderExtension(builder: messageLeading),
    if (messageHeader != null) StreamComponentBuilderExtension(builder: messageHeader),
    if (messageFooter != null) StreamComponentBuilderExtension(builder: messageFooter),
    if (messageComposerAttachmentList != null) StreamComponentBuilderExtension(builder: messageComposerAttachmentList),
    if (messageComposerAttachment != null) StreamComponentBuilderExtension(builder: messageComposerAttachment),
    if (mentionItem != null) StreamComponentBuilderExtension(builder: mentionItem),
    if (scheduledMessagesBanner != null) StreamComponentBuilderExtension(builder: scheduledMessagesBanner),
    if (imageAttachment != null) StreamComponentBuilderExtension(builder: imageAttachment),
    if (videoAttachment != null) StreamComponentBuilderExtension(builder: videoAttachment),
    if (giphyAttachment != null) StreamComponentBuilderExtension(builder: giphyAttachment),
    if (galleryAttachment != null) StreamComponentBuilderExtension(builder: galleryAttachment),
    if (fileAttachment != null) StreamComponentBuilderExtension(builder: fileAttachment),
    if (linkPreviewAttachment != null) StreamComponentBuilderExtension(builder: linkPreviewAttachment),
    if (voiceRecordingAttachment != null) StreamComponentBuilderExtension(builder: voiceRecordingAttachment),
    if (pollAttachment != null) StreamComponentBuilderExtension(builder: pollAttachment),
    if (quotedMessage != null) StreamComponentBuilderExtension(builder: quotedMessage),
    if (unsupportedAttachment != null) StreamComponentBuilderExtension(builder: unsupportedAttachment),
    if (mediaGallery != null) StreamComponentBuilderExtension(builder: mediaGallery),
    if (mediaGalleryPreview != null) StreamComponentBuilderExtension(builder: mediaGalleryPreview),
    if (videoPlayer != null) StreamComponentBuilderExtension(builder: videoPlayer),
  ];

  return builders;
}

/// Helper extensions for the factory builders.
extension StreamChatComponentBuildersExtension on BuildContext {
  /// The builder for the given component type.
  StreamComponentBuilder<T>? chatComponentBuilder<T>() => StreamComponentFactory.of(this).extension<T>();
}
