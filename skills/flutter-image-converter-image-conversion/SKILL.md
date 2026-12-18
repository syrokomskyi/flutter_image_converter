---
name: flutter-image-converter-image-conversion
description: >-
  Use when converting images in a Flutter app with flutter_image_converter,
  especially between image.Image, ui.Image, widget.Image, ImageProvider,
  IconData, raw RGBA pixels, encoded Uint8List, and List<int>.
---

# Flutter Image Converter

## Purpose

Use `flutter_image_converter` extension methods instead of handwritten image
codec, byte-conversion, raw-pixel conversion, icon-rasterization, or
widget-construction glue. The package is Flutter-only because its public API
exposes `dart:ui` and Flutter widget types.

## Rules

- Import `package:flutter_image_converter/flutter_image_converter.dart` in the
  Dart file where conversions are performed.
- Import `package:flutter/widgets.dart` or another Flutter UI library when the
  example also uses `AssetImage`, `ImageProvider`, `IconData`, or widget types.
- Await the futures returned by asynchronous getters and methods. Use
  synchronous members only where the API explicitly provides a `Sync` variant
  or the widget already carries its image provider.
- Do not treat asynchronous conversion as background-isolate execution.
  Encoding, decoding, rasterizing, or copying large images can still block the
  UI isolate; move large image work to a background isolate at the application
  level when needed.
- Use `pngUint8List` when encoded PNG bytes are required. On `image.Image`,
  `uint8List` exposes the `image` package's internal storage format and is not
  a PNG encoding operation.
- Treat ordinary byte-input conversions as encoded-image-byte operations. Do
  not pass raw pixel bytes to `imageImage`, `uiImage`, `widgetImage`, or
  `imageProvider` unless they have first been encoded as PNG, BMP, or another
  supported image format.
- Use `asRawRgbaImage(width: ..., height: ...)` when a `Uint8List` or
  `List<int>` already contains tightly packed row-major 8-bit RGBA pixels. The
  byte length must be exactly `width * height * 4`.
- Use `rawRgbaImage` or `rawRgbaImageSync` when pixel bytes must cross an API
  boundary or remain independent of the `image` package's internal storage
  format. `RawRgbaImage` is the package's explicit raw-pixel representation.
- Use `IconData.uiImage(...)`, `IconData.imageImage(...)`,
  `IconData.rawRgbaImage(...)`, or `IconData.pngUint8List(...)` to rasterize
  icon font glyphs. Pass explicit size, color, text direction, and font
  rendering parameters because no widget context or `IconTheme` is available.
- Do not expect SVG input support. SVG is vector markup; parse and rasterize it
  with `flutter_svg` or `vector_graphics` before using this package for bitmap
  conversions.
- Use `bmpUint8List` only when BMP output is actually required.
- Treat `List<int>` input as byte input that is first materialized as
  `Uint8List`; `Uint8List` input is used directly.
- Remember that Dart extension resolution uses the receiver's static type. Use
  a statically typed `Uint8List` when the direct byte implementation is
  intended.
- Handle decoder detection, decoding, encoding, rasterization, and conversion
  failures at the application boundary. Undetectable or undecodable encoded
  input bytes throw `FormatException`; invalid raw dimensions or byte lengths
  throw `ArgumentError`. For `ImageProvider` input, failures complete the
  conversion future as an error; use application-level error handling and
  timeouts because the current API provides no timeout or cancellation control.
- Dispose `ui.Image` instances owned by the application when they are no longer
  needed; do not dispose an image still used by a widget, painter, cache, or
  another owner.
- Do not add manual `instantiateImageCodec`, `findDecoderForData`,
  `decodeImageFromPixels`, icon `TextPainter`/`PictureRecorder`, or
  `MemoryImage` glue when the package already exposes the needed conversion.

## Examples

### Convert an asset image provider to `ui.Image`

```dart
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';

Future<ui.Image> loadExample() => AssetImage('assets/example.webp').uiImage;
```

### Convert encoded bytes to a widget

```dart
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';

Widget buildImage(Uint8List encodedBytes) => encodedBytes.widgetImageSync;
```

### Convert package `image.Image` to PNG bytes

```dart
import 'dart:typed_data';

import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:image/image.dart' as image;

Future<Uint8List> encodePng(image.Image decoded) => decoded.pngUint8List;
```

### Read explicit raw RGBA pixels

```dart
import 'dart:ui' as ui;

import 'package:flutter_image_converter/flutter_image_converter.dart';

Future<RawRgbaImage> readPixels(ui.Image source) => source.rawRgbaImage;
```

### Create an image from raw RGBA bytes

```dart
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter_image_converter/flutter_image_converter.dart';

Future<ui.Image> restorePixels(
  Uint8List bytes, {
  required int width,
  required int height,
}) {
  final raw = bytes.asRawRgbaImage(width: width, height: height);
  return raw.uiImage;
}
```

### Rasterize `IconData`

```dart
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';

Future<ui.Image> rasterizeAddIcon() {
  const icon = IconData(0xE047, fontFamily: 'MaterialIcons');
  return icon.uiImage(size: 48, color: const Color(0xFFF36000));
}
```

### Convert an image provider to a widget synchronously

```dart
import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';

Widget buildAsset() => AssetImage('assets/example.webp').widgetImageSync;
```

## API selection guide

- `imageImage` / `imageImageSync`: convert to `image.Image` from the `image`
  package.
- `uiImage`: convert to Flutter's `ui.Image`; codec creation or rasterization
  is asynchronous.
- `widgetImage` / `widgetImageSync`: convert to `widget.Image`.
- `imageProvider` / `imageProviderSync`: convert to `ImageProvider` where the
  source type supports those members.
- `rawRgbaImage` / `rawRgbaImageSync`: convert to the explicit validated raw
  RGBA pixel representation.
- `asRawRgbaImage(width: ..., height: ...)`: reinterpret existing raw RGBA
  bytes without encoded-format detection.
- `uint8List`: obtain the source type's byte representation; consult the byte
  contracts before treating the result as an encoded image file.
- `pngUint8List` / `pngUint8ListSync`: obtain or convert to PNG-encoded bytes.
- `bmpUint8List` / `bmpUint8ListSync`: obtain or convert to BMP-encoded bytes.

The README compact matrix is the direction-level overview. The
[full conversion reference](https://github.com/syrokomskyi/flutter_image_converter/blob/master/doc/conversions.md)
is the member-level authority for which of these members exists on each source
type. Do not infer a synchronous variant when the reference does not list one.

## Verification

After changing conversion code in an application or in this package, run:

```sh
flutter analyze --fatal-infos --fatal-warnings
flutter test
```
