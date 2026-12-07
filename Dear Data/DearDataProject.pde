int rowCount;
int totalPages = 6;
int dataPage = 0;
int stage = 0;
KOEvent[] events;
KOTotal[] totalEvents;
KOGraph graph;
KOData data;


void setup() {
  size(1900, 960);
  data = new KOData();
  events = data.getEvents();
  totalEvents = data.getTotalEvent();
  graph = new KOGraph();
  for (KOTotal totalEvent : totalEvents) {
    totalEvent.setupHash(totalEvent.id);
  }
}

void draw() {
  frameRate(60);
  graph.drawData(events, totalEvents, dataPage, stage);
};



void mousePressed() {
  graph.getMatchOrder(mouseX, mouseY, dataPage);
}
  void keyPressed() {
    if (keyCode == RIGHT && dataPage < totalPages) {
      dataPage++;
    }

    if (keyCode == LEFT && dataPage > 0) {
      dataPage--;
    }
    if (key == 'a') {
      stage = 1;
    } else if (key == 'd') {
      stage = 2;
    } else {
      stage = 0;
    }
    if (key == 'r') {
      for (KOTotal totalEvent : totalEvents) {
        totalEvent.setupHash(totalEvent.id);
      }
    }
  }
