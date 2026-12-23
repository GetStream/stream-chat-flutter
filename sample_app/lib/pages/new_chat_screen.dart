// ignore_for_file: deprecated_member_use

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:stream_chat_flutter/stream_chat_flutter.dart';

import '../routes/routes.dart';
import '../widgets/chips_input_text_field.dart';

class NewChatScreen extends StatefulWidget {
  const NewChatScreen({super.key});

  @override
  State<NewChatScreen> createState() => _NewChatScreenState();
}

class _NewChatScreenState extends State<NewChatScreen> {
  final _chipInputTextFieldStateKey = GlobalKey<ChipInputTextFieldState<User>>();

  late TextEditingController _controller;

  late final userListController = StreamUserListController(
    client: StreamChat.of(context).client,
    limit: 25,
    filter: _filter(),
    sort: [
      UserSort.asc(UserSortField.name),
    ],
  );

  UserFilter? _filter({String query = ''}) {
    if (query.isEmpty) return null;
    return UserFilter.or([
      UserFilter.autoComplete(UserFilterField.name, query),
      UserFilter.autoComplete(UserFilterField.id, query),
    ]);
  }

  ChipInputTextFieldState? get _chipInputTextFieldState => _chipInputTextFieldStateKey.currentState;

  String _userNameQuery = '';

  final _selectedUsers = <User>{};

  final _searchFocusNode = FocusNode();
  final _messageInputFocusNode = FocusNode();

  bool _isSearchActive = false;

  Channel? channel;

  bool _showUserList = true;

  void _userNameListener() {
    final query = _controller.text;
    if (query == _userNameQuery) return;

    setState(() {
      _userNameQuery = query;
      _isSearchActive = query.isNotEmpty;
    });

    userListController.searchWithFilter(_filter(query: query));
  }

  @override
  void initState() {
    super.initState();
    channel = StreamChat.of(context).client.channel('messaging');
    _controller = TextEditingController()..addListener(_userNameListener);

    _searchFocusNode.addListener(() async {
      if (_searchFocusNode.hasFocus && !_showUserList) {
        setState(() {
          _showUserList = true;
        });
      }
    });

    _messageInputFocusNode.addListener(() async {
      if (_messageInputFocusNode.hasFocus && _selectedUsers.isNotEmpty) {
        final chatState = StreamChat.of(context);

        final result = await chatState.client.queryChannelsOnline(
          state: false,
          watch: false,
          filter: ChannelFilter.raw(
            {
              'members': [
                ..._selectedUsers.map((e) => e.id),
                chatState.currentUser!.id,
              ],
              'distinct': true,
            },
          ),
          messageLimit: 0,
          paginationParams: const PaginationParams(
            limit: 1,
          ),
        );

        // A failed lookup falls back to the channel its members identify,
        // which is the same distinct channel.
        final res = result.getOrDefault(const []);
        final channelExisted = res.length == 1;
        if (channelExisted) {
          channel = res.first;
          await channel!.watch();
        } else {
          channel = chatState.client.channel(
            'messaging',
            data: CreateChannelData(
              members: [
                ..._selectedUsers.map((e) => ChannelMemberData(userId: e.id)),
                ChannelMemberData(userId: chatState.currentUser!.id),
              ],
            ),
          );
        }

        setState(() {
          _showUserList = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _searchFocusNode.dispose();
    _messageInputFocusNode.dispose();
    _controller.removeListener(_userNameListener);
    _controller.clear();
    _controller.dispose();
    userListController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return StreamScaffold(
      backgroundColor: context.streamColorScheme.backgroundApp,
      appBar: StreamAppBar(title: const Text('New Chat')),
      body: StreamConnectionStatusBuilder(
        statusBuilder: (context, status) {
          final topInset = MediaQuery.paddingOf(context).top;
          var statusString = '';
          var showStatus = true;

          switch (status) {
            case ConnectionStatus.connected:
              statusString = 'Connected';
              showStatus = false;
              break;
            case ConnectionStatus.connecting:
              statusString = 'Reconnecting...';
              break;
            case ConnectionStatus.disconnected:
              statusString = 'Disconnected';
              break;
          }
          final content = StreamInfoTile(
            showMessage: showStatus,
            tileAnchor: Alignment.topCenter,
            childAnchor: Alignment.topCenter,
            message: statusString,
            child: StreamChannel(
              showLoading: false,
              channel: channel!,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (topInset > 0) SizedBox(height: topInset),
                  ChipsInputTextField<User>(
                    key: _chipInputTextFieldStateKey,
                    controller: _controller,
                    focusNode: _searchFocusNode,
                    hint: 'Type a name',
                    chipBuilder: (context, user) {
                      return GestureDetector(
                        onTap: () {
                          _chipInputTextFieldState?.removeItem(user);
                          _searchFocusNode.requestFocus();
                        },
                        child: Stack(
                          alignment: AlignmentDirectional.centerStart,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                color: context.streamColorScheme.textDisabled,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              padding: const EdgeInsets.only(left: 24),
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(8, 4, 12, 4),
                                child: Text(
                                  user.nameOrId,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: context.streamColorScheme.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                            Container(
                              foregroundDecoration: BoxDecoration(
                                color: context.streamColorScheme.backgroundOverlayLight,
                                shape: BoxShape.circle,
                              ),
                              child: StreamUserAvatar(
                                size: .sm,
                                user: user,
                                showOnlineIndicator: false,
                              ),
                            ),
                            Icon(context.streamIcons.xmark),
                          ],
                        ),
                      );
                    },
                    onChipAdded: (user) {
                      setState(() => _selectedUsers.add(user));
                    },
                    onChipRemoved: (user) {
                      setState(() => _selectedUsers.remove(user));
                    },
                  ),
                  if (!_isSearchActive && !_selectedUsers.isNotEmpty)
                    InkWell(
                      onTap: () {
                        GoRouter.of(context).pushNamed(
                          Routes.NEW_GROUP_CHAT.name,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            StreamNeumorphicButton(
                              child: Center(
                                child: Icon(
                                  context.streamIcons.users,
                                  color: context.streamColorScheme.accentPrimary,
                                  size: 24,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Create a Group',
                              style: context.streamTextTheme.bodyEmphasis,
                            ),
                          ],
                        ),
                      ),
                    ),
                  if (_showUserList)
                    Container(
                      width: double.maxFinite,
                      decoration: BoxDecoration(
                        color: context.streamColorScheme.backgroundElevation1,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          vertical: 8,
                          horizontal: 8,
                        ),
                        child: Text(
                          _isSearchActive ? 'Matches for "$_userNameQuery"' : 'On the platform',
                          style: context.streamTextTheme.captionDefault.copyWith(
                            color: context.streamColorScheme.textPrimary.withOpacity(.5),
                          ),
                        ),
                      ),
                    ),
                  Expanded(
                    child: _showUserList
                        ? GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onPanDown: (_) => FocusScope.of(context).unfocus(),
                            child: StreamUserListView(
                              controller: userListController,
                              padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
                              onUserTap: (user) {
                                _controller.clear();
                                if (!_selectedUsers.contains(user)) {
                                  _chipInputTextFieldState
                                    ?..addItem(user)
                                    ..pauseItemAddition();
                                } else {
                                  _chipInputTextFieldState!.removeItem(user);
                                }
                              },
                              itemBuilder:
                                  (
                                    context,
                                    users,
                                    index,
                                    defaultWidget,
                                  ) {
                                    return defaultWidget.copyWith(
                                      selected: _selectedUsers.contains(users[index]),
                                    );
                                  },
                              emptyBuilder: (_) {
                                return LayoutBuilder(
                                  builder: (context, viewportConstraints) {
                                    return SingleChildScrollView(
                                      physics: const AlwaysScrollableScrollPhysics(),
                                      child: ConstrainedBox(
                                        constraints: BoxConstraints(
                                          minHeight: viewportConstraints.maxHeight,
                                        ),
                                        child: Center(
                                          child: Column(
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(24),
                                                child: Icon(
                                                  context.streamIcons.search,
                                                  size: 96,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              Text(
                                                'No user matches these keywords...',
                                                style: context.streamTextTheme.captionDefault.copyWith(
                                                  color: context.streamColorScheme.textPrimary.withOpacity(.5),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                );
                              },
                            ),
                          )
                        : FutureBuilder<bool>(
                            future: channel!.initialized,
                            builder: (context, snapshot) {
                              if (snapshot.data == true) {
                                return const StreamMessageListView();
                              }

                              return Center(
                                child: Text(
                                  'No chats here yet...',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: context.streamColorScheme.textPrimary.withOpacity(.5),
                                  ),
                                ),
                              );
                            },
                          ),
                  ),
                  StreamMessageComposer(
                    focusNode: _messageInputFocusNode,
                    preMessageSending: (message) async {
                      await channel!.watch();
                      return message;
                    },
                    onMessageSent: (m) {
                      GoRouter.of(context).goNamed(
                        Routes.CHANNEL_PAGE.name,
                        pathParameters: Routes.CHANNEL_PAGE.params(channel!),
                      );
                    },
                  ),
                ],
              ),
            ),
          );

          return SafeArea(top: false, bottom: false, child: content);
        },
      ),
    );
  }
}
