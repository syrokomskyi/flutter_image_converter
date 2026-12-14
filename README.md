[warpgogol®](https://warpgogol.com) · open engineering

Convert images between `image.Image`, `ui.Image`, `widget.Image`, `ImageProvider`, and `Uint8List` with extension methods.
Requires Flutter; it is not a pure Dart package.

[![Pub version](https://img.shields.io/pub/v/flutter_image_converter.svg)](https://pub.dev/packages/flutter_image_converter)
[![CI](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml/badge.svg)](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml)
[![Pub points](https://img.shields.io/pub/points/flutter_image_converter)](https://pub.dev/packages/flutter_image_converter/score)

[pub.dev](https://pub.dev/packages/flutter_image_converter) | [API reference](https://pub.dev/documentation/flutter_image_converter/latest/) | [Repository](https://github.com/syrokomskyi/flutter_image_converter) | [License](https://github.com/syrokomskyi/flutter_image_converter/blob/master/LICENSE)

## Quick start

### AI-agent-assisted use

Copy one of these prompts into your coding agent. Each prompt is a single line in the source; the page wraps it visually, and copying still yields the complete prompt.

**Integrate the package into your project:**

> Add the Flutter package `flutter_image_converter` to this project. Use `package:flutter_image_converter/flutter_image_converter.dart` and the package's extension methods instead of handwritten conversion glue. Create a minimal working example and make any required `pubspec.yaml` or asset changes.

**Convert an image asset and display it in a Flutter app:**

> Convert an existing image asset to a `ui.Image` with `flutter_image_converter` and display it in a Flutter app. Load the asset as an `AssetImage`, await `.uiImage`, render the result, and make any required asset declarations.

### Deterministic setup

Install the package:

```sh
flutter pub add flutter_image_converter
```

Import the Flutter widget types and the package:

```dart
import 'package:flutter/widgets.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';
```

Declare an image asset in `pubspec.yaml`, then convert it through extension methods:

```dart
final provider = AssetImage('assets/example.webp');
final uiImage = await provider.uiImage;
final widgetImage = provider.widgetImageSync;
```

## Conversion map

[![Conversion map for flutter_image_converter](https://raw.githubusercontent.com/syrokomskyi/flutter_image_converter/master/images/conversion-map.webp)](https://github.com/syrokomskyi/flutter_image_converter/blob/master/images/conversion-map.svg)

The diagram is an orientation aid. The matrix below is the authoritative conversion reference. The editable SVG source is [images/conversion-map.svg](https://github.com/syrokomskyi/flutter_image_converter/blob/master/images/conversion-map.svg).

| Source type | Target type | Asynchronous API | Synchronous API | Notes |
| --- | --- | --- | --- | --- |
| `image.Image` | `image.Image` | none | none | Identity; no conversion member. |
| `image.Image` | `ui.Image` | `uiImage` | none | Flutter codec creation is asynchronous. |
| `image.Image` | `widget.Image` | `widgetImage` | `widgetImageSync` | Sync variant routes through PNG bytes. |
| `image.Image` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Sync variant routes through PNG bytes. |
| `image.Image` | `Uint8List` | `uint8List`, `pngUint8List`, `bmpUint8List` | `uint8ListSync`, `pngUint8ListSync`, `bmpUint8ListSync` | `uint8List` uses the inner `image.Image` storage format; PNG and BMP variants encode bytes. |
| `ui.Image` | `image.Image` | `imageImage` | none | Decodes PNG bytes through the `image` package. |
| `ui.Image` | `ui.Image` | none | none | Identity; no conversion member. |
| `ui.Image` | `widget.Image` | `widgetImage` | none | Routes through PNG bytes. |
| `ui.Image` | `ImageProvider` | `imageProvider` | none | Routes through PNG bytes. |
| `ui.Image` | `Uint8List` | `uint8List`, `pngUint8List`, `bmpUint8List` | none | `uint8List` and `pngUint8List` are PNG-encoded bytes; BMP re-encodes. |
| `widget.Image` | `image.Image` | `imageImage` | none | Reads the widget's image provider. |
| `widget.Image` | `ui.Image` | `uiImage` | none | Reads the widget's image provider. |
| `widget.Image` | `widget.Image` | none | none | Identity; no conversion member. |
| `widget.Image` | `ImageProvider` | none | `imageProvider` | Synchronous because the widget already carries its provider. |
| `widget.Image` | `Uint8List` | `uint8List`, `pngUint8List`, `bmpUint8List` | none | PNG is the default byte representation. |
| `ImageProvider` | `image.Image` | `imageImage` | none | Resolves the provider and decodes PNG bytes. |
| `ImageProvider` | `ui.Image` | `uiImage` | none | Resolves the provider through Flutter's image pipeline. |
| `ImageProvider` | `widget.Image` | `widgetImage` | `widgetImageSync` | Both variants construct a widget around the provider. |
| `ImageProvider` | `ImageProvider` | none | none | Identity; no conversion member. |
| `ImageProvider` | `Uint8List` | `uint8List`, `pngUint8List`, `bmpUint8List` | none | PNG is the default byte representation. |
| `Uint8List` | `image.Image` | `imageImage` | `imageImageSync` | Uses the decoder detected by the `image` package. |
| `Uint8List` | `ui.Image` | `uiImage` | none | Uses Flutter's asynchronous image codec. |
| `Uint8List` | `widget.Image` | `widgetImage` | `widgetImageSync` | Sync variant uses `MemoryImage`. |
| `Uint8List` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Produces `MemoryImage` with PNG bytes. |
| `Uint8List` | `Uint8List` | `pngUint8List`, `bmpUint8List` | `pngUint8ListSync`, `bmpUint8ListSync` | Identity for existing bytes; PNG and BMP variants convert the encoded format when needed. |
| `List<int>` | `image.Image` | `imageImage` | `imageImageSync` | Materializes `Uint8List` before decoding. |
| `List<int>` | `ui.Image` | `uiImage` | none | Uses Flutter's asynchronous image codec after materializing bytes. |
| `List<int>` | `widget.Image` | `widgetImage` | `widgetImageSync` | Sync variant materializes bytes and uses `MemoryImage`. |
| `List<int>` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Produces `MemoryImage` with PNG bytes. |
| `List<int>` | `Uint8List` | `uint8List`, `pngUint8List`, `bmpUint8List` | `uint8ListSync`, `pngUint8ListSync`, `bmpUint8ListSync` | `uint8List` materializes raw bytes; PNG and BMP variants convert the encoded format when needed. |

PNG byte-buffer helpers are also exposed: `pngByteData` on `ui.Image`, `widget.Image`, and `ImageProvider`; `pngByteBuffer` on `ui.Image`. They are asynchronous PNG representation accessors rather than independent image-type conversions.

`Uint8List` implements `List<int>`, so byte-oriented results can be consumed through either type. The distinction matters on input: a plain `List<int>` is first materialized as `Uint8List`, while `Uint8List` input is used directly.

## Usage

The examples assume the imports:

```dart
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

Use the conversion matrix for the complete API surface. Generated API documentation gives member-level signatures.

## Platform notes and limitations

The package is Flutter-only because its API exposes `dart:ui` and Flutter widget types. It has no pure-Dart entrypoint.

Encoded format detection is delegated to the `image` package and Flutter image codecs. The supported input formats therefore depend on those decoders. SVG and `IconData` are not supported conversion inputs.

Several directions are asynchronous because Flutter codec creation and image decoding are asynchronous. Synchronous variants exist only where the matrix lists them.

## Verification

CI runs on Flutter stable across Ubuntu, macOS, and Windows. The workflow checks formatting, runs static analysis, executes unit tests, and validates the package skill with `skills_lint`.

See [Flutter CI](https://github.com/syrokomskyi/flutter_image_converter/actions/workflows/flutter-ci.yml) and the [test suite](https://github.com/syrokomskyi/flutter_image_converter/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/flutter_image_converter/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/flutter_image_converter/issues) for bug reports and feature proposals.

## Acknowledgements

- [C Davis (`faithoflifedev`)](https://github.com/faithoflifedev) - web platform support in [PR #1](https://github.com/syrokomskyi/flutter_image_converter/pull/1).

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/flutter_image_converter/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

[![fresher](https://img.shields.io/badge/maintained%20using-fresher-darkgreen.svg?style=for-the-badge)](https://github.com/syrokomskyi/fresher "Keeps Projects Up to Date")

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) · open engineering
