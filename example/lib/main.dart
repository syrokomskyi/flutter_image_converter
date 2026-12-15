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
    const Text('From raw bytes, any format'),
    conversionFuture(encodedBytesImage(4)),
  ];

  List<Widget> get demoUiImage => [
    const Text('From ui.Image'),
    conversionFuture(uiImageWidget(5)),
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

  ImageProvider source(int n) => AssetImage('assets/$n.webp');
}
