
import 'dart:io';
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'account.dart';
import "client.dart" as http;

void main() {
  print('Hello from Dart Playground!');

  UserAccount user = UserAccount(
    name: 'John Doe', 
    email: 'john_doe@gmail.com',
    password: 'Password123',
    account_id: Uuid().v8().toString(),
    );

  user.displayInfo();

  print(user.account_id);

  // user.login('Admin', "1234");
  // user.login('Vladik', "1234");

  // http.Client().request(method: 'POST', url: 'http://localhost:5000/store/${user.account_id}',).then((response) {
  //   if (response.error != null) {
  //     print('HTTP Request failed with error.');
  //   } else {
  //     print('HTTP Request succeeded. User created.');
  //   }
  // });

  http.Client().request(method: 'GET', url: 'http://localhost:5000/get/20251213-1710-8f35-8228-9ffa21476946').then((response) {
    if (response.error != null) {
      print('HTTP Request failed with error.');
    } else {
      final newUser = response.body as UserAccount;

      print('HTTP Request succeeded. User info:');
      newUser.displayInfo();
    }
  });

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
