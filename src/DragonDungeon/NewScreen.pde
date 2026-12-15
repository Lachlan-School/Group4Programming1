//Lachlan Wayment

class NewScreen {

{}

NewScreen(int tileShift) {}
for (int i = 0; i<tiles.length; i++) {
if (tileShift == 0) {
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
      tiles[i].tileForm = 19;
      tiles[i].isPassable = true;
      tiles[i].biome = 'n';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 19;  
    } else  if (i == 33) {
      tiles[i].tileForm = 18;
      tiles[i].isPassable = false;
      tiles[i].biome = 'n';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 18;
    } else  if (i == 62) {
      tiles[i].tileForm = 27;
      tiles[i].isPassable = true;
      tiles[i].biome = 'n';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 27;
    } else if (tileCheck == 0 || tileCheck == 31 || tileY == 0 || tileY == 704) {
      tiles[i].tileForm = 7;
      tiles[i].isPassable = false;
      tiles[i].biome = 'm';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 7;
    } else if (tileCheck == 25) {
      tiles[i].tileForm = 16;
      tiles[i].isPassable = false;
      tiles[i].biome = 'w';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 16;
    } else if (tileCheck == 26) {
      tiles[i].tileForm = 12;
      tiles[i].isPassable = false;
      tiles[i].biome = 'w';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 12;
    } else if (tileCheck >= 27 && tileCheck <= 30) {
      tiles[i].tileForm = 2;
      tiles[i].isPassable = true;
      tiles[i].biome = 'f';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 2;
    } else {
      holdRandom = 1;
      holdRandom = int(random(0, 1.99999999999));
      tiles[i].tileForm = holdRandom;
      tiles[i].isPassable = true;
      tiles[i].biome = 'g';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 0;
    }
  } else if (tileShift == 1) {
      tiles[i].tileForm = 22;
      tiles[i].isPassable = false;
      tiles[i].biome = 'n';
      tiles[i].tileImage=loadImage(tileType[overworld.tileForm] + ".png");
      tileBiome[i] = 22;
    }
    }
}
