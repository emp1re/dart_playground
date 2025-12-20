import 'dart:convert';
import 'dart:io';
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart';
import 'account.dart';
import 'battler.dart';
import 'dart:math';
import 'client.dart' as http;
import 'bank.dart';

Future<void> account() async {
  print('Hello from Dart Playground!');

  UserAccount user = UserAccount(
    name: 'John Doe',
    email: 'john_doe@gmail.com',
    password: 'Password123',
    account_id: Uuid().v8().toString(),
  );

  print(user.account_id);

  http.Client()
      .request(
          method: 'POST',
          url: 'http://localhost:5000/store/${user.account_id}',
          body: user.toJson())
      .then((response) {
    if (response.error != null) {
      print('HTTP Request failed with error. Error: ${response.error}');
    } else {
      print('HTTP Request succeeded. Code: ${response.statusCode}');
    }
  });

  print("Fetching user from server:");

  await http.Client()
      .request(
          method: 'GET', url: 'http://localhost:5000/store/${user.account_id}')
      .then((response) {
    if (response.error != null) {
      print('HTTP Request failed with error. Error: ${response.error}');
    } else {
      UserAccount newUser = UserAccount.fromJson(jsonDecode(response.body));
      newUser.displayInfo();
    }
  });

  print("Fetching all users from server:");

  try {
    final response = await http.Client()
        .request(method: 'GET', url: 'http://localhost:5000/store/');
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
}

void main() {
  print('Hello from Dart Playground!');
  
  PersonalAccount Alice = PersonalAccount(1, 'Alice', "alice@example.com");
  Alice.makeDeposit = 150.0;
  print('Alice Balance: \$${Alice.accountBalance.toStringAsFixed(2)}');


  BusinessAccount BobCorp = BusinessAccount(1, 'BobCorp', 'unknown');
  print(Transactions(Alice,BobCorp).StartTransaction(100.00));
  print(Transactions(Alice,BobCorp).StartTransaction(100.00));
  print(Transactions(BobCorp,Alice).StartTransaction(300.00));
  
}
void startGame(){
  final rand = Random();

  print('\n *** Initiate your persona: *** \n');

  stdout.write('Enter your name: ');

  String? name = stdin.readLineSync();
  // move();
  Person player = Player(
      name ?? 'Player', [Skill.Swordsmanship], Weapon.sword, Position(1, 1));

  final List<Person> enemies = [
    Enemy('Goblin', [Skill.Archery], Weapon.bow, Position(0, 1)),
    Enemy('Orc', [Skill.Swordsmanship], Weapon.axe, Position(1, 2)),
    Enemy('Dark Mage', [Skill.Magic], Weapon.staff, Position(2, 1)),
  ];

  final context = BattleContext(player, enemies);

  print("\n*** Battle started. ***\n");

  while (player.isAlive && enemies.any((e) => e.isAlive)) {
    final neadrbyEnemies = context.enemies
        .where((e) =>
            e.isAlive && e.position.distanceTo(context.player.position) <= 1)
        .toList();
    if (neadrbyEnemies.isNotEmpty) {
      final target = neadrbyEnemies[rand.nextInt(neadrbyEnemies.length)];
      context.player.attack(context.player.mainWeapon, target, context.log);
      target.attack(target.mainWeapon, context.player, context.log);
    }
  }

  context.log.show();

  if (player.isAlive) {
    print('\n*** You have defeated all enemies! ***\n');
  } else {
    print('\n*** You L0s3d ***\n');
  }
}

void move() {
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

// void IntlCalendar(){
//   final nums = [1, 2, 3, 4, 5];
//   final doubled = mapInts(nums, (n) => n * 2);
//   print('Doubled: $doubled');

//   final greeting = greet('World');
//   print(greeting);
 
 
//   Intl.defaultLocale = 'en_US';
//   final formatTime = DateFormat();
//     final now = DateTime.now();
//     print('Current time: ${formatTime.format(now)}');
// }

