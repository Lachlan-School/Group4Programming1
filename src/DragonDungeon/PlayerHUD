class PlayerHUD {
  int weaponLevel = 0;
  int armorLevel = 0;

  void display() {
    // Draw a semi-transparent stats box in the top-left corner
    fill(0, 0, 0, 180);
    stroke(255);
    strokeWeight(2);
    rect(15, 15, 220, 115, 8);

    // Draw the variable text
    fill(255);
    textFont(normal);
    textSize(16);
    textAlign(LEFT, TOP);

    text("Health: " + hp + " / " + hpMax, 28, 25);
    text("Gold: " + goldCount, 28, 48);
    text("Weapon: +" + weaponLevel + " (DMG: " + damage + ")", 28, 71);
    text("Armor: +" + armorLevel + " (DEF: " + defense + ")", 28, 94);
  }
}
