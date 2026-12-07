HashMap<Integer, Float> dataX = new HashMap<Integer, Float>();
HashMap<Integer, Float> dataY = new HashMap<Integer, Float>();

class KOTotal {
  int id;
  String pokemon;
  int count;
  String hexColorOne;
  String hexColorTwo;
  Boolean attacking;

  KOTotal (int id, String p, int c, String hCO, String hCT, boolean a) {
    this.id = id;
    pokemon = p;
    count = c;
    hexColorOne = hCO;
    hexColorTwo = hCT;
    attacking = a;
  }

  void displayButterflys(int id, int stage) { // Randomises values and handles which set to display
    float posX = dataX.get(id);
    float posY = dataY.get(id);
    posX += random(-5, 5);
    posY += random(-5, 5);
    if (posX > 1900) {
      posX -= 50;
    }
    if (posX < 0) {
      posX += 50;
    }
    if (posY > 960) {
      posY -= 50;
    }
    if (posY < 0) {
      posY += 50;
    }
    if (stage == 0) {
      textSize(24);
    text("Press 'A' for attackers and 'D' for defenders. 'R' randomises positions",width/2-300,height/2);
      }
    else if (stage == 1 && attacking) {
      dataX.put(id, posX);
      dataY.put(id, posY);
      displayButterfly(posX, posY, hexColorOne, hexColorTwo, count);
    } else if (stage == 2 && !attacking) {
      dataX.put(id, posX);
      dataY.put(id, posY);
      displayButterfly(posX, posY, hexColorOne, hexColorTwo, count);
    }
  }
  void setupHash(int id) {
    float randomX = random(1900);
    float randomY = random(960);
    dataX.put(id, randomX);
    dataY.put(id, randomY);
  }
  void displayButterfly(float posX, float posY, String hexColorOne, String hexColorTwo, int count) { // Sets the Outline and Color to the hex codes and creates the matrix
    stroke(lerpColor(splitHex(hexColorOne), splitHex(hexColorTwo), 0.5));
    fill(lerpColor(splitHex(hexColorOne), splitHex(hexColorTwo), 1));
    pushMatrix();
    translate(posX, posY);
    scale(setSize(count));
    triangle(0, 0, -25, -50, -25, -15);
    triangle(0, 0, 50, -50, 35, -5);
    triangle(0, 0, -20, -10, -7, 25);
    triangle(0, 0, 25, -3, 30, 30);
    popMatrix();
  }
  int splitHex(String hexColor) { // Splits the hex using substrings to turn it into RGB
    boolean complete = false;
    int i = 1;
    int gradient = 0;
    int colorHolderOne = 0;
    int colorHolderTwo = 0;
    int colorHolderThree = 0;
    while (!complete && i < 6 ) {
      if (hexColor.equalsIgnoreCase("N/A")) {
        return -1;
      }
      if (i == 1) {
        colorHolderOne = unhex(hexColor.substring(0, 1)) * 16 + unhex(hexColor.substring(1, 2));
        println(hexColor.substring(i, i));
      }
      if (i == 3) {
        colorHolderTwo = unhex(hexColor.substring(2, 3)) * 16 + unhex(hexColor.substring(3, 4));
      }
      if (i == 5) {
        colorHolderThree = unhex(hexColor.substring(4, 5)) * 16 + unhex(hexColor.substring(5, 6));
      }
      i += 2;
    }
    gradient = color(colorHolderOne, colorHolderTwo, colorHolderThree);
    return gradient;
  }
  float setSize(int count) { // Scales based on count amount 
    float scale = map(count, 1, 91, 0.3, 1.4);
    return scale;
  }
}
