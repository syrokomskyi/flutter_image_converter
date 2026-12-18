# Example

This example demonstrates `flutter_image_converter` in a small Flutter application: bundled WebP assets are loaded as image providers and converted through the package extension methods; the demo also renders an explicit raw RGBA pixel buffer and a rasterized Material icon in a scrolling layout. Asynchronous conversion rows show explicit loading and error states.

## Prerequisites

- Flutter stable with a configured device, emulator, or desktop target.
- Package dependencies installed in the example directory.

## Run

From the package repository root:

```sh
cd example
flutter pub get
flutter run
```

The example declares its image assets in `example/pubspec.yaml`; the conversion code is in `example/lib/main.dart`.
