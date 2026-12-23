import 'package:stream_chat/stream_chat.dart';
import 'package:test/test.dart';

import '../../client/message_fixtures.dart';

void main() {
  test('GiphyInfoType names each rendition as Giphy does', () {
    expect(GiphyInfoType.original.value, 'original');
    expect(GiphyInfoType.fixedHeight.value, 'fixed_height');
    expect(GiphyInfoType.fixedHeightStill.value, 'fixed_height_still');
    expect(GiphyInfoType.fixedHeightDownsampled.value, 'fixed_height_downsampled');
  });

  test('Attachment.giphyInfo reads the address and the dimensions of the rendition asked for', () {
    final attachment = Attachment(giphy: giphyImagesFixture());

    final info = attachment.giphyInfo(GiphyInfoType.fixedHeightStill);

    expect(info?.url, 'https://example.com/fixed_height_still.gif');
    expect(info?.width, 300);
    expect(info?.height, 200);
  });

  test('Attachment.giphyInfo is null for an attachment without Giphy renditions', () {
    expect(Attachment().giphyInfo(GiphyInfoType.original), isNull);
  });

  test('Attachment.giphyInfo is null for a rendition without an address', () {
    final giphy = giphyImagesFixture();
    final attachment = Attachment(
      giphy: giphy.copyWith(original: giphy.original.copyWith(url: '')),
    );

    expect(attachment.giphyInfo(GiphyInfoType.original), isNull);
  });

  test('Attachment.giphyInfo is null for a rendition whose width or height is not a number', () {
    final giphy = giphyImagesFixture();
    final noWidth = Attachment(
      giphy: giphy.copyWith(original: giphy.original.copyWith(width: '')),
    );
    final noHeight = Attachment(
      giphy: giphy.copyWith(original: giphy.original.copyWith(height: 'tall')),
    );

    expect(noWidth.giphyInfo(GiphyInfoType.original), isNull);
    expect(noHeight.giphyInfo(GiphyInfoType.original), isNull);
  });
}
