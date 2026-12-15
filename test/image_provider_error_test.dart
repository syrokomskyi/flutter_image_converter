import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:test/test.dart';

class CountingOneFrameImageStreamCompleter
    extends OneFrameImageStreamCompleter {
  CountingOneFrameImageStreamCompleter(super.image);

  var addedListeners = 0;
  var removedListeners = 0;

  @override
  void addListener(ImageStreamListener listener) {
    addedListeners += 1;
    super.addListener(listener);
  }

  @override
  void removeListener(ImageStreamListener listener) {
    removedListeners += 1;
    super.removeListener(listener);
  }
}

class CountingImageProvider extends ImageProvider<CountingImageProvider> {
  CountingImageProvider(this.completer);

  final CountingOneFrameImageStreamCompleter completer;

  @override
  Future<CountingImageProvider> obtainKey(ImageConfiguration configuration) =>
      SynchronousFuture(this);

  @override
  ImageStreamCompleter loadImage(
    CountingImageProvider key,
    ImageDecoderCallback decode,
  ) =>
      completer;
}

Future<ImageInfo> loadTestImageInfo() async {
  final bytes = File('./test/data/h.jpg').readAsBytesSync();
  final codec = await ui.instantiateImageCodec(bytes);
  final frame = await codec.getNextFrame();
  return ImageInfo(image: frame.image);
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  test('invalid memory image completes with the codec error', () async {
    final future = MemoryImage(Uint8List.fromList(<int>[1, 2, 3])).uiImage;

    try {
      await future.timeout(const Duration(seconds: 1));
      fail('Expected invalid image conversion to fail.');
    } catch (error) {
      expect(
        error,
        isNot(isA<TimeoutException>()),
        reason: 'The conversion future must complete instead of hanging.',
      );
    }
  });

  test('uiImage removes its image stream listener after completion', () async {
    final completer = CountingOneFrameImageStreamCompleter(loadTestImageInfo());
    final provider = CountingImageProvider(completer);

    await provider.uiImage;

    expect(completer.addedListeners, greaterThan(0));
    expect(
      completer.removedListeners,
      completer.addedListeners,
      reason: 'Every listener added by the conversion must be detached.',
    );
  });
}
