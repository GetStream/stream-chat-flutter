import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

void main() {
  test('SearchAllResponse.fromJson reads the messages that matched, each with its channel', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': [
          {
            'message': {
              'id': 'message-1',
              'text': 'Mateo shared the deck',
              'channel': {
                'id': 'team',
                'type': 'messaging',
                'cid': 'messaging:team',
                'member_count': 12,
                'members': [
                  {'user_id': 'mateo'},
                ],
              },
            },
          },
        ],
      },
    });

    final result = response.messages!.items.single;
    expect(result.message.id, 'message-1');
    expect(result.channel?.cid, 'messaging:team');
    expect(result.channel?.memberCount, 12);
    expect(result.channel?.members?.single.userId, 'mateo');
  });

  test('SearchAllResponse.fromJson keeps the channel out of the extra data of a message', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': [
          {
            'message': {
              'id': 'message-1',
              'channel': {'id': 'team', 'type': 'messaging', 'cid': 'messaging:team'},
            },
          },
        ],
      },
    });

    final result = response.messages!.items.single;
    expect(result.message.extraData, isNot(contains('channel')));
  });

  test('SearchAllResponse.fromJson reads a message without its channel', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': [
          {
            'message': {'id': 'message-1'},
          },
        ],
      },
    });

    final result = response.messages!.items.single;
    expect(result.message.id, 'message-1');
    expect(result.channel, isNull);
  });

  test('SearchAllResponse.fromJson reads the words of a message that matched', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': [
          {
            'message': {'id': 'message-1', 'text': 'Big party tonight'},
            'matched_terms': ['party'],
          },
        ],
      },
    });

    expect(response.messages!.items.single.matchedTerms, ['party']);
  });

  test('SearchAllResponse.fromJson has no matched words for a message that comes without them', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': [
          {
            'message': {'id': 'message-1'},
          },
        ],
      },
    });

    expect(response.messages!.items.single.matchedTerms, isEmpty);
  });

  test('SearchAllResponse.fromJson reads the users that matched', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {
        'users': [
          {'id': 'mateo', 'name': 'Mateo Alvarez'},
        ],
      },
    });

    expect(response.users!.items.single.name, 'Mateo Alvarez');
  });

  test('SearchAllResponse.fromJson reads the channels that matched, each with its members', () {
    final response = SearchAllResponse.fromJson(const {
      'channels': {
        'channels': [
          {
            'channel': {
              'id': 'farewell',
              'type': 'messaging',
              'cid': 'messaging:farewell',
              'member_count': 12,
            },
            'members': [
              {'user_id': 'mateo'},
              {'user_id': 'elena'},
            ],
          },
        ],
      },
    });

    final channel = response.channels!.items.single;
    expect(channel.channel?.cid, 'messaging:farewell');
    expect(channel.channel?.memberCount, 12);
    expect(channel.members, hasLength(2));
  });

  test('SearchAllResponse.fromJson has no section for a kind of result that was not searched', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {'users': <Object?>[]},
    });

    expect(response.messages, isNull);
    expect(response.channels, isNull);
  });

  test('SearchAllResponse.fromJson reads a section with nothing in it as empty', () {
    final response = SearchAllResponse.fromJson(const {
      'users': <String, Object?>{},
    });

    expect(response.users!.items, isEmpty);
    expect(response.users!.error, isNull);
  });

  test('SearchAllResponse.fromJson reads the cursor for the next page of a section', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {'users': <Object?>[], 'next': 'page-2'},
    });

    expect(response.users!.next, 'page-2');
  });

  test('SearchAllResponse.fromJson has no cursor for a section without more results', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {'users': <Object?>[]},
    });

    expect(response.users!.next, isNull);
  });

  test('SearchAllResponse.fromJson reads why a section failed', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'error': {'code': 'backend_timeout', 'message': 'messages search timed out'},
      },
    });

    expect(
      response.messages!.error,
      const SearchAllSectionError(code: .backendTimeout, message: 'messages search timed out'),
    );
  });

  test('SearchAllResponse.fromJson keeps the results of a section next to one that failed', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'error': {'code': 'backend_timeout'},
      },
      'users': {
        'users': [
          {'id': 'mateo'},
        ],
      },
    });

    expect(response.users!.items, hasLength(1));
  });

  test('SearchAllResponse.fromJson keeps an error code it does not know', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {
        'error': {'code': 'shed', 'message': 'users search was shed'},
      },
    });

    expect(response.users!.error?.code, const SearchAllErrorCode('shed'));
  });

  test('SearchAllResponse.fromJson reads a section error without a code as an internal error', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {
        'error': {'message': 'users search failed'},
      },
    });

    expect(response.users!.error?.code, SearchAllErrorCode.internalError);
  });

  test('SearchAllResponse.fromJson marks a section that started over because its cursor was rejected', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {
        'users': <Object?>[],
        'warning': {'code': 'cursor_rejected'},
      },
    });

    expect(response.users!.isCursorRejected, isTrue);
  });

  test('SearchAllResponse.fromJson does not mark a section without a warning as cursor-rejected', () {
    final response = SearchAllResponse.fromJson(const {
      'users': {'users': <Object?>[]},
    });

    expect(response.users!.isCursorRejected, isFalse);
  });

  test('SearchAllResponse.fromJson reads the warning of a search that covered only some channels', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {
        'results': <Object?>[],
        'results_warning': {
          'warning_code': 1,
          'warning_description': 'Limited search to 2 channels',
          'channel_search_count': 2,
          'channel_search_cids': ['messaging:a', 'messaging:b'],
        },
      },
    });

    expect(
      response.messages!.resultsWarning,
      const SearchWarning(
        warningCode: 1,
        warningDescription: 'Limited search to 2 channels',
        channelSearchCount: 2,
        channelSearchCids: ['messaging:a', 'messaging:b'],
      ),
    );
  });

  test('SearchAllResponse.fromJson has no results warning when every channel was searched', () {
    final response = SearchAllResponse.fromJson(const {
      'messages': {'results': <Object?>[]},
    });

    expect(response.messages!.resultsWarning, isNull);
  });

  test('SearchAllSectionError can be handled as a StreamChatError', () {
    const error = SearchAllSectionError(code: .backendTimeout, message: 'timed out');

    expect(
      error,
      isA<StreamChatError>().having((it) => it.message, 'message', 'timed out'),
    );
  });

  test('SearchAllSectionError.isRetriable is true for a timed out search', () {
    const error = SearchAllSectionError(code: .backendTimeout);

    expect(error.isRetriable, isTrue);
  });

  test('SearchAllSectionError.isRetriable is true for a search turned away because of load', () {
    const error = SearchAllSectionError(code: .backendUnavailable);

    expect(error.isRetriable, isTrue);
  });

  test('SearchAllSectionError.isRetriable is false for an unsupported search', () {
    const error = SearchAllSectionError(code: .unsupported);

    expect(error.isRetriable, isFalse);
  });

  test('SearchAllSectionError.isRetriable is false for a search that failed for another reason', () {
    const error = SearchAllSectionError(code: .internalError);

    expect(error.isRetriable, isFalse);
  });

  test('SearchAllSectionError.isRetriable is false for an unknown error code', () {
    const error = SearchAllSectionError(code: SearchAllErrorCode('shed'));

    expect(error.isRetriable, isFalse);
  });

  test('SearchAllQuery.copyWith replaces only the given fields', () {
    const query = SearchAllQuery(text: 'mateo', limit: 5, next: {SearchAllEntity.users: 'page-2'});

    expect(
      query.copyWith(text: 'ana', next: const {}),
      const SearchAllQuery(text: 'ana', limit: 5, next: {}),
    );
  });
}
