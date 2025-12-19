enum Weapon { Axe, Sword, Bow, Staff, Dagger }

enum Skill { Archery, Swordsmanship, Magic, Stealth, Alchemy }

class Damage {
  int basicDamage = 0;
 int calculateDamage(int level) {
    return basicDamage;
  }
}

class PlayerDamage implements Damage {
  final Weapon weapon;
  int basicDamage = 10;

  PlayerDamage(this.weapon) ;
  @override
  int calculateDamage(int level) {
    switch (weapon) {
      case Weapon.Sword:
        return basicDamage + (15 * level);
        case Weapon.Axe:
        return basicDamage + (18 * level);
      case Weapon.Bow:
        return basicDamage + (12 * level);
      case Weapon.Staff:
        return basicDamage + (14 * level);
      case Weapon.Dagger:
        return basicDamage + (8 * level);
      default:
        return basicDamage;
    }
  }
}

class EnemyDamage implements Damage {
  final Weapon weapon;
  int basicDamage = 0;

  EnemyDamage(this.weapon);

  @override
  int calculateDamage(int level) {
    switch (weapon) {
      case Weapon.Sword:
        return basicDamage + (10 * level);
      case Weapon.Axe:
        return basicDamage + (12 * level);
      case Weapon.Bow:
        return basicDamage + (9 * level);
      case Weapon.Staff:
        return basicDamage + (11 * level);
      case Weapon.Dagger:
        return basicDamage + (6 * level);
      default:
        return basicDamage;
    }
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

class Person {
  final String name;
  final List<Skill> skills;
  final Weapon mainWeapon;
  bool isAlive = true;
  final inventar = [];
  final int level;
  int _health = 100;
  final Position position;

  Person(this.name, this.skills, this.mainWeapon, this.level, this.position);

  set takeDamage(int damage) {
    _health -= damage;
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
    target.takeDamage = PlayerDamage(weapon).calculateDamage(level);
    log.addLog('$name attacks ${target.name} with $weapon\n${target.name} health is now ${target.health}\n');
    if (!target.isAlive) {

      log.addLog('**** Congratulations, $name your level is ${level + 1} **** \n');
    }
  }
}

class Enemy extends Person {
  Enemy(String name, List<Skill> skills, Weapon mainWeapon, Position position)
      : super(name, skills, mainWeapon, 1, position);

  @override
  attack(Weapon weapon, Person target, BattleLog log) {
    target.takeDamage = EnemyDamage(weapon).calculateDamage(level);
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
      printer('--- Round ${i + 1} ---\n');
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
    target.takeDamage = damage;
    print('${target.name} took $damage damage.');
  }
}
