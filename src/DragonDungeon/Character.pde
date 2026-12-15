//Gaven Leef & Lachlan Wayment
class Character {
  //Member Variables
  float MonsterEncounter;
  int x, y, tempIntX, tempIntY;
  PImage p1;

  //Constructor
  Character() {
    x=512;
    y=352;
    hpMax = 100;
    hp = hpMax;
    str = 5;
    agi = 5;
    con = 5;
    damage = str;
    defense = 2;
    totalDamage = 5;
    totalDefense = 5;
    tempIntX = x/32;
    tempIntY = y/32;
    tempIntY = tempIntY*32;
    onTile = tempIntY + tempIntX;
    rightTile = onTile + 1;
    leftTile = onTile - 1;
    downTile = onTile + 32;
    upTile = onTile -32;
    currentWeapon = 0;
    currentArmor = 0;
    weapon = "rustedDagger";
    armor = "leatherTunic";

    p1=loadImage("CharacterS01.png");
  }
  //Member Method
  void display(boolean up, boolean down, boolean left, boolean right) {
    if (up == true) {
      if (tiles[upTile].isPassable == true || tiles[upTile].biome == 'w' && flippersEquipped==true) {
        y = y-32;
        up = false;
        monsterSpawn();
        tileOn();
      } else {
        print("movement failed");
      }
    } else if (down == true) {
      if (tiles[downTile].isPassable == true|| tiles[downTile].biome == 'w' && flippersEquipped==true) {
        y = y+32;
        down = false;
        monsterSpawn();
        tileOn();
      } else {
        print("movement failed");
      }
    } else if (left == true) {
      if (tiles[leftTile].isPassable == true|| tiles[leftTile].biome == 'w' && flippersEquipped==true) {
        x = x-32;
        left = false;
        monsterSpawn();
        tileOn();
      } else {
        print("movement failed");
      }
    } else if (right == true) {
      if (tiles[rightTile].isPassable == true|| tiles[rightTile].biome == 'w' && flippersEquipped==true) {
        x = x+32;
        right = false;
        monsterSpawn();
        tileOn();
      } else {
        print("movement failed");
      }
    }
    fill(1, 20, 1);
    imageMode(CORNER);
    image(p1, x, y);
  }
  void monsterSpawn() {
    MonsterEncounter = random(1, 100);
    if (tiles[onTile].biome != 'w' && tiles[onTile].biome != 'g' &&tiles[onTile].biome != 'f' ){
      inBattle = false;
      decideMonster = false;
      } else if (MonsterEncounter <= 5) {
      inBattle = true;
      decideMonster = true;
    }
  }
  void statUpdate() {
    if (levelUpdate == true) {
      hpMax = hpMax + 10;
      hp = hpMax;
      str = str + 1;
      agi = agi + 1;
      con = con + 1;
      damage = str;
      defense = int(con/2);
      nextLevelXP = int(nextLevelXP * 1.1) + nextLevelXP + 15;
      levelUpdate = false;
    }
    totalDamage = damage + (currentWeapon * 5);
    totalDefense = defense + (currentArmor * 5);
  }
  void tileOn() {
    tempIntX = x/32;
    tempIntY = y/32;
    tempIntY = tempIntY*32;
    onTile = tempIntY + tempIntX;
    rightTile = onTile + 1;
    leftTile = onTile - 1;
    downTile = onTile + 32;
    upTile = onTile -32;
    print(" onTile: " + onTile);
    print(" upTile: " + upTile);
    print(" downTile: " + downTile);
    print(" leftTile: " + leftTile);
    print(" rightTile: " + rightTile);
  }
  void weaponIncrease() {
    if (currentWeapon <= 5) {
      currentWeapon++;
      weapon = weaponEquipped[currentWeapon];
    }
  }
  void armorIncrease() {
    if (currentArmor <= 5) {
      currentArmor++;
      armor = armorEquipped[currentArmor];
    }
  }
}
