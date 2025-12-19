### Interfaces
 
 Інтерфейси визначають контракти, які класи повинні виконувати, без надання реалізації.

 У Dart кожен клас неявно є інтерфейсом.

Це означає, що ви можете використовувати будь-який існуючий клас як шаблон (контракт) для інших класів. Інший клас може імплементувати (implement) цей шаблон, зобов'язуючись реалізувати всі його публічні методи та властивості.

#### Основна Мета Інтерфейсу
Головна мета інтерфейсу — визначити контракт. Клас, який імплементує інтерфейс, обіцяє, що він матиме всі методи та властивості, визначені в цьому інтерфейсі, але самостійно надасть їхню реалізацію.

Аналогія: Інтерфейс RemoteControl (Пульт управління) може мати методи `powerOn()`, `volumeUp()`, `changeChannel()`. Клас TV і клас AirConditioner можуть обидва імплементувати RemoteControl, але вони будуть реалізовувати ці методи по-різному (наприклад, `powerOn()` для телевізора вмикає екран, а для кондиціонера — компресор).

```dart
// 1. Клас-Інтерфейс (Contract)
// Ми використовуємо звичайний клас, але його призначення — бути шаблоном.
class Drivable {
  
  // Усі методи, які реалізують інтерфейс, мають бути перевизначені.
  void startEngine() {}
  void accelerate(int speed) {}
  void stop() {}
}

// 2. Клас, що Імплементує Інтерфейс
class Car implements Drivable {
  String brand;
  
  Car(this.brand);
  
  // ОБОВ'ЯЗКОВО реалізуємо всі методи з Drivable
  
  @override
  void startEngine() {
    print('$brand car engine started.');
  }

  @override
  void accelerate(int speed) {
    print('$brand accelerating to $speed km/h.');
  }

  @override
  void stop() {
    print('$brand car stopped.');
  }
}

// 3. Інший Клас, що Імплементує той самий Інтерфейс
class Boat implements Drivable {
  String name;
  
  Boat(this.name);
  
  // У Boat методи реалізуються інакше, ніж у Car
  
  @override
  void startEngine() {
    print('$name boat motor started.');
  }

  @override
  void accelerate(int speed) {
    print('$name is now moving on water at $speed knots.');
  }

  @override
  void stop() {
    print('$name dropped anchor.');
  }
}

void main() {
  // Ми можемо створити список, який приймає будь-який об'єкт, що імплементує Drivable!
  List<Drivable> vehicles = [
    Car('BMW'),
    Boat('Titanic'),
  ];
  
  for (var vehicle in vehicles) {
    vehicle.startEngine();
    vehicle.accelerate(50);
    vehicle.stop();
    print('---');
  }
}
```

#### Множинна Імплементація (Multiple Implements)

Ви можете змусити клас відповідати вимогам кількох контрактів одночасно.

```dart
class Worker implements Drivable, Animal {
  // Потрібно реалізувати всі методи з Drivable:
  @override
  void startEngine() { /* ... */ }
  @override
  void accelerate(int speed) { /* ... */ }
  @override
  void stop() { /* ... */ }

  // А також усі методи з Animal (якщо ми припустимо, що Animal - це теж інтерфейс):
  @override
  void eat() { /* ... */ }
  @override
  void sleep() { /* ... */ }
}
```