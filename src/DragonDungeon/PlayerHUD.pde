//James Jia & Lachlan Wayment
class PlayerHUD {
  void display() {
    float boxW = 250;
    float boxX = width - boxW - 15; // 15px margin from the right edge

    fill(0, 0, 0, 200);
    stroke(255);
    strokeWeight(2);
    rect(boxX, 15, boxW, 150, 8);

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
  }
}
