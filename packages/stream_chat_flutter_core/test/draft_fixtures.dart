import 'package:stream_chat/stream_chat.dart';

/// A draft in channel [channelCid], or `messaging:123` when it is omitted.
Draft generateDraft({
  String? channelCid,
  String? text,
  String? parentId,
  DateTime? createdAt,
}) {
  return Draft(
    channelCid: channelCid ?? 'messaging:123',
    createdAt: createdAt ?? DateTime.now(),
    message: DraftMessage(
      text: text ?? 'Test draft message',
    ),
    parentId: parentId,
  );
}

/// [count] drafts in consecutive channels, each a minute older than the last.
List<Draft> generateDrafts({
  int count = 2,
  List<String>? texts,
  int? startId,
  bool withThreads = false,
}) {
  final now = DateTime.now();
  final baseId = startId ?? 123;

  return List.generate(count, (index) {
    final text = texts != null && index < texts.length ? texts[index] : 'Draft ${index + 1}';

    return generateDraft(
      channelCid: 'messaging:${baseId + index}',
      text: text,
      createdAt: now.subtract(Duration(minutes: index)),
      parentId: withThreads && index.isOdd ? 'parent${index ~/ 2}' : null,
    );
  });
}
