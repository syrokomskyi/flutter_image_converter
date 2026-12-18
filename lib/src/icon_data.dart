part of '../flutter_image_converter.dart';

extension ImageConverterOnIconDataExt on widget.IconData {
  /// Rasterizes this icon into a square [ui.Image].
  ///
  /// Because no widget context is available, the default color is opaque black
  /// and [size] is both the font size and output edge length in pixels. The
  /// output dimensions are rounded up when [size] is fractional.
  Future<ui.Image> uiImage({
    double size = 24,
    ui.Color color = const ui.Color(0xFF000000),
    ui.TextDirection textDirection = ui.TextDirection.ltr,
    double? fill,
    double? weight,
    double? grade,
    double? opticalSize,
    List<ui.Shadow>? shadows,
    ui.FontWeight? fontWeight,
    ui.BlendMode? blendMode,
  }) async {
    if (!size.isFinite || size <= 0) {
      throw ArgumentError.value(
          size, 'size', 'Must be a positive finite value.');
    }

    ui.Color? iconColor = color;
    ui.Paint? foreground;
    if (blendMode != null) {
      foreground = ui.Paint()
        ..blendMode = blendMode
        ..color = color;
      iconColor = null;
    }

    final painter = widget.TextPainter(
      textDirection: textDirection,
      text: widget.TextSpan(
        text: String.fromCharCode(codePoint),
        style: widget.TextStyle(
          fontVariations: <ui.FontVariation>[
            if (fill != null) ui.FontVariation('FILL', fill),
            if (weight != null) ui.FontVariation('wght', weight),
            if (grade != null) ui.FontVariation('GRAD', grade),
            if (opticalSize != null) ui.FontVariation('opsz', opticalSize),
          ],
          inherit: false,
          color: iconColor,
          fontSize: size,
          fontFamily: fontFamily,
          fontWeight: fontWeight,
          package: fontPackage,
          fontFamilyFallback: fontFamilyFallback,
          shadows: shadows,
          height: 1.0,
          leadingDistribution: widget.TextLeadingDistribution.even,
          foreground: foreground,
        ),
      ),
    )..layout(maxWidth: size);

    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder);
    if (matchTextDirection && textDirection == ui.TextDirection.rtl) {
      canvas
        ..translate(size / 2, size / 2)
        ..scale(-1.0, 1.0)
        ..translate(-size / 2, -size / 2);
    }
    painter.paint(
      canvas,
      ui.Offset((size - painter.width) / 2, (size - painter.height) / 2),
    );

    final picture = recorder.endRecording();
    final dimension = size.ceil();
    try {
      return await picture.toImage(dimension, dimension);
    } finally {
      painter.dispose();
      picture.dispose();
    }
  }

  /// Rasterizes this icon and converts it to an [image.Image].
  Future<image.Image> imageImage({
    double size = 24,
    ui.Color color = const ui.Color(0xFF000000),
    ui.TextDirection textDirection = ui.TextDirection.ltr,
    double? fill,
    double? weight,
    double? grade,
    double? opticalSize,
    List<ui.Shadow>? shadows,
    ui.FontWeight? fontWeight,
    ui.BlendMode? blendMode,
  }) async =>
      (await uiImage(
        size: size,
        color: color,
        textDirection: textDirection,
        fill: fill,
        weight: weight,
        grade: grade,
        opticalSize: opticalSize,
        shadows: shadows,
        fontWeight: fontWeight,
        blendMode: blendMode,
      ))
          .imageImage;

  /// Rasterizes this icon and converts it to explicit RGBA pixels.
  Future<RawRgbaImage> rawRgbaImage({
    double size = 24,
    ui.Color color = const ui.Color(0xFF000000),
    ui.TextDirection textDirection = ui.TextDirection.ltr,
    double? fill,
    double? weight,
    double? grade,
    double? opticalSize,
    List<ui.Shadow>? shadows,
    ui.FontWeight? fontWeight,
    ui.BlendMode? blendMode,
  }) async =>
      (await uiImage(
        size: size,
        color: color,
        textDirection: textDirection,
        fill: fill,
        weight: weight,
        grade: grade,
        opticalSize: opticalSize,
        shadows: shadows,
        fontWeight: fontWeight,
        blendMode: blendMode,
      ))
          .rawRgbaImage;

  /// Rasterizes this icon and encodes it as PNG bytes.
  Future<Uint8List> pngUint8List({
    double size = 24,
    ui.Color color = const ui.Color(0xFF000000),
    ui.TextDirection textDirection = ui.TextDirection.ltr,
    double? fill,
    double? weight,
    double? grade,
    double? opticalSize,
    List<ui.Shadow>? shadows,
    ui.FontWeight? fontWeight,
    ui.BlendMode? blendMode,
  }) async =>
      (await uiImage(
        size: size,
        color: color,
        textDirection: textDirection,
        fill: fill,
        weight: weight,
        grade: grade,
        opticalSize: opticalSize,
        shadows: shadows,
        fontWeight: fontWeight,
        blendMode: blendMode,
      ))
          .pngUint8List;
}
