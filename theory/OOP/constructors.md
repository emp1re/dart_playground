## Конструктори 

Конструктори використовуються для створення об'єктів класу та ініціалізації їхніх атрибутів.

### Фабричний конструктор
На відміну від звичайного (генеративного) конструктора, який завжди створює новий екземпляр свого класу, фабричний конструктор має більше свободи: він може повернути вже існуючий об'єкт із пам'яті (кешу) або навіть об'єкт іншого (дочірнього) класу.

#### 🛠️ Коли використовувати Factory?

Є три основні сценарії:

#### 1. Кешування (Повернення існуючого об'єкта)
Це корисно, коли створення об'єкта "важке" або коли ви хочете мати лише один екземпляр для певного імені/ключа.

```dart
class Logger {
  final String name;
  static final Map<String, Logger> _cache = {};

  // Фабричний конструктор
  factory Logger(String name) {
    if (_cache.containsKey(name)) {
      print('Returning cached logger: $name');
      return _cache[name]!;
    } else {
      print('Creating new logger: $name');
      final newLogger = Logger._internal(name);
      _cache[name] = newLogger;
      return newLogger;
    }
  }

  // Приватний іменований конструктор для внутрішнього використання
  Logger._internal(this.name);
}

void main() {
  var log1 = Logger('UI');
  var log2 = Logger('Database');
  var log3 = Logger('UI'); // Поверне вже створений об'єкт 'UI' з кешу
  
  print(identical(log1, log3)); // true (це буквально один і той самий об'єкт)
}
```

#### 2. Повернення об'єктів підкласів (Поліморфізм)
Ви можете приховати логіку вибору конкретного класу за одним конструктором батьківського класу.

```dart
abstract class Shape {
  void draw();

  factory Shape(String type) {
    if (type == 'circle') return Circle();
    if (type == 'square') return Square();
    throw 'Unknown shape type';
  }
}

class Circle implements Shape {
  @override
  void draw() => print('Drawing a Circle');
}

class Square implements Shape {
  @override
  void draw() => print('Drawing a Square');
}

void main() {
  // Ми викликаємо конструктор Shape, але отримуємо Circle
  var myShape = Shape('circle');
  myShape.draw(); // Drawing a Circle
}
```

#### 3. Складна ініціалізація final полів
Іноді вам потрібно виконати складні розрахунки, перш ніж передати дані в final поля. Звичайний конструктор має обмеження в "списку ініціалізації", а фабричний дозволяє написати повноцінний блок коду з if, for тощо, а потім викликати внутрішній конструктор.


### 💡 Важливо пам'ятати
У фабричному конструкторі немає доступу до this, оскільки на момент його початку об'єкт ще може бути не створений.

Фабричний конструктор обов'язково повинен містити слово return.


### Ініціалізуючі формальні параметри (Генеративний)
Створює новий екземляр в памʼяті
```dart
class Point {
  // Instance variables to hold the coordinates of the point.
  double x;
  double y;

  // Generative constructor with initializing formal parameters:
  Point(this.x, this.y);
}

```

#### Іменовані конструктори
```dart
class Rectangle {
  double width;
  double height;

  // Основний конструктор
  Rectangle(this.width, this.height);

  // Іменований конструктор для створення квадрата
  Rectangle.square(double size) : width = size, height = size;
}
```

#### Константні конструктори
```dart
class ImmutablePoint {
  final double x;
  final double y;   
    // Константний конструктор
    const ImmutablePoint(this.x, this.y);   
}
```

#### Переадресування конструктор

``` dart
class Point {
  double x, y;
​
  // The main constructor for this class.
  Point(this.x, this.y);
​
  // Delegates to the main constructor.
  Point.alongXAxis(double x) : this(x, 0);
}
```
