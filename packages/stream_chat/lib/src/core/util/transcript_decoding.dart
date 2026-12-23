import '../models/attachment_transcript.dart';

/// Returns the status of a received transcript with [status] and [error].
///
/// A transcript with no status is final: failed when it carries an [error],
/// and completed otherwise.
// TODO(openapi-migration): inline into the attachments mapper once
// AttachmentTranscriptV1JsonConverter is removed in group 10
TranscriptStatus decodeTranscriptStatus(String? status, String? error) {
  return switch (status) {
    String() => TranscriptStatus(status),
    null => error == null ? .completed : .failed,
  };
}
