import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:image/image.dart' as image;
import 'package:test/test.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  final pixels = Uint8List.fromList(<int>[
    255, 0, 0, 255, // red
    0, 255, 0, 128, // half-transparent green
  ]);

  group('RawRgbaImage', () {
    test('validates dimensions and exact RGBA byte length', () {
      expect(
        () => RawRgbaImage(width: 0, height: 1, bytes: pixels),
        throwsArgumentError,
      );
      expect(
        () => RawRgbaImage(width: 2, height: 1, bytes: pixels.sublist(0, 7)),
        throwsArgumentError,
      );
    });

    test('copies input bytes and exposes dimensions and row stride', () {
      final source = Uint8List.fromList(pixels);
      final raw = RawRgbaImage(width: 2, height: 1, bytes: source);
      source[0] = 0;

      expect(raw.width, 2);
      expect(raw.height, 1);
      expect(raw.rowStride, 8);
      expect(raw.bytes, pixels);
    });

    test('image.Image converts to explicit RGBA bytes without encoding', () {
      final source = image.Image.fromBytes(
        width: 2,
        height: 1,
        bytes: pixels.buffer,
        numChannels: 4,
        order: image.ChannelOrder.rgba,
      );

      final raw = source.rawRgbaImageSync;

      expect(raw.bytes, pixels);
    });

    test('image.Image round trip preserves exact RGBA pixels', () {
      final raw = RawRgbaImage(width: 2, height: 1, bytes: pixels);

      final converted = raw.imageImageSync;

      expect(converted.width, 2);
      expect(converted.height, 1);
      expect(converted.numChannels, 4);
      expect(converted.getBytes(order: image.ChannelOrder.rgba), pixels);
    });

    test('ui.Image round trip preserves dimensions and RGBA pixels', () async {
      final raw = RawRgbaImage(width: 2, height: 1, bytes: pixels);

      final uiImage = await raw.uiImage;
      final roundTrip = await uiImage.rawRgbaImage;

      expect(uiImage.width, 2);
      expect(uiImage.height, 1);
      expect(roundTrip.bytes, pixels);
    });

    test('encoded byte inputs can be reinterpreted explicitly as raw RGBA', () {
      final raw = pixels.asRawRgbaImage(width: 2, height: 1);

      expect(raw.bytes, pixels);
    });
  });
}
