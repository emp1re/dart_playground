### Умовні вирази (Conditional Expressions)
Умовні вирази дозволяють виконувати різні блоки коду залежно від певних умов. У Dart є кілька способів реалізації умовних виразів:
1. `if` та `else if`:
```dart
int number = 10;
if (number > 0) {
  print('Positive number');
} else if (number < 0) {
  print('Negative number');
} else {
  print('Zero');
}
```
2. `Тернарний оператор`

Тернарний оператор є скороченою формою для простих умовних виразів. Він має такий синтаксис: 

    `умова ? вираз_якщо_істина : вираз_якщо_хибність`.

Також існує оператор `??`, який перевіряє на null:

    `вираз_якщо_істина ?? вираз_якщо_хибність` 

```dart
int number = 10;
String result = (number % 2 == 0) ? 'Even' : 'Odd';
print(result); // Виведе: Even

String playerName(String? name) => name ?? 'Guest';
```


``` dart
// Slightly longer version uses ?: operator.
String playerName(String? name) => name != null ? name : 'Guest';

// Very long version uses if-else statement.
String playerName(String? name) {
  if (name != null) {
    return name;
  } else {
    return 'Guest';
  }
}
```


3. `switch`:
```dart
String day = 'Monday';
switch (day) {
  case 'Monday':
    print('Start of the work week');
    break;
    case 'Friday':
    print('End of the work week');
    break;
  default:
    print('Midweek day');
}
```
