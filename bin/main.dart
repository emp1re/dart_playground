
import 'package:dart_playground/utils.dart';
import 'package:intl/intl.dart';
import 'battler.dart';
import 'dart:math';
import 'dart:io';

void main() {
  print('Hello from Dart Playground!');

  final rand = Random();

  print('\n *** Initiate your persona: *** \n');
  stdout.write('Enter your name: ');
  String? name = stdin.readLineSync();
  move();
  Person player = Player(name ?? 'Player', [Skill.Swordsmanship], Weapon.Sword, Position(1, 1));

  final List<Person> enemies = [
    Enemy('Goblin', [Skill.Archery], Weapon.Bow, Position(0, 1)),
    Enemy('Orc', [Skill.Swordsmanship], Weapon.Axe, Position(1, 2)),
    Enemy('Dark Mage', [Skill.Magic], Weapon.Staff, Position(2, 1)),
  ];

  final context = BattleContext(player, enemies);

  print("\n*** Battle started. ***\n");
  
  while (player.isAlive && enemies.any((e) => e.isAlive)) {
   

    final neadrbyEnemies = context.enemies.where((e) => e.isAlive && e.position.distanceTo(context.player.position) <= 1).toList();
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
    print('\n*** You Los<e> ***\n');
  }
}


void move(){
  print('Use WASD to move. Press "q" to quit.');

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

