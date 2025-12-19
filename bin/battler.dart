import 'dart:math';

enum Weapon {
  sword(damage: 15, range: 1),
  axe(damage: 18, range: 1),
  bow(damage: 12, range: 3),
  staff(damage: 14, range: 2),
  dagger(damage: 8, range: 1);

  final int damage;
  final int range;

  const Weapon({required this.damage, required this.range});
}

enum Skill { Archery, Swordsmanship, Magic, Stealth, Alchemy }

abstract class DamageStrategy {
  int calculateDamage(Person attacker, Person target);
}

class Damage {
  int basicDamage = 0;
 int calculateDamage(int level) {
    return basicDamage;
  }
}

class WeaponDamage implements DamageStrategy {
  final Weapon weapon;
  int basicDamage = 0;

  WeaponDamage(this.weapon);

  @override
  int calculateDamage(Person attacker, Person target) {
    int damage = 0;
    for (var skill in attacker.skills) {
      damage += SkillDamage(skill).calculateDamage(attacker.level);
    }
    damage += PersonDamage(attacker.mainWeapon).calculateDamage(attacker.level);
    return damage;
  }
}


// when health < 30% increase damage by 50%
class BerserkerDamage implements DamageStrategy {
  final WeaponDamage base;

  BerserkerDamage(this.base);

  @override
  int calculateDamage(Person attacker, Person target) {
    int damage = base.calculateDamage(attacker, target);
    if (attacker.health < 30) {
      damage = (damage * 1.5).toInt();
    }
    return damage;
  }
}

class PersonDamage implements Damage {
  final Weapon weapon;
  int basicDamage = 1;

  PersonDamage(this.weapon) ;
  @override
  int calculateDamage(int level) {
    return basicDamage + weapon.damage * level;
  }
}

class SkillDamage implements Damage {
  final Skill skill;
  int basicDamage = 0;

  SkillDamage(this.skill);

  @override
  int calculateDamage(int level) {
    switch (skill) {
      case Skill.Swordsmanship:
        return basicDamage + 5;
      case Skill.Archery:
        return basicDamage + 4;
      case Skill.Magic:
        return basicDamage + 6;
      case Skill.Stealth:
        return basicDamage + 3;
      case Skill.Alchemy:
        return basicDamage + 2;
      default:
        return basicDamage;
    }
  }
}

mixin Ability{
  int blockChanc = 3;
  int criticalDamageChance = 5;
  

  void blockAttack(BattleLog log) {
    int randBlock = Random().nextInt(blockChanc);
    if (randBlock == blockChanc - 1) {
      log.addLog('Attack Blocked!\n');
      return;
    }
  }

  void criticalDamage(int damage, BattleLog log) {
    int randCrit = Random().nextInt(criticalDamageChance);
    if (randCrit == criticalDamageChance - 1) {
      damage *= 2;
      log.addLog('SHIIIIIT! THIS IS CRITICAL DAMAGE!\n');
      return;
    }
  }
}


class Person with  Ability{
  final String name;
  final List<Skill> skills;
  final Weapon mainWeapon;
  bool isAlive = true;
  final inventar = [];
  int level;
  int _health = 100;
  final Position position;
  int criticalDamageChance = 10;

  Person(this.name, this.skills, this.mainWeapon, this.level, this.position);

  void takeDamage(int damage, BattleLog log) {
    blockAttack(log);
    log.addLog('$name takes $damage damage.\n');
    _health -= damage;
    log.addLog('$name health is now $_health.\n');
    if (_health <= 0) {
      _health = 0;
      isAlive = false;
    }
  }



  void attack(Weapon weapon, Person target, BattleLog log) {
  }

  void takeTurn(Person target, BattleLog log) {
    attack(mainWeapon, target, log);
  }

  int get health {
    return _health;
  }

  isAliveStatus() {
    return isAlive;
  }

  AutoAttack() {
    print('Attacking with $mainWeapon');
  }
}


class Player extends Person {
  Player(String name, List<Skill> skills, Weapon mainWeapon, Position position)
      : super(name, skills, mainWeapon, 1, position);

  @override
  attack(Weapon weapon, Person target, BattleLog log) {
    int damage = BerserkerDamage(WeaponDamage(weapon)).calculateDamage(this, target);
    criticalDamage(damage, log);
    target.takeDamage(damage, log);

    log.addLog('$name attacks ${target.name} with $weapon\n');
    if (!target.isAlive) {
      criticalDamageChance -= 2;
      level += 1;
      log.addLog('**** Congratulations, $name your level is ${level} **** \n');
    }
  }
}

class Enemy extends Person {
  Enemy(String name, List<Skill> skills, Weapon mainWeapon, Position position)
      : super(name, skills, mainWeapon, 1, position);

  @override
  attack(Weapon weapon, Person target, BattleLog log) {
    int damage = WeaponDamage(weapon).calculateDamage(this, target);
    target.takeDamage(damage, log);

    log.addLog('$name attacks ${target.name} with $weapon\n${target.name} health is now ${target.health}\n');
  }
}

class Position {
  final int x;
  final int y;

  Position(this.x, this.y);

  int distanceTo(Position other) {
    final dx = other.x - x;
    final dy = other.y - y;
    return (dx * dx + dy * dy).abs().toInt();
  }
}

class BattleContext with Logger{
  final Person player;
  final List<Person> enemies;
  final BattleLog log = BattleLog();

  int round = 0;

  BattleContext(this.player, this.enemies);

  int get currentRound => round;
}

class BattleLog with Logger {
  final List<String> _actions = [];

  void addLog(String action) {
    _actions.add(action);
  }

  void show() {
    if (_actions.isEmpty) {
      printer('No actions taken.');
      return;
    }
    for (int i = 0; i < _actions.length; i++) {
      // printer ('######## Action ${i + 1} ########');
      printer(_actions[i]);
    }
  }
}


mixin Logger {
  printer(String message) {
    print(message);
  }
}








class TurnActor{
  takeTurn(Action action) {
    action.execute();
  }
} 


abstract class Action {
  void execute();
}


class AttackAction implements Action{
  final int damage;
  final Person attacker;
  final Person target;

  AttackAction(this.damage, this.attacker, this.target);

  execute() {
    target.takeDamage(damage, BattleLog());
    print('${target.name} took $damage damage.');
  }
}
