import 'dart:async';

import 'package:collection/collection.dart';
import 'package:rxdart/rxdart.dart';

import '../../stream_chat.dart';

/// The retry queue associated to a channel.
class RetryQueue {
  /// Instantiate a new RetryQueue object.
  RetryQueue({
    required this.channel,
    String tag = 'SCh:RetryQueue',
  }) : client = channel.client,
       logger = StreamLogger(tag) {
    _retryPolicy = client.retryPolicy;
    _listenConnectionRecovered();
  }

  /// Writes this queue's records.
  final StreamLogger logger;

  /// The channel of this queue.
  final Channel channel;

  /// The client associated with this [channel].
  final StreamChatClient client;

  late final RetryPolicy _retryPolicy;

  final _compositeSubscription = CompositeSubscription();

  final _messageQueue = HeapPriorityQueue(_byDate);

  void _listenConnectionRecovered() {
    client
        .on(EventType.connectionRecovered)
        .distinct()
        .listen((event) {
          if (event.online == true) {
            logger.d(() => 'Connection recovered, retrying failed messages');
            channel.state?.retryFailedMessages();
          }
        })
        .addTo(_compositeSubscription);
  }

  /// Add a list of messages.
  void add(Iterable<Message> messages) {
    assert(
      messages.every((it) => it.state.isFailed),
      'Only failed messages can be added to the queue',
    );

    // Filter out messages that are already in the queue.
    final messagesToAdd = messages.whereNot(_messageQueue.containsMessage);

    // If there are no messages to add, return.
    if (messagesToAdd.isEmpty) return;

    logger.d(() => 'Adding ${messagesToAdd.length} messages to the queue');
    _messageQueue.addAll(messagesToAdd);

    _processQueue();
  }

  bool _isProcessing = false;

  Future<void> _processQueue() async {
    if (_isProcessing) return;
    _isProcessing = true;

    logger.d(() => 'Started retrying failed messages');
    while (_messageQueue.isNotEmpty) {
      logger.v(() => '${_messageQueue.length} messages remaining in the queue');

      final message = _messageQueue.first;
      final retryPolicy = _retryPolicy;
      try {
        await backOff(
          () async {
            // backOff retries a call that throws, so a failure is thrown here
            // and caught below; it never reaches a caller.
            final result = await channel.retryMessage(message);
            if (result case Failure(:final error, :final stackTrace)) {
              Error.throwWithStackTrace(error, stackTrace ?? StackTrace.current);
            }
          },
          delayFactor: retryPolicy.delayFactor,
          randomizationFactor: retryPolicy.randomizationFactor,
          maxDelay: retryPolicy.maxDelay,
          maxAttempts: retryPolicy.maxRetryAttempts,
          retryIf: (error, attempt) {
            if (error is! StreamChatException) return false;
            return retryPolicy.shouldRetry(client, attempt, error);
          },
        );
      } catch (error) {
        logger.e(() => 'Error while retrying message ${message.id}', error: error);
        // If we are unable to successfully retry the message, update the state
        // with the failed state.
        channel.state?.updateMessage(message);
      } finally {
        // remove the message from the queue after it's handled.
        _messageQueue.removeMessage(message);
      }
    }

    _isProcessing = false;
  }

  /// Whether our [_messageQueue] has messages or not.
  bool get hasMessages => _messageQueue.isNotEmpty;

  /// Returns true if the queue contains the given [message].
  bool contains(Message message) => _messageQueue.containsMessage(message);

  /// Call this method to dispose this object.
  void dispose() {
    _messageQueue.clear();
    _compositeSubscription.dispose();
  }

  static int _byDate(Message m1, Message m2) {
    final date1 = _getMessageDate(m1);
    final date2 = _getMessageDate(m2);

    if (date1 == null && date2 == null) return 0;
    if (date1 == null) return 1;
    if (date2 == null) return -1;
    return date1.compareTo(date2);
  }

  static DateTime? _getMessageDate(Message message) {
    return message.state.maybeMap(
      failed: (it) => it.state.map(
        sendingFailed: (_) => message.createdAt,
        updatingFailed: (_) => message.updatedAt,
        partialUpdatingFailed: (_) => message.updatedAt,
        deletingFailed: (_) => message.deletedAt,
      ),
      orElse: () => null,
    );
  }
}

extension on HeapPriorityQueue<Message> {
  bool removeMessage(Message message) {
    for (final element in unorderedElements) {
      if (element.id == message.id) {
        return remove(element);
      }
    }

    return false;
  }

  bool containsMessage(Message message) {
    for (final element in unorderedElements) {
      if (element.id == message.id) return true;
    }

    return false;
  }
}
