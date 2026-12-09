import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:uuid/uuid.dart';

import 'attachment.dart';
import 'message.dart';
import 'poll.dart';
import 'user.dart';

part 'draft_message.freezed.dart';

/// The class that contains the information about a draft message.
@Freezed(copyWith: false, equal: false)
class DraftMessage with _$DraftMessage {
  /// Creates a new draft message.
  DraftMessage({
    String? id,
    this.text,
    String type = MessageType.regular,
    this.attachments = const [],
    this.parentId,
    this.showInChannel,
    this.mentionedUsers = const [],
    this.quotedMessage,
    this._quotedMessageId,
    this.silent = false,
    this.command,
    this.poll,
    this._pollId,
    this.custom = const {},
  }) : id = id ?? const Uuid().v4(),
       type = MessageType(type);

  /// The message ID. This is either created by Stream or set client side when
  /// the message is added.
  @override
  final String id;

  /// The text of this message.
  @override
  final String? text;

  /// The message type.
  @override
  final MessageType type;

  /// The list of attachments, either provided by the user or generated from a
  /// command or as a result of URL scraping.
  @override
  final List<Attachment> attachments;

  /// The ID of the parent message, if the message is a thread reply.
  @override
  final String? parentId;

  /// Check if this message needs to show in the channel.
  @override
  final bool? showInChannel;

  /// The list of user mentioned in the message.
  @override
  final List<User> mentionedUsers;

  /// A quoted reply message.
  @override
  final Message? quotedMessage;

  /// The ID of the quoted message, if the message is a quoted reply.
  String? get quotedMessageId => _quotedMessageId ?? quotedMessage?.id;
  @override
  final String? _quotedMessageId;

  /// If true the message is silent.
  @override
  final bool silent;

  /// Optional command associated with the message.
  @override
  final String? command;

  /// The poll associated with the message.
  @override
  final Poll? poll;

  /// The ID of the poll, if a poll is associated with the message.
  String? get pollId => _pollId ?? poll?.id;
  @override
  final String? _pollId;

  /// This draft message's custom data.
  @override
  final Map<String, Object?> custom;

  /// Create a copy of this message with the provided values.
  DraftMessage copyWith({
    String? id,
    String? text,
    MessageType? type,
    List<Attachment>? attachments,
    String? parentId,
    bool? showInChannel,
    List<User>? mentionedUsers,
    Message? quotedMessage,
    String? quotedMessageId,
    bool? silent,
    String? command,
    Poll? poll,
    String? pollId,
    Map<String, Object?>? custom,
  }) {
    return DraftMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      type: type ?? this.type,
      attachments: attachments ?? this.attachments,
      parentId: parentId ?? this.parentId,
      showInChannel: showInChannel ?? this.showInChannel,
      mentionedUsers: mentionedUsers ?? this.mentionedUsers,
      quotedMessage: quotedMessage ?? this.quotedMessage,
      quotedMessageId: quotedMessageId ?? this.quotedMessageId,
      silent: silent ?? this.silent,
      command: command ?? this.command,
      poll: poll ?? this.poll,
      pollId: pollId ?? this.pollId,
      custom: custom ?? this.custom,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DraftMessage && other.runtimeType == runtimeType && _equality.equals(_props, other._props);

  @override
  int get hashCode => _equality.hash(_props);

  // The values two DraftMessages are compared by.
  List<Object?> get _props => [
    id,
    text,
    type,
    attachments,
    parentId,
    showInChannel,
    mentionedUsers,
    quotedMessageId,
    silent,
    command,
    pollId,
    custom,
  ];
}

/// Extension on [Message] to convert it to a [DraftMessage].
extension MessageToDraftMessage on Message {
  /// Converts this [Message] to a [DraftMessage].
  DraftMessage toDraftMessage() {
    // Only include attachments that have been successfully uploaded.
    final uploadedAttachments = attachments.where((it) {
      return it.uploadState.isSuccess;
    }).toList();

    return DraftMessage(
      id: id,
      text: text,
      type: type,
      attachments: uploadedAttachments,
      parentId: parentId,
      showInChannel: showInChannel,
      mentionedUsers: mentionedUsers,
      quotedMessage: quotedMessage,
      quotedMessageId: quotedMessageId,
      silent: silent,
      command: command,
      poll: poll,
      pollId: pollId,
      custom: custom,
    );
  }
}

/// Extension on [DraftMessage] to convert it to a [Message].
extension DraftMessageToMessage on DraftMessage {
  /// Converts this [DraftMessage] to a [Message].
  ///
  /// This is useful when displaying a draft message in the UI as if it were a
  /// regular message.
  ///
  /// Returns a [Message] object with all relevant properties copied from
  /// this draft message.
  Message toMessage() {
    return Message(
      id: id,
      text: text,
      type: type,
      attachments: attachments,
      parentId: parentId,
      showInChannel: showInChannel,
      mentionedUsers: mentionedUsers,
      quotedMessage: quotedMessage,
      quotedMessageId: quotedMessageId,
      silent: silent,
      command: command,
      poll: poll,
      pollId: pollId,
      custom: custom,
    );
  }
}

const _equality = DeepCollectionEquality();
