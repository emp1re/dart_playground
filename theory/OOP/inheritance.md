## Спадкування (inheritance)
Cпадкування - це спосіб створення нового класу, який є модифікованою версією вже існуючого класу.

#### Базовий клас (Parent/Superclass): Існуючий клас, властивості та методи якого успадковуються.

#### Дочірній клас (Child/Subclass): Новий клас, який успадковує функціональність базового класу.

Ключове слово у Dart для спадкування: `extends`.

Аналогія: Уявіть клас `Animal`. У нього є загальні властивості `(name, age)` і методи `(eat())`. Клас `Dog` є більш специфічним типом `Animal`. Замість того, щоб переписувати `name`, `age` і `eat()` в класі `Dog`, ми просто говоримо, що `Dog` розширює (`extends`) `Animal`.

``` dart
// 1. Базовий клас (Parent)
class Animal {
  String name;
  
  // Конструктор базового класу
  Animal(this.name);

  void eat() {
    print('$name is eating food.');
  }

  void sleep() {
    print('$name is sleeping.');
  }
}

// 2. Дочірній клас (Child)
// Ключове слово extends вказує, що Dog успадковує Animal
class Dog extends Animal {
  String breed;

  // Конструктор Dog також повинен викликати конструктор Animal
  // Ключове слово super() викликає конструктор батьківського класу
  Dog(String name, this.breed) : super(name);
  
  // Новий, специфічний для Dog, метод
  void bark() {
    print('$name the $breed is barking!');
  }
}

void main() {
  var myDog = Dog('Buddy', 'Golden Retriever');

  // Виклик успадкованих методів (від Animal)
  myDog.eat();    // Виведе: Buddy is eating food.
  myDog.sleep();  // Виведе: Buddy is sleeping.

  // Виклик власного методу
  myDog.bark();   // Виведе: Buddy the Golden Retriever is barking!
}
```

2. Перевизначення Методів (Method Overriding)
Іноді дочірній клас повинен мати власну, специфічну реалізацію методу, успадкованого від батьківського класу. Це називається перевизначенням (Overriding).

Ви використовуєте анотацію @override для того, щоб чітко вказати, що ви свідомо змінюєте поведінку батьківського методу.

```dart
class Cat extends Animal {
  // Cat також успадковує Animal, тож вона має властивість 'name'
  Cat(String name) : super(name);

  // Перевизначаємо метод eat(), щоб він працював інакше для Cat
  @override
  void eat() {
    print('$name is gracefully licking the fish.'); // Інша реалізація
  }

  // Також можна викликати батьківський метод усередині перевизначеного
  void hiss() {
    print('$name is hissing at the neighbour dog.');
    super.sleep(); // Викликаємо sleep() з Animal
  }
}

void main() {
  var myCat = Cat('Whiskers');
  
  // Викликається перевизначений метод Cat, а не Animal
  myCat.eat(); // Виведе: Whiskers is gracefully licking the fish.
  
  myCat.hiss(); // Виведе: Whiskers is hissing... / Whiskers is sleeping.
}
```