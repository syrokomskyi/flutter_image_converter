# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.0.1

### Changed

- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Mechanically advanced the example artifact to 1.0.0 as part of the same fleet-wide reset.
- Renamed the package documentation directory to the Pub-conventional `doc/` and refreshed conversion-map references.
- Pinned and upgraded the example's `material_ui` dependency and aligned its SDK metadata.

### Fixed

- `ImageProvider.uiImage` now completes decoding/provider failures as errors and detaches image-stream listeners after completion.
- Undetectable or undecodable byte input is reported with `FormatException` instead of generic exceptions.
- Restored discovery of the `List<int>` and `Uint8List` test suites.
- Added error-path, BMP/PNG format, listener-lifecycle, and pixel-equality coverage.
- Added explicit loading/error states to asynchronous demo conversions.

## 0.4.1

### Docs

- Formatted the README TODO section.

## 0.4.0

### Breaking

- Working with `File` was removed from the package API; the extension remains available in test helpers.

### Added

- Added web platform support.

### Docs

- Updated README.

## 0.3.4

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.3.3

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.3.2

### Docs

- Iterated on README presentation and platform metadata.

### CI/Infra

- Upgraded dependencies.

## 0.3.1

### Docs

- Iterated on README presentation, quality badges, and dynamic platform/SDK metadata.

## 0.3.0

### Added

- Added a converter to `Bitmap` format.
- Added an example and links to tests in README.

## 0.2.0

### Added

- Added synchronous and asynchronous non-blocking converters.
- Introduced `pngByteData`.

### Breaking

- Removed `base64String`.

### Docs

- Added an example and acknowledgements to README.

## 0.1.1

### Docs

- Improved screenshot presentation and shortened the package description.

## 0.1.0

### Added

- Initial release.
