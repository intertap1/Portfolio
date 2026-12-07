int posX;
class KOEvent {
  int match;
  int order;
  String attacker;
  String defender;
  boolean myKO;


  KOEvent (int m, int o, String a, String d, boolean allyKO) {
    match = m;
    order = o;
    attacker = a;
    defender = d;
    myKO = allyKO;
  }


  void display() {
    int pageMatch = match - ((dataPage-2)*25);
    int monGap = order * 90;
    int spacing = (width - 80) / 25;
    int posY = ((0+80) + monGap);
    graph.setupGraph();
    if (dataPage == 1) {
      posX = 40 + (pageMatch) * spacing;
    } else {
      posX = 40 + (pageMatch) * spacing;
    }
    if (!myKO) {
      fill(10);
      noStroke();
      circle(posX, posY, 15);
      fill(204, 102, 0);
      circle(posX, (posY+60), 15);
      fill(10);
    } else {
      fill(204, 102, 0);
      noStroke();
      circle(posX, posY, 15);
      fill(10);
      circle(posX, (posY+60), 15);
    }
    graph.drawArrow(posX, posY+30, myKO);
    fill(255);
    text(match, posX, 940);
  }
  void displayHeatMap(int match) { // Displays Page 2
    strokeWeight(2);
    float endY = map(calculateKOs(match), 0, 8, 840, 200);
    int endX = 40 + (width-80)/100 * (match - ((dataPage-1)*25));
    float startY = map(calculateKOs(match-1), 0, 8, 840, 200);
    int startX = 40 + (width-80)/100 * ((match-1) - ((dataPage-1)*25));
    fill(10);
    setGradient(startX, startY, endY, endX);
  }
  int calculateKOs(int m) {
    int KOAmount = 0;
    for (KOEvent event : events) {
      if (event.match == m) {
        KOAmount++;
      }
    }
    return KOAmount;
  }
  // Base Idea: https://processing.org/examples/lineargradient.html
  void setGradient (int startX, float startY, float endY, int endX) {
    float parts = 100.0;
    int gradient;
    for (int i = 0; i <= parts; i++) {
      // If i is set to float in the "for" statement, axis messes up
      float part1 = i / (float) parts;
      float part2 = (i+1) / (float) parts;
      // lerp() - Calculates a number between two numbers at a specific increment.
      float posXOne = lerp(startX, endX, part1);
      float posYOne = lerp(startY, endY, part1);
      float posXTwo = lerp(startX, endX, part2);
      float posYTwo = lerp(startY, endY, part2);
      float amp = map(posYOne, 40, 1080, 0.0, 1.0);
      // Self Note: Blue - (0,82,255), Red - (255,0,0), Orange - (255,128,0)
      gradient = lerpColor(color(255, 0, 0), color(0, 82, 255), amp);
      stroke(gradient);

      line(posXOne, posYOne, posXTwo, posYTwo);
      // Gap of 18 on X, Gap of 77 on Y
    }
  }
  void drawGrid() {
    for (int i = 0; i <= 8; i++) {
      float gridY = map(i, 0, 8, 840, 200);
      if (i <= 8) {
        stroke(255, 255, 255);

        text(i, 20, gridY);
        stroke(255, 255, 255, 1f);
        line (40, gridY, 1880, gridY);
      }
    }
    fill(0);
    noStroke();
    for (int i = 0; i <= 100; i++) {
      text(i, (40 + ((width - 80) / 100.0) * i), 940);
    }
  }
  
}
