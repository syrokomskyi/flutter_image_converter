part of '../flutter_image_converter.dart';

/// An explicit uncompressed 8-bit RGBA pixel buffer.
///
/// The bytes are tightly packed in row-major order: red, green, blue, alpha
/// for every pixel, with no padding. The constructor copies the input so later
/// mutation of the caller's buffer cannot change this image.
final class RawRgbaImage {
  /// Creates a raw RGBA image from tightly packed pixel bytes.
  ///
  /// [bytes] must contain exactly `width * height * 4` bytes.
  RawRgbaImage({
    required this.width,
    required this.height,
    required List<int> bytes,
  }) : _bytes = Uint8List.fromList(bytes) {
    if (width <= 0) {
      throw ArgumentError.value(width, 'width', 'Must be positive.');
    }
    if (height <= 0) {
      throw ArgumentError.value(height, 'height', 'Must be positive.');
    }
    final expectedLength = width * height * bytesPerPixel;
    if (_bytes.length != expectedLength) {
      throw ArgumentError.value(
        _bytes.length,
        'bytes.length',
        'Must be exactly width * height * 4 ($expectedLength).',
      );
    }
  }

  /// Image width in pixels.
  final int width;

  /// Image height in pixels.
  final int height;

  /// Number of bytes in one encoded pixel.
  static const int bytesPerPixel = 4;

  final Uint8List _bytes;

  /// Tightly packed red-green-blue-alpha bytes in row-major order.
  ///
  /// The returned list is a copy of the owned buffer.
  Uint8List get bytes => Uint8List.fromList(_bytes);

  /// Bytes in one row. There is no row padding.
  int get rowStride => width * bytesPerPixel;

  /// Total byte length of the raw pixel buffer.
  int get byteLength => _bytes.length;
}

extension ImageConverterOnRawRgbaImageExt on RawRgbaImage {
  /// Constructs an [image.Image] without passing through an encoded format.
  image.Image get imageImageSync => image.Image.fromBytes(
        width: width,
        height: height,
        bytes: _bytes.buffer,
        numChannels: 4,
        order: image.ChannelOrder.rgba,
      );

  /// Constructs an [image.Image] without passing through an encoded format.
  Future<image.Image> get imageImage async => imageImageSync;

  /// Constructs a [ui.Image] directly from the RGBA pixel buffer.
  Future<ui.Image> get uiImage async {
    final completer = Completer<ui.Image>();
    ui.decodeImageFromPixels(_bytes, width, height, ui.PixelFormat.rgba8888, (
      decoded,
    ) {
      completer.complete(decoded);
    });
    return completer.future;
  }

  /// Encodes the pixels as PNG bytes.
  Future<Uint8List> get pngUint8List async => pngUint8ListSync;

  /// Encodes the pixels as PNG bytes.
  Uint8List get pngUint8ListSync => image.encodePng(imageImageSync);

  /// Encodes the pixels as BMP bytes.
  Future<Uint8List> get bmpUint8List async => bmpUint8ListSync;

  /// Encodes the pixels as BMP bytes.
  Uint8List get bmpUint8ListSync => image.encodeBmp(imageImageSync);

  /// Constructs a memory-backed image widget through PNG encoding.
  Future<widget.Image> get widgetImage async => widgetImageSync;

  /// Constructs a memory-backed image widget through PNG encoding.
  widget.Image get widgetImageSync => pngUint8ListSync.widgetImageSync;

  /// Constructs a memory-backed image provider through PNG encoding.
  Future<widget.ImageProvider> get imageProvider async => imageProviderSync;

  /// Constructs a memory-backed image provider through PNG encoding.
  widget.ImageProvider get imageProviderSync =>
      pngUint8ListSync.imageProviderSync;
}

extension ImageConverterRawRgbaOnImageImageExt on image.Image {
  /// Converts this image to explicit uncompressed 8-bit RGBA pixels.
  Future<RawRgbaImage> get rawRgbaImage async => rawRgbaImageSync;

  /// Converts this image to explicit uncompressed 8-bit RGBA pixels.
  ///
  /// High-dynamic-range and non-8-bit formats are normalized to 8-bit channels
  /// by the `image` package conversion rules. Missing alpha becomes opaque.
  RawRgbaImage get rawRgbaImageSync {
    final converted = convert(
      format: image.Format.uint8,
      numChannels: 4,
      noAnimation: true,
    );
    return RawRgbaImage(
      width: width,
      height: height,
      bytes: converted.getBytes(order: image.ChannelOrder.rgba),
    );
  }
}

extension ImageConverterRawRgbaOnUiImageExt on ui.Image {
  /// Converts this image to explicit uncompressed 8-bit RGBA pixels.
  Future<RawRgbaImage> get rawRgbaImage async {
    final data = await toByteData(format: ui.ImageByteFormat.rawRgba);
    if (data == null) {
      throw StateError('Cannot decode raw RGBA pixels from the UI image.');
    }

    return RawRgbaImage(
      width: width,
      height: height,
      bytes: data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
    );
  }
}

extension ImageConverterRawRgbaOnWidgetImageExt on widget.Image {
  /// Converts this image to explicit uncompressed 8-bit RGBA pixels.
  Future<RawRgbaImage> get rawRgbaImage async => (await uiImage).rawRgbaImage;
}

extension ImageConverterRawRgbaOnImageProviderExt on widget.ImageProvider {
  /// Converts this image to explicit uncompressed 8-bit RGBA pixels.
  Future<RawRgbaImage> get rawRgbaImage async => (await uiImage).rawRgbaImage;
}

extension ImageConverterRawRgbaOnUint8ListExt on Uint8List {
  /// Reinterprets these bytes as an explicit uncompressed RGBA pixel buffer.
  ///
  /// This is not an encoded-image decoder. Use [imageImageSync] for PNG, JPEG,
  /// BMP, and other encoded byte streams.
  RawRgbaImage asRawRgbaImage({required int width, required int height}) =>
      RawRgbaImage(width: width, height: height, bytes: this);
}

extension ImageConverterRawRgbaOnListIntExt on List<int> {
  /// Reinterprets these bytes as an explicit uncompressed RGBA pixel buffer.
  ///
  /// This is not an encoded-image decoder. Use [imageImageSync] for PNG, JPEG,
  /// BMP, and other encoded byte streams.
  RawRgbaImage asRawRgbaImage({required int width, required int height}) =>
      RawRgbaImage(width: width, height: height, bytes: this);
}
