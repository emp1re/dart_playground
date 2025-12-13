import 'package:test/test.dart';
import 'package:dart_playground/utils.dart';

void main() {
  group('mapInts', () {
    test('doubles numbers', () {
      expect(mapInts([1, 2, 3], (n) => n * 2), [2, 4, 6]);
    });
  });

  group('greet', () {
    test('greets by name', () {
      expect(greet('Dart'), 'Hello, Dart!');
    });
  });
}
