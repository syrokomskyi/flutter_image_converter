---
name: flutter-image-converter-image-conversion
description: >-
  Use when converting images in a Flutter app with flutter_image_converter,
  especially between image.Image, ui.Image, widget.Image, ImageProvider,
  Uint8List, and List<int>.
---

# Flutter Image Converter

## Purpose

Use `flutter_image_converter` extension methods instead of handwritten image
codec, byte-conversion, or widget-construction glue. The package is Flutter-only
because its public API exposes `dart:ui` and Flutter widget types.

## Rules

- Import `package:flutter_image_converter/flutter_image_converter.dart` in the
  Dart file where conversions are performed.
- Import `package:flutter/widgets.dart` or another Flutter UI library when the
  example also uses `AssetImage`, `ImageProvider`, or widget types.
- Await asynchronous getters. Use synchronous getters only where the API
  explicitly provides a `Sync` variant or the widget already carries its image
  provider.
- Use `pngUint8List` when encoded PNG bytes are required. On `image.Image`,
  `uint8List` exposes the package image's inner storage format and is not a PNG
  encoding operation.
- Use `bmpUint8List` only when BMP output is actually required.
- Treat `List<int>` input as byte input that is first materialized as
  `Uint8List`; `Uint8List` input is used directly.
- Do not assume SVG or `IconData` conversion support; those inputs are not
  supported by this package.
- Do not add manual `instantiateImageCodec`, `findDecoderForData`, or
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

Widget buildImage(Uint8List bytes) => bytes.widgetImageSync;
```

### Convert package `image.Image` to PNG bytes

```dart
import 'dart:typed_data';

import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:image/image.dart' as image;

Future<Uint8List> encodePng(image.Image decoded) => decoded.pngUint8List;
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
- `uiImage`: convert to Flutter's `ui.Image`; codec creation is asynchronous.
- `widgetImage` / `widgetImageSync`: convert to `widget.Image`.
- `imageProvider` / `imageProviderSync`: convert to `ImageProvider` where the
  source type supports those members.
- `uint8List`: obtain the default byte representation for the source type.
- `pngUint8List` / `pngUint8ListSync`: obtain or convert to PNG-encoded bytes.
- `bmpUint8List` / `bmpUint8ListSync`: obtain or convert to BMP-encoded bytes.

The README conversion matrix is the authoritative reference for which of these
members exists on each source type. Do not infer a synchronous variant when the
matrix does not list one.

## Verification

After changing conversion code in an application or in this package, run:

```sh
flutter analyze --fatal-infos --fatal-warnings
flutter test
```
