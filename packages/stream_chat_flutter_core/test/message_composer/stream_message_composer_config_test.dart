import 'package:flutter_test/flutter_test.dart';
import 'package:stream_chat_flutter_core/stream_chat_flutter_core.dart';

void main() {
  test('merge replaces only the settings set in the other config', () {
    const validator = StreamAttachmentValidator(maxAttachmentCount: 2);
    const app = StreamMessageComposerConfig(draftsEnabled: false, typingEventsEnabled: true);
    const other = StreamMessageComposerConfig(typingEventsEnabled: false, attachmentValidator: validator);

    expect(
      app.merge(other),
      const StreamMessageComposerConfig(
        draftsEnabled: false,
        typingEventsEnabled: false,
        attachmentValidator: validator,
      ),
    );
  });

  test('merge takes every setting set in the other config', () {
    expect(const StreamMessageComposerConfig().merge(_allSet), _allSet);
  });

  test('merge keeps every setting the other config leaves out', () {
    expect(_allSet.merge(const StreamMessageComposerConfig()), _allSet);
  });

  test('merge with null changes nothing', () {
    const app = StreamMessageComposerConfig(draftsEnabled: false);

    expect(app.merge(null), app);
  });
}

const _allSet = StreamMessageComposerConfig(
  validator: _allowAll,
  draftsEnabled: false,
  typingEventsEnabled: false,
  linkPreviews: LinkPreviewConfig(enabled: false),
  attachmentValidator: StreamAttachmentValidator(maxAttachmentCount: 2),
  fileStore: StreamMessageComposerFileStore.none(),
  pollConfig: PollConfig(allowDuplicateOptions: true),
  autocompleteTriggers: [StreamMentionTrigger()],
);

SendBlockedReason? _allowAll(MessageComposerValidationDetails details) => null;
