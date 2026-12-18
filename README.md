[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/flutter_image_converter/master/images/warpgogol-mark.png) open engineering

One image. Multiple representations.

Convert images between `image.Image`, `ui.Image`, `widget.Image`, `ImageProvider`, `IconData`, explicit raw RGBA pixels, and encoded bytes with extension methods.
Requires Flutter; it is not a pure Dart package.

API fingerprint:

```dart
final provider = AssetImage('assets/example.webp');

final uiImage = await provider.uiImage;
final rawPixels = await uiImage.rawRgbaImage;
final pngBytes = await provider.pngUint8List;
final widgetImage = provider.widgetImageSync;
```

[![Pub version](https://img.shields.io/pub/v/flutter_image_converter.svg)](https://pub.dev/packages/flutter_image_converter)
[![CI](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/flutter_image_converter)](https://pub.dev/packages/flutter_image_converter/score)

[pub.dev](https://pub.dev/packages/flutter_image_converter) | [API reference](https://pub.dev/documentation/flutter_image_converter/latest/) | [Repository](https://github.com/syrokomskyi/flutter_image_converter) | [License](https://github.com/syrokomskyi/flutter_image_converter/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add `flutter_image_converter` to this Flutter project.

Inspect the installed package version and public API. Replace equivalent handwritten image conversions where appropriate while preserving existing behavior. Handle conversion failures and image resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Convert and display an asset:**

```text
Convert an existing image asset to a `ui.Image` with `flutter_image_converter` and display it in a Flutter app.

Load the asset as an `AssetImage`, await `.uiImage`, render the result, and declare the asset in `pubspec.yaml`. Handle loading failures and image resource ownership. Add or update a minimal runnable example, then run static analysis and tests. Report the changed files and verification results.
```

The package ships [agent instructions](https://github.com/syrokomskyi/flutter_image_converter/blob/master/skills/flutter-image-converter-image-conversion/SKILL.md) with an API selection guide, byte contracts, and verification commands.

### Deterministic setup

Install the package:

```sh
flutter pub add flutter_image_converter
```

Import byte decoding, the Flutter widget types, and the package:

```dart
import 'dart:convert';
import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
```

Inside an asynchronous function, decode the embedded one-pixel PNG and convert it through the extension API:

```dart
final pngBytes = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJ'
  'AAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg==',
);
final uiImage = await pngBytes.uiImage;
```

The embedded PNG makes this smoke test reproducible without adding asset files. For a real asset, declare it in `pubspec.yaml`:

```yaml
flutter:
  assets:
    - assets/example.webp
```

Then convert the asset through the same extension API:

```dart
final provider = AssetImage('assets/example.webp');
final assetUiImage = await provider.uiImage;
```

A runnable application using bundled WebP assets is available in [example/](https://github.com/syrokomskyi/flutter_image_converter/tree/master/example). Its README gives the exact run commands.

## Conversion map

[![Conversion map for flutter_image_converter](https://raw.githubusercontent.com/syrokomskyi/flutter_image_converter/master/images/conversion-map.webp)](https://github.com/syrokomskyi/flutter_image_converter/blob/master/images/conversion-map.svg)

The diagram is an orientation aid. The compact matrix is the direction-level reference for the original bitmap representations; the [full conversion reference](https://github.com/syrokomskyi/flutter_image_converter/blob/master/doc/conversions.md) is the member-level authority. The editable SVG source is [images/conversion-map.svg](https://github.com/syrokomskyi/flutter_image_converter/blob/master/images/conversion-map.svg).

| From / To | `image.Image` | `ui.Image` | `widget.Image` | `ImageProvider` | encoded bytes |
| --- | --- | --- | --- | --- | --- |
| `image.Image` | — | A | A/S | A/S | A/S |
| `ui.Image` | A | — | A | A | A |
| `widget.Image` | A | A | — | S | A |
| `ImageProvider` | A | A | A/S | — | A |
| `Uint8List` | A/S | A | A/S | A/S | A/S |
| `List<int>` | A/S | A | A/S | A/S | A/S |

`A` means an asynchronous conversion member exists; `S` means a synchronous conversion member exists; `—` means identity or no conversion member. In the `widget.Image` row, `imageProvider` is synchronous because the widget already carries its provider.

`Encoded bytes` means PNG or BMP file bytes produced by `pngUint8List` or `bmpUint8List`; it does not mean raw pixel buffers. Byte-input rows assume encoded image bytes.

Additional explicit input and output contracts:

| Source | Direct targets | Contract |
| --- | --- | --- |
| `RawRgbaImage` | `image.Image`, `ui.Image`, `widget.Image`, `ImageProvider`, PNG/BMP bytes | Tightly packed row-major 8-bit red-green-blue-alpha pixels with validated dimensions. |
| raw RGBA `Uint8List` or `List<int>` | `RawRgbaImage` | `asRawRgbaImage(width: ..., height: ...)` reinterprets bytes without encoded-format detection. |
| `IconData` | `ui.Image`, `image.Image`, `RawRgbaImage`, PNG bytes | Rasterizes an icon font glyph with explicit size, color, direction, and font-rendering parameters. |

Every `image.Image`, `ui.Image`, `widget.Image`, and `ImageProvider` can also convert to `RawRgbaImage` through `rawRgbaImage` or `rawRgbaImageSync` where a synchronous route exists.

## Usage

The examples assume the imports:

```dart
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
import 'package:image/image.dart' as image;
```

### Asset image to `ui.Image`

```dart
final uiImage = await AssetImage('assets/example.webp').uiImage;
```

### Encoded bytes to a widget

```dart
final widgetImage = bytes.widgetImageSync;
```

### Package `image.Image` to PNG bytes

```dart
final pngBytes = await decodedImage.pngUint8List;
```

### `ui.Image` to an image provider

```dart
final provider = await uiImage.imageProvider;
```

### Widget image to PNG byte data

```dart
final byteData = await someImageWidget.pngByteData;
```

### Explicit raw RGBA pixels

```dart
final raw = await uiImage.rawRgbaImage;
print('${raw.width}x${raw.height}, ${raw.byteLength} bytes');

final restoredUiImage = await raw.uiImage;
```

Create a raw buffer directly when the bytes are already tightly packed red-green-blue-alpha pixels:

```dart
const width = 2;
const height = 2;
final bytes = Uint8List(width * height * 4);
final raw = bytes.asRawRgbaImage(width: width, height: height);
```

`asRawRgbaImage` does not decode PNG, JPEG, BMP, or any other file format. It only reinterprets existing pixel bytes and validates `width * height * 4` exactly.

### Rasterize `IconData`

```dart
const addIcon = IconData(0xE047, fontFamily: 'MaterialIcons');
final iconImage = await addIcon.uiImage(
  size: 48,
  color: const Color(0xFFF36000),
);
final iconPixels = await iconImage.rawRgbaImage;
```

Icon rendering has no widget context, so size, color, text direction, font variations, shadows, font weight, and blend mode are explicit parameters. The resulting `ui.Image` can use all existing conversion members.

Use the [full conversion reference](https://github.com/syrokomskyi/flutter_image_converter/blob/master/doc/conversions.md) for the complete API surface and byte contracts. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is Flutter-only because its API exposes `dart:ui` and Flutter widget types. It has no pure-Dart entrypoint.

Encoded format detection is delegated to the `image` package and Flutter image codecs. The supported encoded input formats therefore depend on those decoders. SVG is vector markup rather than an encoded bitmap and is intentionally outside the package boundary; parse and rasterize it with `flutter_svg` or `vector_graphics` before converting the resulting bitmap here.

Important contracts:

- Byte-input conversions expect encoded image bytes. `asRawRgbaImage(width: ..., height: ...)` is the explicit escape hatch for uncompressed red-green-blue-alpha pixel bytes and validates the exact length.
- `RawRgbaImage` means tightly packed row-major 8-bit RGBA pixels with no row padding. Its constructor copies input, and its public `bytes` getter returns a copy.
- `image.Image.uint8List` and `image.Image.uint8ListSync` expose the `image` package's internal storage format, not PNG or BMP file bytes and not the portable `RawRgbaImage` contract. Prefer `rawRgbaImage` when pixel bytes cross an API boundary.
- `IconData` conversion rasterizes a font glyph. It does not use an ambient `IconTheme`, `Directionality`, text scaler, opacity, or brightness because no widget context is available.
- `Uint8List` implements `List<int>`, but extension resolution is static. A `Uint8List` referenced through a `List<int>` variable uses the `List<int>` extension route.
- Encoded input bytes are normalized to PNG when required before Flutter codec decoding. Non-PNG input can therefore cost an additional decode and encode round trip.
- Asynchronous conversion does not imply background-isolate execution. Encoding, decoding, rasterizing, or copying large images can block the UI isolate and increase memory consumption.
- Decoder detection, decoding, and encoding failures can throw. Undetectable or undecodable input bytes throw `FormatException`; invalid raw dimensions or byte lengths throw `ArgumentError`. `ImageProvider` failures complete the conversion future as an error, but the current API provides no timeout or cancellation control; use application-level error handling and timeouts for remote or user-controlled sources.
- A `ui.Image` is a native-backed resource. Dispose images you own when they are no longer needed; do not dispose an image still used by a widget, painter, or cache.

## Verification

CI on the master branch runs on Flutter stable across Ubuntu, macOS, and Windows. On each host, the workflow checks formatting, runs static analysis, executes unit tests, and validates the package skill with `skills_lint`.

The workflow does not run Android, iOS, or web runtime tests; does not measure coverage; and does not test the lower Dart SDK bound or a minimum Flutter version.

See [Flutter CI](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/flutter_image_converter/tree/master/test). The live workflow runs are the evidence source; this README intentionally does not copy run timestamps or durations that can become stale.

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/flutter_image_converter/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/flutter_image_converter/issues) for bug reports and feature proposals.

## Acknowledgements

- [C Davis (`faithoflifedev`)](https://github.com/faithoflifedev) - web platform support in [PR #1](https://github.com/syrokomskyi/flutter_image_converter/pull/1).

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/flutter_image_converter/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/flutter_image_converter/master/images/warpgogol-mark.png) open engineering
