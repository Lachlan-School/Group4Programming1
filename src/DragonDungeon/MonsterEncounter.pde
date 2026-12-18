// Lachlan Wayment

class MonsterEncounter {
  String creatureType, textBox;
  
  float creatureIndex;
  PImage  creatureImage, Background;
  boolean haveRecievedRewards, readyPot;
  MonsterEncounter() {
    Background = loadImage("Background.png");
  }
  void display() {
    if (decideMonster == true) {
      haveRecievedRewards = false;
      battleOver = false;
      creatureIndex = random(1, 100);
      if (tiles[onTile].biome == 'g') {
        if (creatureIndex <= 25) {
          creatureType = "RedSlime";
          health = 50;
          expValue = 50;
          runBlock =  20;
          goldValue = 5;
          damageValue = 5;
          decideMonster = false;
        } else {
          creatureType = "BlueSlime";
          health = 25;
          expValue = 25;
          runBlock =  10;
          goldValue = 2;
          damageValue = 3;
          decideMonster = false;
        }
      } else if (tiles[onTile].biome == 'f') {
        if (creatureIndex <= 20) {
          creatureType = "WaterElemental";
          health = 250;
          expValue = 200;
          runBlock =  60;
          goldValue = 60;
          damageValue = 29;
          decideMonster = false;
        } else if (creatureIndex <= 40) {
          creatureType = "MysteriousFae";
          health = 200;
          expValue = 200;
          runBlock =  50;
          goldValue = 50;
          damageValue = 24;
          decideMonster = false;
        } else if (creatureIndex <= 70) {
          creatureType = "DemonicSprite";
          health = 150;
          expValue = 150;
          runBlock =  40;
          goldValue = 30;
          damageValue = 20;
          decideMonster = false;
        } else {
          creatureType = "Gryphon";
          health = 100;
          expValue = 100;
          goldValue = 10;
          damageValue = 12;
          decideMonster = false;
          runBlock =  30;
        }
      } else if (tiles[onTile].biome == 'w') {
        if (creatureIndex <= 10) {
          creatureType = "Naiad";
          health = 1000;
          expValue = 500;
          runBlock =  100;
          goldValue = 100;
          damageValue = 150;
          decideMonster = false;
        } else if (creatureIndex <= 40) {
          creatureType = "SeaSerpent";
          health = 750;
          expValue = 350;
          runBlock =  70;
          goldValue = 70;
          damageValue = 100;
          decideMonster = false;
        } else {
          creatureType = "WaterElemental";
          health = 500;
          expValue = 300;
          runBlock =  60;
          goldValue = 60;
          damageValue = 50;
          decideMonster = false;
        }
      }
      creatureImage = loadImage(creatureType + ".png");
      textBox = "You encountered a " + creatureType + "!";
    }
    battle();
    monsterDefeated = false;

    if (creatureType == "Naiad" || creatureType == "WaterElemental" || creatureType == "SeaSerpent" ) {
      image(creatureImage, 400, 150);
    } else {
      image(creatureImage, 464, 352);
    }
  }

  void battle() {
    image(Background, 50, 50);
    fill(255);
    strokeWeight(5);
    rect(49, 416, 900, 64);
    textSize(25);
    strokeWeight(20);
    fill(0);
    text(textBox, 65, 430);
  }
  void attack() {
    if (monsterDefeated == false && battleOver == false && stopBattle == false && battlePause == false && amDead == false && hp >0) {
      damageModifier = int(random(1, 2.9999999));
      health-=totalDamage + damageModifier;
      damageDealt = totalDamage + damageModifier;
      textBox = "You dealt " + damageDealt + " damage to the " +creatureType + "!";
      if (health <= 0 && haveRecievedRewards == false ) {
        battleOver = true;
        if (creatureType == "WaterElemental") {
          elementalsKilled = elementalsKilled + 1;
        }
        currentXP += expValue;
        if (currentXP >= nextLevelXP) {
          currentLevel++;
          levelUpdate = true;
          
        }
        goldCount += goldValue;

        win.play();
        fill(255);
        textBox = "You defeated a "+creatureType + "! You gain "+goldValue+ " gold! You gain "+expValue + " EXP!";
        doDelay = true;
        monsterDefeated = true;
      } else {
        stopBattle = true;
      }
    }
  }
  void item() {
    if (monsterDefeated == false && battleOver == false&& stopBattle == false && battlePause == false) {
      if (potionCount <= 0) {
        textBox = "You do not have any potions";
      } else {
        textBox = "You have" + potionCount + "potions. Use a potion?";
        readyPot = true;
      }
    }
  }
  void run() {
    if (monsterDefeated == false && battleOver == false&& stopBattle == false && battlePause == false&& hp >0) {
      runValue = random(1, 100);
      runChance = 50+agi-runBlock;
      if (runValue < runChance) {
        inBattle = false;
      } else {
        textBox = "You failed to run away";
        stopBattle = true;
      }
    }
  }
  void monsterTurn() {
    tempDamageValue = damageValue + int(random(0.00001, 2.99999999999999999)) - totalDefense;
    if (tempDamageValue <= 1) {
      tempDamageValue = 1;
    }
    hp -= tempDamageValue;
    hurt.play();
    textBox = "The " + creatureType + " dealt " + tempDamageValue + " damage to you.";
    if (hp <= 0) {
      textBox = "You Died. Score :" + currentXP;
      doDelay = true;
    }
  }
}
