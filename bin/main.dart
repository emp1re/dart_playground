
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'battler.dart';

void main() {
  print('Hello from Dart Playground!');
  
  // UserAccount user = UserAccount(
  //   name: 'John Doe', 
  //   email: 'john_doe@gmail.com',
  //   password: 'Password123',
  //   account_id: Uuid().v8().toString(),
  //   );

  // user.displayInfo();

  // user.login('Admin', "1234");
  // user.login('Vladik', "1234");

  // 
  Player player = Player('name', [], Weapon.Sword, 1);
  Enemy enemy = Enemy('enemy', [], Weapon.Dagger, 1);

  TurnActor turnActor = TurnActor().takeTurn(AttackAction(10, player, enemy));
  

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

