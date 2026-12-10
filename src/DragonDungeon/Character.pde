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
    damage = 5;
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
      if (tileBiome[upTile] >= 5 && tileBiome[upTile] <= 18) {
        print("movement failed");
      } else {
        y = y-32;
        up = false;
        monsterSpawn();
        tileOn();
      }
    } else if (down == true) {
      if (tileBiome[downTile] >= 5 && tileBiome[downTile] <= 18) {
        print("movement failed");
      } else {
        y = y+32;
        down = false;
        monsterSpawn();
        tileOn();
      }
    } else if (left == true) {
      if (tileBiome[leftTile] >= 5 && tileBiome[leftTile] <= 18) {
        print("movement failed");
      } else {
        x = x-32;
        left = false;
        monsterSpawn();
        tileOn();
      }
    } else if (right == true) {
      if (tileBiome[rightTile] >= 5 && tileBiome[rightTile] <= 18) {
        print("movement failed");
      } else {
        x = x+32;
        right = false;
        monsterSpawn();
        tileOn();
      }
    }
    fill(1, 20, 1);
    imageMode(CORNER);
    image(p1, x, y);
  }
  void monsterSpawn() {
    MonsterEncounter = random(1, 100);
    if (MonsterEncounter <= 5) {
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
