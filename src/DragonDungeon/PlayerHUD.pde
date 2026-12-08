class PlayerHUD {
  int weaponLevel = 0;
  int armorLevel = 0;

  void display() {
    float boxW = 220;
    float boxX = width - boxW - 15; // 15px margin from the right edge

    fill(0, 0, 0, 180);
    stroke(255);
    strokeWeight(2);
    rect(boxX, 15, boxW, 115, 8);

    fill(255);
    textFont(normal);
    textSize(16);
    textAlign(LEFT, TOP);

    text("Health: " + hp + " / " + hpMax, boxX + 13, 25);
    text("Gold: " + goldCount, boxX + 13, 48);
    text("Weapon: +" + weaponLevel + " (DMG: " + damage + ")", boxX + 13, 71);
    text("Armor: +" + armorLevel + " (DEF: " + defense + ")", boxX + 13, 94);
  }
}
