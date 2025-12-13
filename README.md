# Dart Playground

A minimal, ready-to-run Dart playground for quick experiments.

## Prerequisites
- Dart SDK installed (macOS): https://dart.dev/get-dart
- VS Code + Dart extension

## Quick Start

```bash
# From the project root
dart pub get
dart run bin/main.dart --example 42
```

## Run Tests

```bash
dart test
```

## Project Structure
- `bin/main.dart`: Entry point with sample usage
- `lib/utils.dart`: Helper functions to play with
- `test/utils_test.dart`: Basic unit tests
- `.vscode/launch.json`: Run configs for VS Code
- `.vscode/tasks.json`: Handy tasks for pub, run, test

## Next Steps
- Add more files under `lib/` for your experiments
- Update `pubspec.yaml` to include packages you need
- Create additional tests under `test/`
