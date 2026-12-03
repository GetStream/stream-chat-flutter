import 'package:flutter/material.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

import 'custom_composer.dart';
import 'demo_support.dart';

/// A channel page with a message list and the custom composer.
///
/// The app bar has a quick reply, sent without the composer.
class ChannelPage extends StatefulWidget {
  /// Creates the page for [channel].
  const ChannelPage({super.key, required this.channel});

  /// The channel shown.
  final Channel channel;

  @override
  State<ChannelPage> createState() => _ChannelPageState();
}

class _ChannelPageState extends State<ChannelPage> {
  // At most three attachments here, to show a per-controller override of the
  // app's settings.
  late final _composer = StreamMessageComposerController(
    channel: widget.channel,
    config: demoComposerConfig.copyWith(
      attachmentValidator: StreamAttachmentValidator.fromAppSettings(
        widget.channel.client.appSettings,
        maxAttachmentCount: 3,
      ),
    ),
  );

  @override
  void dispose() {
    _composer.dispose();
    super.dispose();
  }

  void _snack(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  // A message the user did not type goes straight to the channel; the
  // composer is only for what is written in it.
  Future<void> _sendQuickReply() async {
    try {
      await widget.channel.sendMessage(Message(text: 'On my way'));
    } catch (error) {
      if (!mounted) return;
      _snack('Quick reply failed: $error');
    }
  }

  Future<void> _createPoll() async {
    final poll = Poll(
      name: 'Lunch?',
      options: const [
        PollOption(text: 'Pizza'),
        PollOption(text: 'Sushi'),
      ],
    );
    final result = await _composer.sendPoll(poll);
    if (!mounted) return;
    _snack('Poll: $result');
  }

  Future<void> _sendFromAppBar() async {
    final result = await _composer.sendMessage();
    if (!mounted) return;
    _snack('App bar send: $result');
  }

  void _openThread(Message parent) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => StreamChannel(
          channel: widget.channel,
          child: ThreadPage(channel: widget.channel, parent: parent),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _TypingTitle(channel: widget.channel, fallback: widget.channel.name ?? widget.channel.cid ?? ''),
        actions: [
          ListenableBuilder(
            listenable: _composer,
            builder: (context, _) => IconButton(
              key: const Key('appbar-send'),
              tooltip: 'Send from app bar',
              onPressed: _composer.canSend ? _sendFromAppBar : null,
              icon: const Icon(Icons.outbox),
            ),
          ),
          IconButton(
            key: const Key('quick-reply'),
            tooltip: 'Quick reply: On my way',
            onPressed: _sendQuickReply,
            icon: const Icon(Icons.directions_run),
          ),
          PopupMenuButton<String>(
            key: const Key('channel-menu'),
            onSelected: (choice) {
              if (choice == 'poll') _createPoll();
            },
            itemBuilder: (context) => const [PopupMenuItem(value: 'poll', child: Text('Create poll'))],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: _MessageList(
              messages: widget.channel.state!.messagesStream,
              initial: widget.channel.state!.messages,
              onReply: _composer.quote,
              onEdit: _composer.edit,
              onThread: _openThread,
            ),
          ),
          CustomComposer(controller: _composer),
        ],
      ),
    );
  }
}

/// A thread page with its own controller.
class ThreadPage extends StatefulWidget {
  /// Creates the page for the thread of [parent] in [channel].
  const ThreadPage({super.key, required this.channel, required this.parent});

  /// The channel of the thread.
  final Channel channel;

  /// The message the thread replies to.
  final Message parent;

  @override
  State<ThreadPage> createState() => _ThreadPageState();
}

class _ThreadPageState extends State<ThreadPage> {
  late final _composer = StreamMessageComposerController(
    channel: widget.channel,
    parentId: widget.parent.id,
    config: demoComposerConfig,
  );

  @override
  void initState() {
    super.initState();
    widget.channel.getReplies(widget.parent.id).ignore();
  }

  @override
  void dispose() {
    _composer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = widget.channel.state!;
    final parentId = widget.parent.id;
    return Scaffold(
      appBar: AppBar(title: Text('Thread: ${widget.parent.text ?? ''}')),
      body: Column(
        children: [
          Expanded(
            child: _MessageList(
              messages: state.threadsStream.map((threads) => threads[parentId] ?? const []),
              initial: state.threads[parentId] ?? const [],
              onReply: _composer.quote,
              onEdit: _composer.edit,
            ),
          ),
          CustomComposer(controller: _composer),
        ],
      ),
    );
  }
}

/// A screen that starts a new conversation before its channel exists.
class NewChatPage extends StatefulWidget {
  /// Creates the new chat screen.
  const NewChatPage({super.key});

  @override
  State<NewChatPage> createState() => _NewChatPageState();
}

class _NewChatPageState extends State<NewChatPage> {
  final _picked = <User>[];
  Future<List<User>>? _users;
  late Channel _channel;
  late StreamMessageComposerController _composer;

  StreamChatClient get _client => StreamChatCore.of(context).client;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_users != null) return;
    _users = _client.queryUsers(pagination: const PaginationParams(limit: 20)).then((it) => it.users);
    _channel = _buildChannel();
    _composer = StreamMessageComposerController(channel: _channel, config: demoComposerConfig);
  }

  Channel _buildChannel() {
    final me = _client.state.currentUser!.id;
    return _client.channel(
      'messaging',
      custom: {
        'members': [..._picked.map((user) => user.id), me],
      },
    );
  }

  // Changing the members means a different channel, so the composer is
  // swapped and what was typed is carried over.
  void _toggle(User user) {
    final old = _composer;
    setState(() {
      _picked.contains(user) ? _picked.remove(user) : _picked.add(user);
      _channel = _buildChannel();
      _composer = StreamMessageComposerController(
        channel: _channel,
        config: demoComposerConfig,
        value: old.value,
      );
    });
    old.dispose();
  }

  @override
  void dispose() {
    _composer.dispose();
    super.dispose();
  }

  void _openChannel(Message _) {
    final channel = _channel;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => StreamChannel(
          channel: channel,
          child: ChannelPage(channel: channel),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final me = _client.state.currentUser!.id;
    return Scaffold(
      appBar: AppBar(title: Text('New chat (${_picked.length} picked)')),
      body: Column(
        children: [
          Expanded(
            child: FutureBuilder(
              future: _users,
              builder: (context, snapshot) => ListView(
                children: [
                  for (final user in snapshot.data ?? const <User>[])
                    if (user.id != me)
                      CheckboxListTile(
                        key: Key('pick-${user.id}'),
                        title: Text(user.name),
                        subtitle: Text(user.id),
                        value: _picked.contains(user),
                        onChanged: (_) => _toggle(user),
                      ),
                ],
              ),
            ),
          ),
          CustomComposer(key: ObjectKey(_composer), controller: _composer, onSent: _openChannel),
        ],
      ),
    );
  }
}

class _TypingTitle extends StatelessWidget {
  const _TypingTitle({required this.channel, required this.fallback});

  final Channel channel;
  final String fallback;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Iterable<User>>(
      initialData: channel.state?.typingEvents.keys,
      stream: channel.state?.typingEventsStream.map((it) => it.keys),
      builder: (context, snapshot) {
        final typing = snapshot.data ?? const [];
        if (typing.isNotEmpty) return Text('${typing.first.name} is typing…');
        return Text(fallback);
      },
    );
  }
}

class _MessageList extends StatelessWidget {
  const _MessageList({
    required this.messages,
    required this.initial,
    required this.onReply,
    required this.onEdit,
    this.onThread,
  });

  final Stream<List<Message>> messages;
  final List<Message> initial;
  final ValueChanged<Message> onReply;
  final ValueChanged<Message> onEdit;
  final ValueChanged<Message>? onThread;

  Future<void> _showActions(BuildContext context, Message message) async {
    final isMine = message.user?.id == StreamChatCore.of(context).currentUser?.id;
    final choice = await showModalBottomSheet<String>(
      context: context,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              key: const Key('action-reply'),
              title: const Text('Reply'),
              onTap: () => Navigator.pop(context, 'reply'),
            ),
            if (isMine)
              ListTile(
                key: const Key('action-edit'),
                title: const Text('Edit'),
                onTap: () => Navigator.pop(context, 'edit'),
              ),
            if (onThread != null)
              ListTile(
                key: const Key('action-thread'),
                title: const Text('Thread'),
                onTap: () => Navigator.pop(context, 'thread'),
              ),
          ],
        ),
      ),
    );
    switch (choice) {
      case 'reply':
        onReply(message);
      case 'edit':
        onEdit(message);
      case 'thread':
        onThread?.call(message);
    }
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<Message>>(
      stream: messages,
      initialData: initial,
      builder: (context, snapshot) {
        final items = (snapshot.data ?? const []).reversed.toList();
        if (items.isEmpty) return const Center(child: Text('Nothing here yet'));
        return ListView.builder(
          reverse: true,
          itemCount: items.length,
          itemBuilder: (context, index) {
            final message = items[index];
            final details = [
              if (message.quotedMessage?.text case final quoted?) '↩ $quoted',
              if (message.attachments.isNotEmpty) '📎 ${message.attachments.map((it) => it.type).join(', ')}',
              if (message.poll case final poll?) '📊 ${poll.name}',
              if (message.replyCount case final count? when count > 0) '💬 $count',
              if (message.showInChannel ?? false) '(also in channel)',
              if (message.state.isFailed) '⚠ failed',
              if (message.messageTextUpdatedAt != null) '(edited)',
            ];
            return ListTile(
              dense: true,
              onLongPress: () => _showActions(context, message),
              title: Text('${message.user?.name ?? ''}: ${message.text ?? ''}'),
              subtitle: details.isEmpty ? null : Text(details.join('  ')),
            );
          },
        );
      },
    );
  }
}

/// A switch that turns the demo's send and draft hooks on and off.
class HooksSwitch extends StatelessWidget {
  /// Creates the switch.
  const HooksSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: hooksEnabled,
      builder: (context, enabled, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Hooks'),
          Switch(key: const Key('hooks-switch'), value: enabled, onChanged: (value) => hooksEnabled.value = value),
        ],
      ),
    );
  }
}
