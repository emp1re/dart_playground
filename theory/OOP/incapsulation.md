
## OOP - Об'єктно-орієнтоване програмування
#### Принципи
1. Інкапсуляція — приховування внутрішнього стану та реалізації об'єкта. 
2. Спадковість — повторне використання коду та розширення класів.
3. Абстракція — виділення суттєвих властивостей і поведінки.
4. Поліморфізм — використання одного інтерфейсу для різних реалізацій.





## Інкапсуляція
- Використання модифікаторів доступу (public, private). 
- Геттери та сеттери для контролю доступу до атрибутів.
```dart
class BankAccount {
  double _balance = 0.0; // Приватна змінна

  // Конструктор
  BankAccount(double initialBalance) {
    // Використовуємо сеттер для перевірки початкового значення
    this.initialBalance = initialBalance; 
  }

  // >>> ГЕТТЕР <<<
  // Дозволяє прочитати приватне поле _balance
  double get balance {
    return _balance;
  }

  // >>> СЕТТЕР <<<
  // Дозволяє встановити значення з перевіркою
  set initialBalance(double value) {
    if (value >= 0) {
      _balance = value;
    } else {
      print('Initial balance must be positive. Setting to 0.0.');
      _balance = 0.0;
    }
  }

  // ... (методи deposit та withdraw)
  void deposit(double amount) {
    if (amount > 0) {
      _balance += amount;
    }
  }
}

void main() {
  var myAccount = BankAccount(100.0);
  
  // Доступ до даних через Геттер (виглядає як властивість)
  print('Current Balance: \$${myAccount.balance}'); // Виведе: 100.0
  
  // Використання публічного методу
  myAccount.deposit(50.0);
  print('New Balance: \$${myAccount.balance}'); // Виведе: 150.0

  // Спроба використати сеттер з невірним значенням
  var invalidAccount = BankAccount(-50.0); // Виведе: Initial balance must be positive...
  print('Invalid Account Balance: \$${invalidAccount.balance}'); // Виведе: 0.0
  
  // Ми НЕ можемо зробити це напряму: myAccount._balance = 9999.0;
  // Це була б помилка, якщо б ми спробували зробити це з іншого файлу.
}
```




