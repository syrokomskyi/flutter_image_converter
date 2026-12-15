# Changelog

All notable changes to the project `FlutterImageConverter` will be documented in this file.
See [Conventional Commits](https://conventionalcommits.org) for commit guidelines.

## Unreleased

- Fixed `ImageProvider.uiImage` so decoding/provider failures complete as errors and image-stream listeners are detached after completion.
- Reported undetectable or undecodable byte input with `FormatException` instead of generic exceptions.
- Renamed the package documentation directory to the Pub-conventional `doc/` and refreshed conversion-map references.
- Restored discovery of the `List<int>` and `Uint8List` test suites; added error-path, BMP/PNG format, listener-lifecycle, and pixel-equality coverage.
- Pinned and upgraded the example's `material_ui` dependency, aligned its SDK metadata, and added explicit loading/error states to asynchronous demo conversions.

## 0.4.1

- Formatted `README TODO section`.

## 0.4.0

- Web platform support. Thanks [@faithoflifedev](https://github.com/faithoflifedev) and [Google Vision Images Flutter Widget](https://pub.dev/packages/google_vision_flutter).
- BREAKING CHANGES. Working with `File` has been excluded. You can find this extension in `test\helpers\check_image.dart`.
- Updated `README`.

## 0.3.4

- Provided a link to [webduet.de](https://webduet.de "The Modern Planet-Scale Site for Your Ambitions") into `README`.
- Enhanced [Fresher's badge](https://github.com/signmotion/fresher).
- Upgraded dependencies.

## 0.3.3

- Changed the style for shields in `README`.
- Added a link to [Awesome Flutter](https://github.com/Solido/awesome-flutter) in `example/README`.
- Stabilized CI for tests.
- Excluded some folders from the analysis.
- Updated cover.

## 0.3.2

- Enhanced `README`: added an opening speech in Welcome section, What's New section, shorted sentences, added a link to [CodeTriangle](https://codetriage.com), replaced badges with supported platforms to <https://badgen.net/pub>, etc.
- Upgraded dependencies.

## 0.3.1

- Included **Whats New** section in `README`.
- Updated a curated list in `README`.
- Provided emojis to some sections in `README`.
- Added a quality code badge to `README`. Thanks [CodeFactor](https://codefactor.io).
- Replaced supported platforms and SDKs to dynamic badges. Thanks [Badgen](https://badgen.net/pub).

## 0.3.0

- Provided a converter to `Bitmap` format.
- Added an example and links to tests in `README`.

## 0.2.0

- Provided `sync` and `async` (non-blocking) converters. Thanks [eibaan](https://www.reddit.com/user/eibaan/).
- Introduced `pngByteData`.
- Removed `base64String`.
- Added an example and `Thanks` section to `README`.

## 0.1.1

- Provided a better screeenshot representation in `README`.
- Shorted a package description.

## 0.1.0

- Initial release.
