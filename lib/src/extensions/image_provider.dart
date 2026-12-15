part of '../../flutter_image_converter.dart';

extension ImageConverterOnImageProviderExt on widget.ImageProvider {
  /// Constructs an [image.Image] from [widget.ImageProvider].
  Future<image.Image> get imageImage async => (await uiImage).imageImage;

  /// Constructs an [ui.Image] from [widget.ImageProvider].
  Future<ui.Image> get uiImage async {
    final completer = Completer<ui.Image>();
    final stream = resolve(const widget.ImageConfiguration());
    late final widget.ImageStreamListener listener;
    var detached = false;

    void detachListener() {
      if (detached) {
        return;
      }
      detached = true;
      stream.removeListener(listener);
    }

    listener = widget.ImageStreamListener(
      (widget.ImageInfo info, bool _) {
        if (!completer.isCompleted) {
          completer.complete(info.image);
        }
        detachListener();
      },
      onError: (Object error, StackTrace? stackTrace) {
        if (!completer.isCompleted) {
          completer.completeError(error, stackTrace);
        }
        detachListener();
      },
    );
    stream.addListener(listener);

    return completer.future;
  }

  Future<widget.Image> get widgetImage async => widget.Image(image: this);

  /// A sync variant.
  widget.Image get widgetImageSync => widget.Image(image: this);

  /// Use PNG format.
  Future<Uint8List> get uint8List async =>
      (await pngByteData).buffer.asUint8List();

  /// Converts [uint8List] to BMP format if needed.
  Future<Uint8List> get bmpUint8List async => (await uint8List).bmpUint8List;

  /// Converts [uint8List] to PNG format if needed.
  /// Alias for [uint8List].
  Future<Uint8List> get pngUint8List async => uint8List;

  /// Use PNG format.
  Future<ByteData> get pngByteData async => (await uiImage).pngByteData;
}
