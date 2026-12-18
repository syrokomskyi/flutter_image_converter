import 'dart:typed_data';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_image_converter/flutter_image_converter.dart';

void main() => runApp(const App());

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    home: Scaffold(
      appBar: appBar,
      body: SafeArea(
        child: SingleChildScrollView(child: Column(children: children)),
      ),
    ),
    debugShowCheckedModeBanner: false,
  );

  AppBar get appBar =>
      AppBar(title: const Text('Flutter Image Converter'), centerTitle: true);

  List<Widget> get children => [
    const SizedBox(height: 24),
    ...demoImageProvider,
    ...demoUiImage,
    ...demoPackageImage,
    ...demoFileImage,
    ...demoBytesImage,
    ...demoRawRgbaImage,
    ...demoIconImage,
  ].map((w) => Padding(padding: const EdgeInsets.all(12), child: w)).toList();

  List<Widget> get demoImageProvider => [
    const Text('From ImageProvider'),
    source(1).widgetImageSync,
  ];

  List<Widget> get demoPackageImage => [
    const Text('From package Image'),
    conversionFuture(packageImage(2)),
  ];

  /// See [ImageConverterOnFileExt].
  List<Widget> get demoFileImage => [
    const Text('From File Image, any format'),
    conversionFuture(encodedBytesImage(3)),
  ];

  List<Widget> get demoBytesImage => [
    const Text('From encoded bytes, any supported format'),
    conversionFuture(encodedBytesImage(4)),
  ];

  List<Widget> get demoUiImage => [
    const Text('From ui.Image'),
    conversionFuture(uiImageWidget(5)),
  ];

  List<Widget> get demoRawRgbaImage => [
    const Text('From explicit raw RGBA pixels'),
    conversionFuture(rawRgbaDemoImage()),
  ];

  List<Widget> get demoIconImage => [
    const Text('From IconData'),
    conversionFuture(iconDemoImage()),
  ];

  Widget conversionFuture(Future<Image> future) => FutureBuilder<Image>(
    future: future,
    builder: (_, snapshot) {
      if (snapshot.hasError) {
        return Text('Image conversion failed: ${snapshot.error}');
      }

      final image = snapshot.data;
      if (image == null) {
        return const SizedBox(
          height: 80,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      return image;
    },
  );

  Future<Image> packageImage(int n) async =>
      (await source(n).imageImage).widgetImageSync;

  Future<Image> encodedBytesImage(int n) async =>
      (await source(n).uint8List).widgetImageSync;

  Future<Image> uiImageWidget(int n) async =>
      (await source(n).uiImage).widgetImage;

  Future<Image> rawRgbaDemoImage() async {
    const size = 24;
    final pixels = Uint8List(size * size * 4);
    for (var y = 0; y < size; ++y) {
      for (var x = 0; x < size; ++x) {
        final offset = (y * size + x) * 4;
        pixels[offset] = x * 255 ~/ (size - 1);
        pixels[offset + 1] = y * 255 ~/ (size - 1);
        pixels[offset + 2] = 180;
        pixels[offset + 3] = 255;
      }
    }

    return RawRgbaImage(width: size, height: size, bytes: pixels).widgetImage;
  }

  Future<Image> iconDemoImage() async => (await Icons.add.uiImage(
    size: 48,
    color: const Color(0xFFF36000),
  )).widgetImage;

  ImageProvider source(int n) => AssetImage('assets/$n.webp');
}
