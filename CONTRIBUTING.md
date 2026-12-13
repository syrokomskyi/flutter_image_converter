# Contributing

Use [GitHub issues](https://github.com/syrokomskyi/flutter_image_converter/issues) for bug reports and feature proposals. For a behavioral change, open an issue before spending substantial time on implementation so the maintainer can confirm scope and direction.

## Propose a change

1. Fork the repository and create a branch from `master`.
2. Make the smallest coherent change.
3. Update documentation, examples, and tests when behavior or usage changes.
4. Use a conventional-commit-style pull request title, such as `fix:` or `feat:`.
5. Reference the related issue in the pull request body when one exists.

## Validate locally

Run the same class of checks as CI before opening a pull request:

```sh
flutter pub get
dart format --output=none --set-exit-if-changed .
flutter analyze --fatal-infos --fatal-warnings
flutter test
```

When the package ships agent skills under `skills/`, also run:

```sh
dart run skills_lint --skills-directory ./skills --published-skill-name --check-relative-paths
```

## Style

Follow [STYLEGUIDE.md](https://github.com/syrokomskyi/flutter_image_converter/blob/master/STYLEGUIDE.md). The analyzer and formatter are the executable baseline; do not disable lint rules without explaining the reason in the change.

## Security reports

Do not report vulnerabilities in public issues or pull requests. Use the process in [SECURITY.md](https://github.com/syrokomskyi/flutter_image_converter/blob/master/SECURITY.md).
