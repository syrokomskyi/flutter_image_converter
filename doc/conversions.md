# Conversion reference

This document is the member-level conversion reference for `flutter_image_converter`. The README compact matrix is the direction-level overview; generated API documentation remains the authority for exact type signatures.

## Member matrix

| Source type | Target representation | Asynchronous API | Synchronous API | Notes |
| --- | --- | --- | --- | --- |
| `image.Image` | `image.Image` | none | none | Identity; no conversion member. |
| `image.Image` | `ui.Image` | `uiImage` | none | Encodes PNG bytes, then uses Flutter's image codec. |
| `image.Image` | `widget.Image` | `widgetImage` | `widgetImageSync` | Routes through PNG bytes. |
| `image.Image` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Routes through PNG bytes and produces `MemoryImage`. |
| `image.Image` | raw bytes | `uint8List` | `uint8ListSync` | Uses the `image` package's internal storage format; this is not an encoded image file. |
| `image.Image` | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Encodes through the `image` package. |
| `image.Image` | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Encodes through the `image` package. |
| `ui.Image` | `image.Image` | `imageImage` | none | Encodes PNG through Flutter, then decodes through the `image` package. |
| `ui.Image` | `ui.Image` | none | none | Identity; no conversion member. |
| `ui.Image` | `widget.Image` | `widgetImage` | none | Routes through PNG bytes. |
| `ui.Image` | `ImageProvider` | `imageProvider` | none | Routes through PNG bytes and produces `MemoryImage`. |
| `ui.Image` | PNG bytes | `uint8List`, `pngUint8List` | none | `uint8List` is PNG-encoded for this source type. |
| `ui.Image` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `widget.Image` | `image.Image` | `imageImage` | none | Reads the widget's image provider. |
| `widget.Image` | `ui.Image` | `uiImage` | none | Reads the widget's image provider. |
| `widget.Image` | `widget.Image` | none | none | Identity; no conversion member. |
| `widget.Image` | `ImageProvider` | none | `imageProvider` | Synchronous because the widget already carries its provider. |
| `widget.Image` | PNG bytes | `uint8List`, `pngUint8List` | none | PNG is the default byte representation. |
| `widget.Image` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `ImageProvider` | `image.Image` | `imageImage` | none | Resolves the provider, then decodes PNG bytes through the `image` package. |
| `ImageProvider` | `ui.Image` | `uiImage` | none | Resolves the provider through Flutter's image pipeline. |
| `ImageProvider` | `widget.Image` | `widgetImage` | `widgetImageSync` | Both variants construct a widget around the provider. |
| `ImageProvider` | `ImageProvider` | none | none | Identity; no conversion member. |
| `ImageProvider` | PNG bytes | `uint8List`, `pngUint8List` | none | PNG is the default byte representation. |
| `ImageProvider` | BMP bytes | `bmpUint8List` | none | Re-encodes through the `image` package. |
| `Uint8List` | `image.Image` | `imageImage` | `imageImageSync` | Uses the decoder detected by the `image` package. |
| `Uint8List` | `ui.Image` | `uiImage` | none | Normalizes input to PNG when required, then uses Flutter's image codec. |
| `Uint8List` | `widget.Image` | `widgetImage` | `widgetImageSync` | Routes through a `MemoryImage` with PNG bytes. |
| `Uint8List` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Produces `MemoryImage` with PNG bytes. |
| `Uint8List` | `Uint8List` | none | none | Identity; no conversion member. |
| `Uint8List` | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Returns input already detected as PNG; otherwise decodes and re-encodes. |
| `Uint8List` | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Returns input already detected as BMP; otherwise decodes and re-encodes. |
| `List<int>` | `image.Image` | `imageImage` | `imageImageSync` | Materializes `Uint8List`, normalizes to PNG when required, then decodes. |
| `List<int>` | `ui.Image` | `uiImage` | none | Materializes bytes, normalizes to PNG when required, then uses Flutter's image codec. |
| `List<int>` | `widget.Image` | `widgetImage` | `widgetImageSync` | Materializes bytes and routes through a `MemoryImage` with PNG bytes. |
| `List<int>` | `ImageProvider` | `imageProvider` | `imageProviderSync` | Materializes bytes and produces `MemoryImage` with PNG bytes. |
| `List<int>` | raw bytes | `uint8List` | `uint8ListSync` | Materializes the list as `Uint8List`; this is not an encoding operation. |
| `List<int>` | PNG bytes | `pngUint8List` | `pngUint8ListSync` | Materializes bytes, returns input already detected as PNG, or decodes and re-encodes. |
| `List<int>` | BMP bytes | `bmpUint8List` | `bmpUint8ListSync` | Materializes bytes, returns input already detected as BMP, or decodes and re-encodes. |

PNG byte-buffer helpers are also exposed: `pngByteData` on `ui.Image`, `widget.Image`, and `ImageProvider`; `pngByteBuffer` on `ui.Image`. They are asynchronous PNG representation accessors rather than independent image-type conversions.

## Byte contracts

Encoded bytes and raw pixel bytes are different contracts even when both are represented as `Uint8List`.

- `image.Image.uint8List` and `image.Image.uint8ListSync` expose the `image` package's internal storage format. They do not produce PNG or BMP file bytes.
- `pngUint8List` and `pngUint8ListSync` produce PNG-encoded bytes.
- `bmpUint8List` and `bmpUint8ListSync` produce BMP-encoded bytes.
- Byte-input conversions such as `Uint8List.imageImage` and `Uint8List.uiImage` expect encoded image bytes. PNG input passes through directly; other formats must be decodable by the `image` package before Flutter codec normalization.
- Do not feed raw pixel bytes obtained through `image.Image.uint8List` back into encoded-byte conversion inputs unless you first encode them into a real image format.

## Static type dispatch

Dart extension resolution uses the receiver's static type. `Uint8List` implements `List<int>`, but a `Uint8List` referenced through a variable statically typed as `List<int>` uses the `List<int>` extension route. That route materializes a new `Uint8List` before conversion and can add avoidable copying or normalization work. Use a statically typed `Uint8List` when the direct byte implementation is intended.

## Conversion routes and performance

Several conversions use PNG as an interchange format:

- `image.Image` to `ui.Image` encodes PNG through the `image` package before Flutter codec decoding.
- `ui.Image` to `image.Image` encodes PNG through Flutter before decoding through the `image` package.
- `Uint8List` to `ui.Image` first normalizes the input to PNG when required. Non-PNG input can therefore be decoded and re-encoded before Flutter decoding.

Asynchronous conversion does not imply background-isolate execution. Some asynchronous getters perform synchronous encoding or decoding work as part of the conversion. Encoding or decoding large images can block the UI isolate and increase memory consumption. Move large image work to a background isolate at the application level when needed.

## Errors and resource ownership

Decoder detection, decoding, and encoding failures can throw. Undetectable or undecodable input bytes throw `FormatException`. For `ImageProvider` input, resolution is delegated to Flutter's asynchronous image pipeline and provider/codec failures complete the conversion future as an error; the current API provides no timeout or cancellation control. Use application-level error handling and timeouts for remote, user-controlled, or otherwise untrusted image sources.

A `ui.Image` is a native-backed resource. Dispose images you own when they are no longer needed. Do not dispose an image that is still used by a widget, painter, cache, or another owner. Ownership should be explicit in application code that stores, transfers, or caches converted images.
