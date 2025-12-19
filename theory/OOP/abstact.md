## Абстрактні Класи (Abstract Classes)

Абстрактний клас — це клас, від якого ви не можете створювати об'єкти (екземпляри). Він служить лише як загальний шаблон або контракт для його дочірніх класів.

Абстрактні класи створюються за допомогою ключового слова abstract.

Вони можуть містити абстрактні методи (методи без тіла), які повинні бути реалізовані (перевизначені) у всіх дочірніх класах.

### Приклад

```dart

// Абстрактний клас - не можна створити new Vehicle()
abstract class Vehicle {
  String brand;

  Vehicle(this.brand);

  // Абстрактний метод: немає тіла ({...})
  // Дочірні класи ЗОБОВ'ЯЗАНІ його реалізувати
  void start();

  // Звичайний метод (з тілом)
  void stop() {
    print('$brand is stopping.');
  }
}

class Car extends Vehicle {
  // Потрібно викликати конструктор батьківського класу
  Car(String brand) : super(brand);

  // ОБОВ'ЯЗКОВА реалізація абстрактного методу
  @override
  void start() {
    print('$brand car is starting with a key.');
  }
}

class Bike extends Vehicle {
  Bike(String brand) : super(brand);

  // ОБОВ'ЯЗКОВА реалізація абстрактного методу
  @override
  void start() {
    print('$brand bike is starting with pedals.');
  }
}
```