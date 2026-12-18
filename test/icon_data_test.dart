import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:test/test.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  const addIcon = IconData(0xE047, fontFamily: 'MaterialIcons');

  group('IconData conversion', () {
    test('renders an icon into a square ui.Image', () async {
      final rendered = await addIcon.uiImage(
        size: 32,
        color: const Color(0xFFF44336),
      );

      expect(rendered.width, 32);
      expect(rendered.height, 32);

      final raw = await rendered.rawRgbaImage;
      var opaquePixels = 0;
      for (var i = 3; i < raw.bytes.length; i += 4) {
        if (raw.bytes[i] > 0) {
          opaquePixels += 1;
        }
      }
      expect(opaquePixels, greaterThan(0));
    });

    test('converts an icon into image.Image pixels', () async {
      final converted = await addIcon.imageImage(
        size: 16,
        color: const Color(0xFF2196F3),
      );

      expect(converted.width, 16);
      expect(converted.height, 16);
      expect(converted.numChannels, greaterThanOrEqualTo(3));
    });

    test('rejects a non-positive output size', () async {
      await expectLater(
        addIcon.uiImage(size: 0),
        throwsArgumentError,
      );
    });
  });
}
