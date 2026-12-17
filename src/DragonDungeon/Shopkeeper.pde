//James Jia
class Shopkeeper {
  PImage Shop;
  PImage shopkeeper;
  PImage weapon;
  PImage armor;
  PImage flippers;
  PImage potion;
  PImage buyButton;
  boolean showBuyButton = false;
  boolean flippersVisible;
  String selectedItem = "";
  int itemPrice = 0;
  int weaponPrice, armorPrice, potionPrice;

  Shopkeeper() {
    Shop = loadImage("Shop.png");
    shopkeeper = loadImage("shopkeeper.png");
    weapon = loadImage("weapon.png");
    armor = loadImage("armor.png");
    potion = loadImage("potion.png");
    buyButton = loadImage("buyButton.png");
    flippers = loadImage("Flippers.png");
    weaponPrice = 150;
    armorPrice = 150;
    potionPrice = 100;
  }

  void display() {
    image(Shop, 137, 137);
    image(shopkeeper, 350, 213, 100, 100);
    image(weapon, 400, 138, 150, 100);
    image(armor, 450, 180, 120, 120);
    image(potion, 350, 140, 60, 60);
    
    if (flippersEquipped == false && switchPressed == true) {
      image(flippers, 200, 136);
      flippersVisible = true;
    }
    drawBubble();

    if (showBuyButton) {
      image(buyButton, width*1/3, 400, 120, 50);
    }
  }

  void drawBubble() {
    fill(255);
    stroke(0);
    strokeWeight(2);
    rect(480, 265, 160, 45, 8);
    fill(0);
    textSize(12);
    textAlign(LEFT, TOP);

    if (showBuyButton) {
      if (selectedItem == "Flippers") {
      if (elementalsKilled < 5) {
          text("Kill " + (5-elementalsKilled)+ " more elementals and I will sell", 488, 271, 144, 38);
        } else {text(selectedItem + ": " + itemPrice + " gold", 488, 273, 144, 35);}
      } else {
      text(selectedItem + ": " + itemPrice + " gold", 488, 273, 144, 35);
      }
    } else {
      text("Choose any one you like.", 488, 271, 144, 38);
    }
  }

  void checkClick() {
    // Check if the Buy button was clicked
    if (showBuyButton && mouseX >= width*1/3 && mouseX <= width*1/3 + 120 && mouseY >= 400 && mouseY <= 450) {
      buyItem();
      pressed.play();
      return;
    }
    
    // Item selection clicks
    if (mouseX >= 350 && mouseX <= 410 && mouseY >= 140 && mouseY <= 200) {
      toggleItem("Potion", potionPrice);
      pressed.play();
    } else if (mouseX >= 410 && mouseX <= 550 && mouseY >= 138 && mouseY <= 210) {
      toggleItem("Weapon", weaponPrice);
      pressed.play();
    } else if (mouseX >= 450 && mouseX <= 570 && mouseY >= 210 && mouseY <= 300) {
      toggleItem("Armor", armorPrice);
      pressed.play();
    } else if (mouseX >= 200 && mouseX <= 280 && mouseY >= 138 && mouseY <= 194 && flippersVisible == true) {
      toggleItem("Flippers", 250);
      pressed.play();
    }
  }
  void buyItem() {
    if (goldCount >= itemPrice) {
      goldCount -= itemPrice; // Decrease gold by price
      if (selectedItem.equals("Potion")) {
        potionCount++;
        potionPrice = int(potionPrice * 1.05);
      } else if (selectedItem.equals("Weapon")) {
        weaponUpdate = true;
        weaponPrice = int(weaponPrice * 1.15);
      } else if (selectedItem.equals("Armor")) {
        armorUpdate = true;
        armorPrice = int(armorPrice * 1.15);
      } else if (selectedItem.equals("Flippers")) {
        flippersEquipped = true;
        flippersVisible = false;
      }
      // Hide buy button after purchase
      showBuyButton = false;
      selectedItem = "";
      itemPrice = 0;
    }
  }
  void toggleItem(String item, int price) {
    if (selectedItem.equals(item) && showBuyButton) {
      showBuyButton = false;
      selectedItem = "";
      itemPrice = 0;
    } else {
      if (selectedItem == "Flippers") {
        if (elementalsKilled <= 5) {
          selectedItem = item;
          itemPrice = price;
          showBuyButton = true;
        } else {
      showBuyButton = false;
      selectedItem = "";
      itemPrice = 0;
        }
      } else {
        selectedItem = item;
        itemPrice = price;
        showBuyButton = true;
      }
    }
  }
}
