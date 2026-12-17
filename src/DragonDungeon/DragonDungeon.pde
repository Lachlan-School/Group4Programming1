import processing.sound.*;
SoundFile hurt, win, lose, pressed, background;
float x, y, runValue, runChance, runBlock;
String weapon, armor;
int tileX, tileY, currentTile, str, agi, con, hp, hpMax, damage, totalDamage, defense, totalDefense, tileCheck, onTile, rightTile, leftTile, upTile, downTile, potionCount, goldCount, holdRandom, damageModifier, damageDealt, currentWeapon, currentArmor, elementalsKilled, health, expValue, goldValue, damageValue, tempDamageValue;
boolean up, down, left, right, inBattle, decideMonster, mouseOverATK, mouseOverITEM, mouseOverRUN, mouseOverSTART, showShop, amDead, monsterDefeated, weaponUpdate, armorUpdate, levelUpdate, battleOver, buttonPressed, mouseOverLOAD, battlePause, stopBattle, flippersEquipped, onSwitch, switchDown, switchPressed, overSave;
PImage attackButton, itemButton, runButton, startButton, shopkeeperSpriteOverworld, screenFire, loadButton, saveButton;
char currentScreen = 'i';
char showStatScreen = 'a';
int screenShift = 0;
PFont Title, normal;
int currentXP = 0;
int nextLevelXP = 100;
int currentLevel = 1;
boolean doDelay = false;
int[] tileBiome = new int[736];
String[] weaponEquipped = new String[11];
String[] armorEquipped = new String[10];
Timer postBattle, attackBreak;
//Call the classes, including Overworld as an array to spawn all 736 tiles.
Character Player;
NewScreen Updater;
button presser;
MonsterEncounter monster;
Shopkeeper shopkeeper;
PlayerHUD hud;
Overworld[] tiles = new Overworld[736];
void setup() {
  Title = createFont("AlexBrush.ttf", 150);
  normal = createFont("Roboto.ttf", 30);
  screenFire = loadImage("ScreenFire.png");
  //Set up the window size, background and other universal variables
  size(1024, 736);
  background(#34CE3D);
  inBattle = false;
  showShop = false;
  monsterDefeated = false;
  buttonPressed = false;
  switchPressed = false;
  onSwitch = false;
  hurt = new SoundFile(this, "DamageToEnemy.wav");
  win = new SoundFile(this, "YouWin.wav");
  pressed = new SoundFile(this, "PressButton.wav");
  background = new SoundFile(this, "River.mp3");
  //background.play();
 // background.loop(); 
  shopkeeperSpriteOverworld = loadImage("shopkeeperSpriteOverworld.png");
  //Setup the classes from other tabs, with a for loop to make all 736 of the tiles.
  Player = new Character();
  presser = new button();
  Updater = new NewScreen();
  monster = new MonsterEncounter();
  shopkeeper = new Shopkeeper();
  hud = new PlayerHUD();
  postBattle = new Timer(850);
  attackBreak = new Timer(300);
  goldCount = 200;
  weaponEquipped[0] = "rustyDagger";
  weaponEquipped[1] = "ironDagger";
  weaponEquipped[2] = "steelDagger";
  weaponEquipped[3] = "ironShortsword";
  weaponEquipped[4] = "steelShortsword";
  weaponEquipped[5] = "ironLongsword";
  weaponEquipped[6] = "steelLongsword";
  weaponEquipped[7] = "fireEnchantedLongsword";
  weaponEquipped[8] = "iceEnchantedLongsword";
  weaponEquipped[9] = "lightningEnchantedLongsword";
  weaponEquipped[10] = "elementalEnchantedLongsword";
  armorEquipped[0] = "leatherTunic";
  armorEquipped[1] = "leatherArmor";
  armorEquipped[2] = "chainmail";
  armorEquipped[3] = "ironChestplate";
  armorEquipped[4] = "ironArmor";
  armorEquipped[5] = "steelChestplate";
  armorEquipped[6] = "steelArmor";
  armorEquipped[7] = "thornsEnchantedArmor";
  armorEquipped[8] = "protectionEnchantedArmor";
  armorEquipped[9] = "masterEnchantedArmor";
  for (int i = 0; i<tiles.length; i++) {
    tileX = i;
    for (int j = 0; j< tileX; j++) {
      if (tileX >=32) {
        tileX = tileX-32;
      }
    }
    tileX *= 32;
    tileY = i/32;
    tileY = int(tileY);
    tileY *= 32;
    tileCheck = i-tileY;
    if (i == 673) {
      tiles[i] = new Overworld(tileX, tileY, i, 19, true, 'n');
      tileBiome[i] = 19;  
    } else  if (i == 33) {
      tiles[i] = new Overworld(tileX, tileY, i, 18, false, 'n');
      tileBiome[i] = 18;
    } else  if (i == 62) {
      tiles[i] = new Overworld(tileX, tileY, i, 27, true, 'n');
      tileBiome[i] = 27;
    } else if (tileCheck == 0 || tileCheck == 31 || tileY == 0 || tileY == 704) {
      tiles[i] = new Overworld(tileX, tileY, i, 7, false, 'm');
      tileBiome[i] = 7;
    } else if (tileCheck == 25) {
      tiles[i] = new Overworld(tileX, tileY, i, 16, false, 'w');
      tileBiome[i] = 16;
    } else if (tileCheck == 26) {
      tiles[i] = new Overworld(tileX, tileY, i, 12, false, 'w');
      tileBiome[i] = 12;
    } else if (tileCheck >= 27 && tileCheck <= 30) {
      tiles[i] = new Overworld(tileX, tileY, i, 2, true, 'f');
      tileBiome[i] = 2;
    } else {
      holdRandom = 1;
      holdRandom = int(random(0, 1.99999999999));
      tiles[i] = new Overworld(tileX, tileY, i, holdRandom, true, 'g');
      tileBiome[i] = 0;
    }
  }
}
void draw() {
  background(#34CE3D);
  presser.buttonChange();
  if (amDead == true && currentScreen == 'i') {
    currentScreen = 'i';
    amDead = false;
    rebirth();
  }
  tileCheck();
  //This code comes partially from the assignment "Bring your project to life.
  if (currentScreen == 'i') {
  } else {
    drawOverworld();
  }

  decideScreen();
  if (currentScreen == 'c') {
    characterMove();
  } else if (currentScreen == 'b') {
    //Lachlan was responsible for drawBattle and most of the entry method, including the
    drawBattle();
  } else if (currentScreen == 's') {
    drawShop();
  } else if (currentScreen == 'i') {
    drawStart();
  } else if (currentScreen == 'f') {
  } else if (currentScreen == 'd') {
    saveGame();
  }
  if (currentScreen != 'i') {
    hud.display();
  }
  updateEquipment();
  updateStatistics();
}
void rebirth () {
  hp = hpMax;
  x=512;
  y=352;
}
void tileCheck () {
  if (onTile == 673 && switchPressed == false || switchDown == true) {
    tiles[377].tileForm =21;
    tileBiome[377] = 21;
    tiles[377].isPassable = true;
    tiles[377].biome = 'g';
    tiles[377].tileImage=loadImage("BeachCenter.png");
    tiles[378].tileForm =21;
    tileBiome[378] = 21;
    tiles[378].isPassable = true;
    tiles[377].biome = 'g';
    tiles[378].tileImage=loadImage("BeachCenter.png");
    tiles[345].tileForm = 25;
    tileBiome[345] = 25;
    tiles[345].tileImage=loadImage("BeachSW.png");
    tiles[346].tileForm = 26;
    tileBiome[346] = 26;
    tiles[346].tileImage=loadImage("BeachSE.png");
    tiles[409].tileForm = 23;
    tileBiome[409] = 23;
    tiles[409].tileImage=loadImage("BeachNW.png");
    tiles[410].tileForm = 24;
    tileBiome[410] = 24;
    tiles[410].tileImage=loadImage("BeachNE.png");
    tiles[673].tileForm =20;
    tileBiome[673] = 20;
    tiles[673].tileImage=loadImage("FloorSwitchDown.png");
    switchPressed = true;
    switchDown = false;
  }
}
void updateEquipment() {
  if (armorUpdate == true) {
    Player.armorIncrease();
    armorUpdate = false;
  }
  if (weaponUpdate == true) {
    Player.weaponIncrease();
    weaponUpdate = false;
  }
}
void updateStatistics() {
  Player.statUpdate();
}
void overworldShift() {
 Updater.changeTiles(screenShift);
}
void decideScreen() {
  if (currentScreen == 'd') {
  } else if (currentScreen == 'i') {
  } else if (showShop == true) {
    currentScreen = 's';
  } else if (inBattle == true) {
    currentScreen = 'b';
  } else if (hp <= 0) {
    currentScreen = 'i';
  } else {
    currentScreen = 'c';
  }
}
void drawBattle() {
  monster.display();
  presser.display();
  presser.mouseOver(mouseX, mouseY);
  if (doDelay == true) {
    postBattle.start();
    doDelay = false;
    monsterDefeated = true;
  }
  if (postBattle.isFinished()) {
    inBattle = false;
    currentScreen = 'c';
    if (hp <= 0) {
      amDead = true;
    }
  }
  if (stopBattle == true) {
    attackBreak.start();
    stopBattle = false;
    battlePause = true;
  }
  if (attackBreak.isFinished()) {
    monster.monsterTurn();
    battlePause = false;
  }
}
void drawOverworld() {
  for (int i = 0; i<tiles.length; i++) {
    tiles[i].display();
  }
  image(shopkeeperSpriteOverworld, 32, 32);
}
void drawShop() {
  shopkeeper.display();
}
void drawStart() {
  background(0);
  image(screenFire, 0, 0);
  fill(255);
  textFont(Title);
  mouseOverStart(mouseX, mouseY);
  mouseOverLoad(mouseX, mouseY);
  text("Dragon Dungeon", 50, 100);
  textFont(normal);
  textSize(50);
  image(loadButton, 384, 512);
  image(startButton, 384, 256);
}
void mouseOverStart (float tempX, float tempY) {
  if (tempX >= 384 && tempX <= 640 && tempY >= 256 && tempY <= 384) {
    startButton = loadImage("startButtonDown.png");
    mouseOverSTART = true;
  } else {
    startButton = loadImage("startButton.png");
    mouseOverSTART = false;
  }
}
void mouseOverLoad (float tempX, float tempY) {
  if (tempX >= 384 && tempX <= 640 && tempY >= 512 && tempY <= 640) {
    loadButton = loadImage("loadButtonDown.png");
    mouseOverLOAD = true;
  } else {
    loadButton = loadImage("LoadButton.png");
    mouseOverLOAD = false;
  }
}
void characterMove () {
  Player.display(up, down, left, right);
  up = false;
  down = false;
  left = false;
  right = false;
}
void mouseOverSave (float tempX, float tempY) {
  if (tempX>= 384 && tempX <= 640 && tempY >= 200 && tempY <= 328) {
    saveButton = loadImage("saveButtonDown.png");
    overSave = true;
  } else {
    saveButton = loadImage("SaveButton.png");
    overSave = false;
  }
}
void saveGame () {
  image(saveButton, 384, 200);
  mouseOverSave(mouseX, mouseY);
}
void mouseReleased() {
  if (currentScreen == 'i' && mouseOverSTART == true) {
    currentScreen = 'c';
    pressed.play();
  } else if (currentScreen == 'i' && mouseOverLOAD == true) {
    loadFiles();
    pressed.play();
  } else if (currentScreen == 's') {
    shopkeeper.checkClick();
  } else if (overSave == true && currentScreen == 'd') {
    String[] save = {"" + hpMax, ""+ str, ""+agi, ""+con, ""+damage, ""+defense, weapon, armor, ""+currentXP, ""+currentLevel, "" + nextLevelXP, ""+goldCount, ""+elementalsKilled, ""+currentWeapon, ""+currentArmor, ""+switchPressed, ""+totalDefense, ""+totalDamage, ""+flippersEquipped, "" + shopkeeper.weaponPrice, ""+shopkeeper.armorPrice, ""+shopkeeper.potionPrice};
    saveStrings("save.txt", save);
    print("game saved");
    pressed.play();
  } else if (currentScreen == 'b') {
    if (battleOver == false || battlePause == false) {
      if (mouseOverATK == true) {
        monster.attack();
        pressed.play();
      } else if (mouseOverITEM == true) {
        monster.item();
        pressed.play();
      } else if (mouseOverRUN == true) {
        monster.run();
        pressed.play();
      }
    }
  }
}
void loadFiles() {
  String[] load = loadStrings("save.txt");
  hpMax = int(load[0]);
  hp = hpMax;
  str = int(load[1]);
  agi = int(load[2]);
  con = int(load[3]);
  damage = int(load[4]);
  defense = int(load[5]);
  weapon = load[6];
  armor = load[7];
  currentXP = int(load[8]);
  currentLevel = int(load[9]);
  nextLevelXP = int(load[10]);
  goldCount = int(load[11]);
  elementalsKilled = int(load[12]);
  currentWeapon = int(load[13]);
  currentArmor = int(load[14]);
  switchDown = boolean(load[15]);
  totalDefense = int(load[16]);
  totalDamage = int(load[17]);
  flippersEquipped = boolean(load[18]);
  shopkeeper.weaponPrice = int(load[19]);
  shopkeeper.armorPrice = int(load[20]);
  shopkeeper.potionPrice = int(load[21]);

  print(" Load Successful ");
}
void keyPressed() {
  if (inBattle == false) {
    if (key == 'w' || key == 'W') up = true;
    if (key == 's' || key == 'S') down = true;
    if (key == 'a' || key == 'A') left = true;
    if (key == 'd' || key == 'D') right = true;
    if (key == 'f' || key == 'F') {
    
        if (showStatScreen == 'a'&& currentScreen == 'c' || currentScreen == 'f') {
        showStatScreen = 'f';     
        currentScreen = 'f';
        } else if (showStatScreen == 'a' && currentScreen != 'c' && currentScreen != 'f') {
        showStatScreen = 'n';
        } else if(showStatScreen == 'f' && currentScreen == 'c' || currentScreen == 'f') {
          showStatScreen = 'n';
        } else {
        showStatScreen = 'a';
        }
    }
  }

    if (key == 'l') {
      if (currentScreen == 'd') {
        currentScreen = 'c';
      } else {
        currentScreen = 'd';
      }
    }
    if ((key == 'q' || key == 'Q') && inBattle == false && ((upTile == 33 )||( leftTile == 33))) {
      showShop = !showShop;
    }
  }
