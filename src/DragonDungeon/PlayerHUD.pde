//James Jia & Lachlan Wayment
class PlayerHUD {
  void display() {
    float boxW = 300;
    float boxX = width - boxW - 16; // 15px margin from the right edge


    if (showStatScreen == 'a' ) {
      fill(0, 0, 0, 200);
      stroke(255);
      strokeWeight(2);
      rect(boxX, 16, boxW, 170, 8);
      fill(255);
      textFont(normal);
      textSize(16);
      textAlign(LEFT, TOP);
      text("Health: " + hp + " / " + hpMax, boxX + 13, 25);
      text("Gold: " + goldCount, boxX + 13, 48);
      text("Weapon: " + weapon + " (DMG: " + damage + ")", boxX + 13, 71);
      text("Armor: " + armor + " (DEF: " + defense + ")", boxX + 13, 94);
      text("Level: " + currentLevel, boxX + 13, 117);
      text("Exp: " + currentXP + " Next Level At: " + nextLevelXP, boxX + 13, 140);
      if(inBattle == true) {
      text("Enemy Health: " + health, boxX + 13, 163);
      }
    } else if (showStatScreen == 'f'){
      fill(0, 0, 0, 200);
      stroke(255);
      strokeWeight(2);
      rect(320, 16, 256, 400, 8);
      fill(255);
      textFont(normal);
      textSize(32);
      text("Statistics", 384, 24);
      textSize(16);
      textAlign(LEFT, TOP);
      text("Health: " + hp + " / " + hpMax, 333, 64);
      text("Gold: " + goldCount, 333, 96);
      text("Weapon: " + weapon + " (DMG: " + damage + ")", 333, 128);
      text("Armor: " + armor + " (DEF: " + defense + ")", 333, 160);
      text("Level: " + currentLevel, 333, 192);
      text("Exp: " + currentXP + " Next Level At: " + nextLevelXP, 333, 224);
      text("Strength: " + str, 333, 256);
      text("Agility: " + agi, 333, 288);
      text("Constitution: " + con, 333, 320);
      text("Damage w/ Weapon: " + totalDamage, 333, 352);
      text("Defense w/ Armor: " + totalDefense, 333, 384);
    } else if (showStatScreen == 'n') {
    
    }
  }
}
