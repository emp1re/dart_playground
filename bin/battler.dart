enum Weapon { Sword, Bow, Staff, Dagger }

enum Skill { Archery, Swordsmanship, Magic, Stealth, Alchemy }

class Person {
  final String name;
  final List<Skill> skills;
  final Weapon mainWeapon;
  final bool isAlive = true;
  final inventar = [];
  final int level;
  int _health = 100;

  Person(this.name, this.skills, this.mainWeapon, this.level);

  set takeDamage(int damage) {
    _health = _health - damage;
    if (_health <= 0) {
      isAlive == false;
      _health = 0;
    }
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
  Player(String name, List<Skill> skills, Weapon mainWeapon, int level)
      : super(name, skills, mainWeapon, level);
}

class Enemy extends Person {
  Enemy(String name, List<Skill> skills, Weapon mainWeapon, int level)
      : super(name, skills, mainWeapon, level);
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