import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:test/test.dart';

import 'helpers/check_image.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final source = File('./test/data/h.jpg').uint8ListSync;
  final etalon = source.imageImageSync;

  test('imageImage', () {
    final r = source.imageImageSync;
    checkImage(r, other: etalon);
  });

  test('uiImage', () async {
    final r = await source.uiImage;
    checkImage(await r.imageImage, other: etalon);
  });

  test('widgetImage', () async {
    final r = source.widgetImageSync;
    checkImage(await r.imageImage, other: etalon);
  });

  test('imageProvider', () async {
    final r = source.imageProviderSync;
    checkImage(await r.imageImage, other: etalon);
  });

  test('uint8List', () {
    final r = source;
    checkImage(r.imageImageSync, other: etalon);
  });

  test('pngUint8List emits PNG encoded bytes', () {
    final r = source.pngUint8ListSync;

    expect(r.length, greaterThan(8));
    expect(r.sublist(0, 8), <int>[137, 80, 78, 71, 13, 10, 26, 10]);
    checkImage(r.imageImageSync, other: etalon);
  });

  test('bmpUint8List emits BMP encoded bytes', () {
    final r = source.bmpUint8ListSync;

    expect(r.length, greaterThan(2));
    expect(r[0], 0x42);
    expect(r[1], 0x4D);
    checkImage(r.imageImageSync, other: etalon);
  });

  test('imageImageSync rejects undecodable bytes as malformed input', () {
    expect(
      () => Uint8List.fromList(<int>[1, 2, 3]).imageImageSync,
      throwsFormatException,
    );
  });
}
