# Conversion reference

This document is the member-level conversion reference for `flutter_image_converter`. The README compact matrix is the direction-level overview; generated API documentation remains the authority for exact type signatures.

## Member matrix

| Source type | Target representation | Asynchronous API | Synchronous API | Notes |
| --- | --- | --- | --- | --- |
| `image.Image` | `image.Image` | none | none | Identity; no conversion member. |
| `image.Image` | `ui.Image` | `uiImage` | none | Encodes PNG bytes, then uses Flutter's image codec. |
| `image.Image` | `widget.Image` | `widgetImage` | `widgetImageSync` | Routes through PNG bytes. |
| `image.Image` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Routes through PNG bytes and produces `MemoryImage`. |
| `image.Image` | `RawRgbaImage` | `rawRgbaImage` | `rawRgbaImageSync` | Converts pixels to explicit tightly packed 8-bit RGBA without an encoded-file round trip. |
| `image.Image` | internal storage bytes | `uint8List` | `uint8ListSync` | Uses the `image` package's internal storage format; this is neither an encoded file nor a portable raw pixel contract. |
| `image.Image` | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Encodes through the `image` package. |
| `image.Image` | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Encodes through the `image` package. |
| `ui.Image` | `image.Image` | `imageImage` | none | Encodes PNG through Flutter, then decodes through the `image` package. |
| `ui.Image` | `ui.Image` | none | none | Identity; no conversion member. |
| `ui.Image` | `widget.Image` | `widgetImage` | none | Routes through PNG bytes. |
| `ui.Image` | `ImageProvider` | `imageProvider` | none | Routes through PNG bytes and produces `MemoryImage`. |
| `ui.Image` | `RawRgbaImage` | `rawRgbaImage` | none | Uses `ImageByteFormat.rawRgba` and preserves dimensions and tightly packed RGBA bytes. |
| `ui.Image` | PNG bytes | `uint8List`, `pngUint8List` | none | `uint8List` is PNG-encoded for this source type. |
| `ui.Image` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `widget.Image` | `image.Image` | `imageImage` | none | Reads the widget's image provider. |
| `widget.Image` | `ui.Image` | `uiImage` | none | Reads the widget's image provider. |
| `widget.Image` | `widget.Image` | none | none | Identity; no conversion member. |
| `widget.Image` | `ImageProvider` | none | `imageProvider` | Synchronous because the widget already carries its provider. |
| `widget.Image` | `RawRgbaImage` | `rawRgbaImage` | none | Resolves the provider, then reads raw RGBA pixels. |
| `widget.Image` | PNG bytes | `uint8List`, `pngUint8List` | none | PNG is the default byte representation. |
| `widget.Image` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `ImageProvider` | `image.Image` | `imageImage` | none | Resolves the provider, then decodes PNG bytes through the `image` package. |
| `ImageProvider` | `ui.Image` | `uiImage` | none | Resolves the provider through Flutter's image pipeline. |
| `ImageProvider` | `widget.Image` | `widgetImage` | `widgetImageSync` | Both variants construct a widget around the provider. |
| `ImageProvider` | `ImageProvider` | none | none | Identity; no conversion member. |
| `ImageProvider` | `RawRgbaImage` | `rawRgbaImage` | none | Resolves the provider, then reads raw RGBA pixels. |
| `ImageProvider` | PNG bytes | `uint8List`, `pngUint8List` | none | PNG is the default byte representation. |
| `ImageProvider` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `Uint8List` encoded input | `image.Image` | `imageImage` | `imageImageSync` | Uses the decoder detected by the `image` package. |
| `Uint8List` encoded input | `ui.Image` | `uiImage` | none | Normalizes input to PNG when required, then uses Flutter's image codec. |
| `Uint8List` encoded input | `widget.Image` | `widgetImage` | `widgetImageSync` | Routes through a `MemoryImage` with PNG bytes. |
| `Uint8List` encoded input | `ImageProvider` | `imageProvider` | `imageProviderSync` | Produces `MemoryImage` with PNG bytes. |
| `Uint8List` encoded input | `Uint8List` | none | none | Identity; no conversion member. |
| `Uint8List` encoded input | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Returns input already detected as PNG; otherwise decodes and re-encodes. |
| `Uint8List` encoded input | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Returns input already detected as BMP; otherwise decodes and re-encodes. |
| `Uint8List` raw RGBA input | `RawRgbaImage` | none | `asRawRgbaImage(width: ..., height: ...)` | Reinterprets bytes as raw pixels; dimensions are mandatory and no encoded-format detection occurs. |
| `List<int>` encoded input | `image.Image` | `imageImage` | `imageImageSync` | Materializes `Uint8List`, normalizes to PNG when required, then decodes. |
| `List<int>` encoded input | `ui.Image` | `uiImage` | none | Materializes bytes, normalizes to PNG when required, then uses Flutter's image codec. |
| `List<int>` encoded input | `widget.Image` | `widgetImage` | `widgetImageSync` | Materializes bytes and routes through a `MemoryImage` with PNG bytes. |
| `List<int>` encoded input | `ImageProvider` | `imageProvider` | `imageProviderSync` | Materializes bytes and produces `MemoryImage` with PNG bytes. |
| `List<int>` encoded input | raw bytes | `uint8List` | `uint8ListSync` | Materializes the list as `Uint8List`; this is not an encoding operation. |
| `List<int>` encoded input | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Materializes bytes, returns input already detected as PNG, or decodes and re-encodes. |
| `List<int>` encoded input | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Materializes bytes, returns input already detected as BMP, or decodes and re-encodes. |
| `List<int>` raw RGBA input | `RawRgbaImage` | none | `asRawRgbaImage(width: ..., height: ...)` | Reinterprets bytes as raw pixels; dimensions are mandatory and no encoded-format detection occurs. |
| `RawRgbaImage` | `image.Image` | `imageImage` | `imageImageSync` | Constructs an `image.Image` directly from RGBA pixels. |
| `RawRgbaImage` | `ui.Image` | `uiImage` | none | Uses `decodeImageFromPixels` with `PixelFormat.rgba8888`. |
| `RawRgbaImage` | `widget.Image` | `widgetImage` | `widgetImageSync` | Encodes PNG bytes for `MemoryImage`. |
| `RawRgbaImage` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Encodes PNG bytes and produces `MemoryImage`. |
| `RawRgbaImage` | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Encodes through the `image` package. |
| `RawRgbaImage` | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Encodes through the `image` package. |
| `IconData` | `ui.Image` | `uiImage(...)` | none | Rasterizes the icon font glyph. Size, color, text direction, font variations, shadows, weight, and blend mode are explicit parameters because no widget context is available. |
| `IconData` | `image.Image` | `imageImage(...)` | none | Rasterizes the icon and converts through the `ui.Image` route. |
| `IconData` | `RawRgbaImage` | `rawRgbaImage(...)` | none | Rasterizes the icon and reads raw RGBA pixels. |
| `IconData` | PNG bytes | `pngUint8List(...)` | none | Rasterizes the icon and encodes PNG bytes. |

PNG byte-buffer helpers are also exposed: `pngByteData` on `ui.Image`, `widget.Image`, and `ImageProvider`; `pngByteBuffer` on `ui.Image`. They are asynchronous PNG representation accessors rather than independent image-type conversions.

## Raw RGBA contract

`RawRgbaImage` is the package's explicit uncompressed pixel representation. Its contract is narrow by design:

- pixels are tightly packed in row-major order;
- every pixel is exactly four bytes: red, green, blue, alpha;
- every channel is 8 bits;
- `rowStride` is always `width * 4`; there is no row padding;
- the constructor requires positive dimensions and exactly `width * height * 4` bytes;
- the constructor copies the caller's input, and the public `bytes` getter returns a copy, so later mutation of either buffer cannot corrupt the object.

Use `asRawRgbaImage(width: ..., height: ...)` when a `Uint8List` or `List<int>` already contains raw RGBA pixels. Use `imageImageSync`, `uiImage`, and the other encoded-byte conversions when the bytes contain PNG, JPEG, BMP, WebP, or another encoded image format. The type `Uint8List` cannot carry that distinction by itself; the chosen member name is the contract.

`image.Image.uint8List` and `image.Image.uint8ListSync` continue to expose the `image` package's internal storage format for compatibility. Prefer `rawRgbaImage` when pixel bytes will cross an API boundary, be stored, or be consumed by another library.

## Icon rasterization contract

`IconData` is not an encoded image format. The package rasterizes an icon font glyph through Flutter's text layout and canvas pipeline. Because there is no widget context, the conversion cannot inherit an `IconTheme`, `Directionality`, text scaler, opacity, or platform brightness. The explicit parameters are therefore part of the result:

- `size` is the font size and output edge length in logical pixels, rounded up to integer output dimensions;
- the default color is opaque black;
- the default text direction is left-to-right;
- icons whose `matchTextDirection` is true are mirrored for right-to-left output;
- font variation, font weight, shadows, and blend mode parameters mirror the corresponding Flutter icon rendering inputs where the icon font supports them.

The returned `ui.Image` is a native-backed resource owned by the caller.

## SVG boundary

SVG is vector markup, not an encoded bitmap format. This package does not parse or rasterize SVG text/bytes and does not depend on `flutter_svg` or `vector_graphics`. Use one of those packages to parse and render SVG, then convert the resulting raster image with this package if needed. This keeps the converter focused on bitmap representations and avoids hiding a large vector-rendering dependency behind a byte-conversion API.

## Static type dispatch

Dart extension resolution uses the receiver's static type. `Uint8List` implements `List<int>`, but a `Uint8List` referenced through a variable statically typed as `List<int>` uses the `List<int>` extension route. That route materializes a new `Uint8List` before conversion and can add avoidable copying or normalization work. Use a statically typed `Uint8List` when the direct byte implementation is intended.

## Conversion routes and performance

Several conversions use PNG as an interchange format:

- `image.Image` to `ui.Image` encodes PNG through the `image` package before Flutter codec decoding.
- `ui.Image` to `image.Image` encodes PNG through Flutter before decoding through the `image` package.
- encoded `Uint8List` to `ui.Image` first normalizes the input to PNG when required. Non-PNG input can therefore be decoded and re-encoded before Flutter decoding.
- `RawRgbaImage` to widget/provider representations uses PNG because widgets and providers require encoded or codec-backed image input.

Use the `RawRgbaImage` route when pixel-level fidelity or avoiding an encoded-file round trip matters. It is not automatically faster for large images: conversion and pixel copying still happen on the calling isolate.

Asynchronous conversion does not imply background-isolate execution. Some asynchronous getters perform synchronous encoding, decoding, rasterization, or pixel copying as part of the conversion. Large images can block the UI isolate and increase memory consumption. Move large image work to a background isolate at the application level when needed.

## Errors and resource ownership

Decoder detection, decoding, encoding, rasterization, and pixel conversion failures can throw. Undetectable or undecodable encoded input bytes throw `FormatException`. Invalid raw dimensions or byte lengths throw `ArgumentError`. For `ImageProvider` input, resolution is delegated to Flutter's asynchronous image pipeline and provider/codec failures complete the conversion future as an error; the current API provides no timeout or cancellation control. Use application-level error handling and timeouts for remote, user-controlled, or otherwise untrusted image sources.

A `ui.Image` is a native-backed resource. Dispose images you own when they are no longer needed. Do not dispose an image that is still used by a widget, painter, cache, or another owner. Ownership should be explicit in application code that stores, transfers, or caches converted images.
