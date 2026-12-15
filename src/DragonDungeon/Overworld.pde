//Lachlan Wayment

class Overworld {
  //Member Variables
  int x, y, tileID, tileForm;
  boolean isPassable;
  char biome;
  PImage tileImage;
  String[] tileType = new String[28];
  //This will let me set up all of the different images that the tiles will use.
  void loadTiles() {
    tileType[0] = "Grass01";
    tileType[1] = "Grass02";
    tileType[2] = "Trees01";
    tileType[3] = "Trees02";
    tileType[4] = "Brick01";
    tileType[5] = "Brick02";
    tileType[7] = "Mountains01";
    tileType[6] = "Mountains02";
    tileType[8] = "Water01";
    tileType[9] = "Water02";
    tileType[10] = "BeachN01";
    tileType[11] = "BeachN02";
    tileType[12] = "BeachE01";
    tileType[13] = "BeachE02";
    tileType[14] = "BeachS01";
    tileType[15] = "BeachS02";
    tileType[16] = "BeachW01";
    tileType[17] = "BeachW02";
    tileType[18] = "ClericTile";
    tileType[19] = "FloorSwitch01";
    tileType[20] = "FloorSwitchDown";
    tileType[21] = "BeachCenter";
    tileType[22] = "OutOfBounds";
    tileType[23] = "BeachNW";
    tileType[24] = "BeachNE";
    tileType[25] = "BeachSW";
    tileType[26] = "BeachSE";
    tileType[27] = "Stairs";
  }
  {
    loadTiles();
  }
  //Constructor
  Overworld(int x, int y, int tileID, int tileForm, boolean isPassable, char biome) {
    this.x = x;
    this.y = y;
    this.tileID = tileID;
    this.tileForm = tileForm;
    this.isPassable = isPassable;
    this.biome = biome;
    tileImage=loadImage(tileType[tileForm] + ".png");
  }
  //Member Method
  void display() {
    image(tileImage, x, y);
    textSize(10);
    //A function to help us visualize which tile is which
    //text(tileID, x+10, y+10);
  }
}
