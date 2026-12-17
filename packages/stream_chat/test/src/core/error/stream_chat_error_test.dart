import 'package:dio/dio.dart';
import 'package:stream_chat/src/core/api/responses.dart';
import 'package:stream_chat/src/core/error/error.dart';
import 'package:test/test.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

DioException _dioException(DioExceptionType type) => DioException(
  requestOptions: RequestOptions(path: 'test-path'),
  type: type,
);

void main() {
  group('StreamChatError', () {
    test('should match if message is same', () {
      const message = 'test-error-message';
      const error = StreamChatError(message);
      const error2 = StreamChatError(message);

      expect(error, error2);
    });

    test('`.toString`', () {
      const message = 'test-error-message';
      const error = StreamChatError(message);

      expect(error.toString(), 'StreamChatError(message: $message)');
    });
  });

  group('StreamWebSocketError', () {
    test('.fromWebSocketChannelError reads as a fixed message for a wrapped failure', () {
      final error = StreamWebSocketError.fromWebSocketChannelError(
        WebSocketChannelException.from(
          Exception(
            "Connection to 'https://example.com:443/connect?json=%7B%7D&version=1#' was not upgraded to websocket",
          ),
        ),
      );

      expect(error.message, 'The WebSocket connection failed');
    });

    test('.fromWebSocketChannelError keeps a message of its own', () {
      final error = StreamWebSocketError.fromWebSocketChannelError(
        WebSocketChannelException('WebSocket connection failed.'),
      );

      expect(error.message, 'WebSocket connection failed.');
    });

    test('.fromStreamError', () {
      final data = ErrorResponse()..code = 333;
      final error = StreamWebSocketError.fromStreamError(data.toJson());
      expect(error, isNotNull);
      expect(error.code, data.code);
    });

    test('should match if message and data.code is same', () {
      const message = 'test-error-message';
      final data = ErrorResponse()..code = 333;
      final error = StreamWebSocketError(message, data: data);
      final error2 = StreamWebSocketError(message, data: data);

      expect(error, error2);
    });

    test('`.toString`', () {
      const message = 'test-error-message';
      final data = ErrorResponse()..code = 333;
      final error = StreamWebSocketError(message, data: data);

      expect(
        error.toString(),
        'StreamWebSocketError(code: ${data.code}, message: $message, data: $data)',
      );
    });

    test('`.toString` omits code when absent', () {
      const error = StreamWebSocketError('boom');
      expect(error.toString(), 'StreamWebSocketError(message: boom)');
    });
  });

  group('StreamChatNetworkError', () {
    test('.raw', () {
      const code = 333;
      const message = 'test-error-message';
      final error = StreamChatNetworkError.raw(code: code, message: message);
      expect(error, isNotNull);
      expect(error.code, code);
      expect(error.message, message);
    });

    test('.fromDioException', () {
      const code = 333;
      const statusCode = 666;
      const message = 'test-error-message';
      final options = RequestOptions(path: 'test-path');
      final data = ErrorResponse()
        ..code = code
        ..statusCode = statusCode
        ..message = message;
      final dioError = DioException(
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: data.statusCode,
          data: data.toJson(),
        ),
      );
      final error = StreamChatNetworkError.fromDioException(dioError);
      expect(error, isNotNull);
      expect(error.code, code);
      expect(error.message, message);
      expect(error.statusCode, statusCode);
      expect(error.data?.code, data.code);
      expect(error.data?.statusCode, data.statusCode);
      expect(error.data?.message, data.message);
    });

    test('.fromDioException with String data', () {
      const code = 333;
      const statusCode = 666;
      const message = 'test-error-message';
      final options = RequestOptions(path: 'test-path');
      const data =
          '''
      {
        "code": $code,
        "StatusCode": $statusCode,
        "message": "$message"
      }''';
      final dioError = DioException(
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: statusCode,
          data: data,
        ),
      );
      final error = StreamChatNetworkError.fromDioException(dioError);
      expect(error, isNotNull);
      expect(error.code, code);
      expect(error.message, message);
      expect(error.statusCode, statusCode);
      expect(error.data?.code, code);
      expect(error.data?.statusCode, statusCode);
      expect(error.data?.message, message);
    });

    test('.fromDioException with non-JSON String data falls back to '
        'statusMessage', () {
      const statusCode = 504;
      const statusMessage = 'Gateway Timeout';
      const body = 'upstream request timeout';
      final options = RequestOptions(path: 'test-path');
      final dioError = DioException(
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: statusCode,
          statusMessage: statusMessage,
          data: body,
        ),
      );
      final error = StreamChatNetworkError.fromDioException(dioError);
      expect(error, isNotNull);
      expect(error.code, -1);
      expect(error.message, statusMessage);
      expect(error.statusCode, statusCode);
      expect(error.data, isNull);
    });

    test('.fromDioException with null data and existing response message', () {
      const statusCode = 666;
      const message = 'test-error-message';
      final options = RequestOptions(path: 'test-path');
      final dioError = DioException(
        requestOptions: options,
        response: Response(
          requestOptions: options,
          statusCode: statusCode,
          statusMessage: message,
        ),
      );
      final error = StreamChatNetworkError.fromDioException(dioError);
      expect(error, isNotNull);
      expect(error.code, -1);
      expect(error.message, message);
      expect(error.statusCode, statusCode);
      expect(error.data, isNull);
    });

    test('.fromDioException with null data and existing exception message', () {
      const statusCode = 666;
      const message = 'test-error-message';
      final options = RequestOptions(path: 'test-path');
      final dioError = DioException(
        requestOptions: options,
        message: message,
        response: Response(
          requestOptions: options,
          statusCode: statusCode,
        ),
      );
      final error = StreamChatNetworkError.fromDioException(dioError);
      expect(error, isNotNull);
      expect(error.code, -1);
      expect(error.message, message);
      expect(error.statusCode, statusCode);
      expect(error.data, isNull);
    });

    test('should match if message, code and statusCode is same', () {
      const code = 333;
      const statusCode = 666;
      const message = 'test-error-message';
      final error = StreamChatNetworkError.raw(
        code: code,
        statusCode: statusCode,
        message: message,
      );
      final error2 = StreamChatNetworkError.raw(
        code: code,
        statusCode: statusCode,
        message: message,
      );

      expect(error, error2);
    });

    test('`.retriable` should return true if data is not present', () {
      const errorCode = ChatErrorCode.tokenExpired;
      final error = StreamChatNetworkError(errorCode);

      expect(error.isRetriable, isTrue);
    });

    group('`.isRetriable` with a server response', () {
      StreamChatNetworkError errorWithStatus(int statusCode) {
        return StreamChatNetworkError.raw(
          code: -1,
          statusCode: statusCode,
          message: 'error',
          data: ErrorResponse()..statusCode = statusCode,
        );
      }

      for (final statusCode in [408, 429, 500, 503]) {
        test('is true for status code $statusCode', () {
          expect(errorWithStatus(statusCode).isRetriable, isTrue);
        });
      }

      for (final statusCode in [400, 403, 404]) {
        test('is false for status code $statusCode', () {
          expect(errorWithStatus(statusCode).isRetriable, isFalse);
        });
      }
    });

    test('`.isMessageWindowExpired` should return true for an edit or delete past its window', () {
      const message = 'UpdateMessage failed with error: "This message can no longer be edited"';
      final error = StreamChatNetworkError.raw(
        code: 142,
        statusCode: 403,
        message: message,
        data: ErrorResponse()
          ..code = 142
          ..message = message
          ..statusCode = 403,
      );

      expect(error.isMessageWindowExpired, isTrue);
    });

    test('`.isMessageWindowExpired` should return false for another forbidden request', () {
      const message = 'UpdateMessage failed with error: "User is not allowed to update this message"';
      final error = StreamChatNetworkError.raw(
        code: ChatErrorCode.notAllowed.code,
        statusCode: 403,
        message: message,
        data: ErrorResponse()
          ..code = ChatErrorCode.notAllowed.code
          ..message = message
          ..statusCode = 403,
      );

      expect(error.isMessageWindowExpired, isFalse);
    });

    test('`.isMessageAlreadyExistsError` should return true for a duplicate message id rejection', () {
      const message = 'SendMessage failed with error: "a message with ID abc already exists"';
      final error = StreamChatNetworkError.raw(
        code: ChatErrorCode.inputError.code,
        statusCode: 400,
        message: message,
        data: ErrorResponse()
          ..code = ChatErrorCode.inputError.code
          ..message = message
          ..statusCode = 400,
      );

      expect(error.isMessageAlreadyExistsError, isTrue);
    });

    test('`.isMessageAlreadyExistsError` should return false for a poll option that already exists', () {
      const message = 'poll option with text A already exists';
      final error = StreamChatNetworkError.raw(
        code: ChatErrorCode.inputError.code,
        statusCode: 400,
        message: message,
        data: ErrorResponse()
          ..code = ChatErrorCode.inputError.code
          ..message = message
          ..statusCode = 400,
      );

      expect(error.isMessageAlreadyExistsError, isFalse);
    });

    test('`.isMessageAlreadyExistsError` should return false for the same text with another error code', () {
      const message = 'SendMessage failed with error: "a message with ID abc already exists"';
      final error = StreamChatNetworkError.raw(
        code: ChatErrorCode.notAllowed.code,
        statusCode: 403,
        message: message,
        data: ErrorResponse()
          ..code = ChatErrorCode.notAllowed.code
          ..message = message
          ..statusCode = 403,
      );

      expect(error.isMessageAlreadyExistsError, isFalse);
    });

    test('`.toString`', () {
      const errorCode = ChatErrorCode.tokenExpired;
      final error = StreamChatNetworkError(errorCode);
      expect(
        error.toString(),
        'StreamChatNetworkError('
        'code: ${errorCode.code}, '
        'message: ${errorCode.message})',
      );
    });

    test('`.toString` includes the transport type when known', () {
      final error = StreamChatNetworkError.fromDioException(
        DioException(
          requestOptions: RequestOptions(path: '/'),
          type: DioExceptionType.connectionError,
        ),
      );

      expect(error.toString(), contains('type: connectionError'));
    });

    group('.type from .fromDioException maps dio types 1:1', () {
      const cases = {
        DioExceptionType.connectionError: StreamChatNetworkErrorType.connectionError,
        DioExceptionType.connectionTimeout: StreamChatNetworkErrorType.connectionTimeout,
        DioExceptionType.sendTimeout: StreamChatNetworkErrorType.sendTimeout,
        DioExceptionType.receiveTimeout: StreamChatNetworkErrorType.receiveTimeout,
        DioExceptionType.transformTimeout: StreamChatNetworkErrorType.transformTimeout,
        DioExceptionType.badResponse: StreamChatNetworkErrorType.badResponse,
        DioExceptionType.cancel: StreamChatNetworkErrorType.cancel,
        DioExceptionType.badCertificate: StreamChatNetworkErrorType.badCertificate,
        DioExceptionType.unknown: StreamChatNetworkErrorType.unknown,
      };

      for (final MapEntry(key: dioType, value: expected) in cases.entries) {
        test('$dioType -> $expected', () {
          final error = StreamChatNetworkError.fromDioException(
            _dioException(dioType),
          );
          expect(error.type, expected);
        });
      }
    });

    test('.type defaults to unknown for non-network errors', () {
      final error = StreamChatNetworkError(ChatErrorCode.internalSystemError);
      expect(error.type, StreamChatNetworkErrorType.unknown);
    });

    test('.type is part of equality', () {
      final error = StreamChatNetworkError.raw(code: 1, message: 'msg');
      final error2 = StreamChatNetworkError.raw(
        code: 1,
        message: 'msg',
        type: StreamChatNetworkErrorType.connectionTimeout,
      );

      expect(error, isNot(error2));
    });

    group('.scheduledMessageErrorReason', () {
      const reasons = {
        114: ScheduledMessageErrorReason.scheduledMessagesDisabled,
        115: ScheduledMessageErrorReason.scheduledAtTooSoon,
        116: ScheduledMessageErrorReason.scheduledAtTooFar,
        117: ScheduledMessageErrorReason.scheduledLimitChannel,
        118: ScheduledMessageErrorReason.scheduledLimitUser,
        119: ScheduledMessageErrorReason.scheduledMessageIdTaken,
        120: ScheduledMessageErrorReason.scheduledMessageNotEditable,
        121: ScheduledMessageErrorReason.scheduledMessageSending,
        122: ScheduledMessageErrorReason.scheduledMessageConflict,
        123: ScheduledMessageErrorReason.scheduledMessageAlreadySent,
        124: ScheduledMessageErrorReason.scheduledMessageCanceled,
      };

      for (final MapEntry(key: code, value: reason) in reasons.entries) {
        test('is $reason for code $code', () {
          final error = StreamChatNetworkError.raw(code: code, message: 'Refused', statusCode: 400);

          expect(error.scheduledMessageErrorReason, reason);
        });
      }

      test('is null when the message does not exist', () {
        final error = StreamChatNetworkError(ChatErrorCode.doesNotExist, statusCode: 404);

        expect(error.scheduledMessageErrorReason, isNull);
      });

      test('is null for an error about something else', () {
        final error = StreamChatNetworkError(ChatErrorCode.inputError, statusCode: 400);

        expect(error.scheduledMessageErrorReason, isNull);
      });
    });

    group('.isScheduledMessageNotFound', () {
      test('is true when the scheduled message is not found', () {
        final error = StreamChatNetworkError.raw(
          code: 16,
          message: 'UpdateScheduledMessage failed with error: "scheduled message a not found"',
          statusCode: 404,
        );

        expect(error.isScheduledMessageNotFound, isTrue);
      });

      test('is false when the quoted message is not found', () {
        final error = StreamChatNetworkError.raw(
          code: 16,
          message:
              'UpdateScheduledMessage failed with error: "Can\'t quote this message. Message with id a could not be found"',
          statusCode: 404,
        );

        expect(error.isScheduledMessageNotFound, isFalse);
      });
    });
  });
}
