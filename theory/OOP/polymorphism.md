### Поліморфізм
 Поліморфізм дозволяє об'єктам різних класів реагувати на однакові методи по-різному.
 
Основна ідея: ми визначаємо загальний інтерфейс або базовий клас, а різні дочірні класи реалізують його по-своєму. Програма ж під час виконання сама вирішує, метод якого саме класу викликати.

Приклад: Система сповіщень (Notifications)
Уявіть, що ви пишете програму, яка надсилає сповіщення. Сповіщення можуть бути різними: SMS, Email, Push. Але для вашої головної програми це просто "сповіщення", яке треба "надіслати".

```dart
// Базовий клас Notification
abstract class Notification {
    void send(String message);
}

// Дочірній клас для SMS
class SMSNotification extends Notification {
    @override
    void send(String message) {
        print('Sending SMS: $message');
    }
}

// Дочірній клас для Email
class EmailNotification extends Notification {
    @override
    void send(String message) {
        print('Sending Email: $message');
    }
}

// Дочірній клас для Push
class PushNotification extends Notification {
    @override
    void send(String message) {
        print('Sending Push Notification: $message');
    }
}


void main() {
    // Список різних типів сповіщень
    List<Notification> notifications = [
        SMSNotification(),
        EmailNotification(),
        PushNotification(),
    ];

    // Надсилаємо сповіщення
    for (var notification in notifications) {
        notification.send('Hello, this is a notification!');
    }
}

// Вивід:
// Sending SMS: Hello, this is a notification!
// Sending Email: Hello, this is a notification!
// Sending Push Notification: Hello, this is a notification!
```