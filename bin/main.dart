
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'account.dart';

void main() {
  print('Hello from Dart Playground!');
  
  UserAccount user = UserAccount(
    name: 'John Doe', 
    email: 'john_doe@gmail.com',
    password: 'Password123',
    account_id: Uuid().v8().toString(),
    );

  user.displayInfo();

  user.login('Admin', "1234");
  user.login('Vladik', "1234");

}

void IntlCalendar(){
  final nums = [1, 2, 3, 4, 5];
  final doubled = mapInts(nums, (n) => n * 2);
  print('Doubled: $doubled');

  final greeting = greet('World');
  print(greeting);
 
 
  Intl.defaultLocale = 'en_US';
  final formatTime = DateFormat();
    final now = DateTime.now();
    print('Current time: ${formatTime.format(now)}');
}
