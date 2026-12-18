//Lachlan Wayment

class NewScreen {
     int tileShift;
      NewScreen() { 
tileShift = 0;
}
  void changeTiles(int tileShift) {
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
        if (tileShift == 0) {
        if (i == 673) {
          tiles[i].tileForm = 19;
          tiles[i].isPassable = true;
          tiles[i].biome = 'n';
          tiles[i].tileImage=loadImage("floorSwitch01.png");
          tileBiome[i] = 19;
        } else if (i == 33) {
          tiles[i].tileForm = 18;
          tiles[i].isPassable = false;
          tiles[i].biome = 'n';
          tiles[i].tileImage=loadImage("ClericTile.png");
          tileBiome[i] = 18;
        } else if (i == 62) {
          tiles[i].tileForm = 27;
          tiles[i].isPassable = true;
          tiles[i].biome = 'n';
          tiles[i].tileImage=loadImage("Stairs.png");
          tileBiome[i] = 27;
        } else if (tileCheck == 0 || tileCheck == 31 || tileY == 0 || tileY == 704) {
          tiles[i].tileForm = 7;
          tiles[i].isPassable = false;
          tiles[i].biome = 'm';
          tiles[i].tileImage=loadImage("Mountains01.png");
          tileBiome[i] = 7;
        } else if (tileCheck == 25) {
          tiles[i].tileForm = 16;
          tiles[i].isPassable = false;
          tiles[i].biome = 'w';
          tiles[i].tileImage=loadImage("BeachW01.png");
          tileBiome[i] = 16;
        } else if (tileCheck == 26) {
          tiles[i].tileForm = 12;
          tiles[i].isPassable = false;
          tiles[i].biome = 'w';
          tiles[i].tileImage=loadImage("BeachE01.png");
          tileBiome[i] = 12;
        } else if (tileCheck >= 27 && tileCheck <= 30) {
          tiles[i].tileForm = 2;
          tiles[i].isPassable = true;
          tiles[i].biome = 'f';
          tiles[i].tileImage=loadImage("Trees01.png");
          tileBiome[i] = 2;
        } else {
          holdRandom = 1;
          holdRandom = int(random(0, 1.99999999999));
          tiles[i].tileForm = holdRandom;
          tiles[i].isPassable = true;
          tiles[i].biome = 'g';
          if(holdRandom == 0) {
          tiles[i].tileImage=loadImage("Grass01.png");
          } else {
          tiles[i].tileImage=loadImage("Grass02.png");
          }
          tileBiome[i] = 0;
        }
      } else if (tileShift == 1) {
          if(tileCheck <= 4 && tileCheck >= 26 && tileY <= 128 && tileY >= 608) {
        tiles[i].tileForm = 22;
        tiles[i].isPassable = false;
        tiles[i].biome = 'n';
        tiles[i].tileImage=loadImage("OutOfBounds.png");
        tileBiome[i] = 22;
        } else  if (i == 133){
           tiles[i].tileForm = 33;
        tiles[i].isPassable = false;
        tiles[i].biome = 'n';
        tiles[i].tileImage=loadImage("WallNW.png");
        tileBiome[i] = 33;
          }
      }
    }
  }
}

