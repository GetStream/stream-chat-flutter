import 'package:stream_core/stream_core.dart' show PatternMatching, Result;

import '../../open_api/api.dart' as api;
import '../core/models/response/transcribe_message_response.dart';
import 'mapper/messages_mapper.dart';

/// Repository dedicated to message operations.
class MessagesRepository {
  /// Creates a new messages repository.
  const MessagesRepository(this._api);

  final api.DefaultApi _api;

  /// Transcribes the voice recordings in the message with [messageId].
  ///
  /// {@macro transcribeMessage}
  Future<Result<TranscribeMessageResponse>> transcribeMessage(
    String messageId,
  ) async {
    final result = await _api.transcribeMessage(id: messageId);

    return result.map((response) => response.toModel());
  }
}
