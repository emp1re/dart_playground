
import 'dart:convert';
import 'dart:io';
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'account.dart';
import "client.dart" as http;

Future<void> main() async {
  print('Hello from Dart Playground!');

  UserAccount user = UserAccount(
    name: 'John Doe', 
    email: 'john_doe@gmail.com',
    password: 'Password123',
    account_id: Uuid().v8().toString(),
    );


  print(user.account_id);

  http.Client().request(method: 'POST', url: 'http://localhost:5000/store/${user.account_id}', body: user.toJson()).then((response) {
    if (response.error != null) {
      print('HTTP Request failed with error. Error: ${response.error}');
    } else {
      print('HTTP Request succeeded. Code: ${response.statusCode}');
    }
  });

  print("Fetching user from server:");

  await http.Client().request(method: 'GET', url: 'http://localhost:5000/store/${user.account_id}').then((response) {
    if (response.error != null) {
      print('HTTP Request failed with error. Error: ${response.error}');
    } else {
      UserAccount newUser = UserAccount.fromJson(jsonDecode(response.body));
      newUser.displayInfo();
    }
  });



  print("Fetching all users from server:");

  try {
    final response = await http.Client().request(method: 'GET', url: 'http://localhost:5000/store/');
    if (response.error != null) {
      print('HTTP Request failed with error. Error: ${response.error}');
    } else {
      // print(response.body);
      final decoded = jsonDecode(response.body);

      // print('Decoded: ${decoded}');
      for (final userJson in decoded) {
        final user = UserAccount.fromJson(userJson);
        user.displayInfo();
      }
    }
  } catch (e) {
    print('Failed to fetch users: $e');
  }


  

  while (true) {
    String? input = stdin.readLineSync();
    if (input == null) continue;

    switch (input.toLowerCase()) {
      case 'w':
        print('Move Forward');
        break;
      case 'a':
        print('Move Left');
        break;
      case 's':
        print('Move Back');
        break;
      case 'd':
        print('Move Right');
        break;
      case 'q':
        print('Exiting...');
        return;
      default:
        print('Unknown command');
    }
  }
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

