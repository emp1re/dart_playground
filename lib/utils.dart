typedef IntMapper = int Function(int);

List<int> mapInts(List<int> input, IntMapper mapper) {
  final result = <int>[];
  for (final n in input) {
    result.add(mapper(n));
  }
  return result;
}

String greet(String name) => 'Hello, $name!';
