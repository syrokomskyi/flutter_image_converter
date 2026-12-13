# Style Guide

The governing baseline for `flutter_image_converter` is:

1. `dart format` for formatting;
2. the package `analysis_options.yaml` for analyzer and lint rules;
3. [Effective Dart](https://dart.dev/effective-dart) for language and API design;
4. the [Flutter style guide](https://github.com/flutter/flutter/wiki/Style-guide-for-Flutter-repo) for Flutter-specific questions not covered above.

## Product-specific rules

- Use relative imports inside the `flutter_image_converter` library.
- Do not add unused or duplicate imports.
- Do not introduce public global mutable state.
- Use `///` documentation for public API contracts and `//` for implementation notes.
- Do not document the obvious; document behavior, constraints, errors, and asynchronous boundaries.
- Keep examples compilable against the public API.

When this document and `analysis_options.yaml` differ, the analyzer configuration is the executable authority. Update this document when an intentional deviation is added.
