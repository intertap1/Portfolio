class KOData {
  KOEvent[] events;
  KOTotal[] totalEvent;
  KOData() {
    loadData();
  }
  // Reference: https://processing.org/examples/loadsavetable.html
  void loadData() {
    Table data = loadTable("Data.csv", "header");
    events = new KOEvent[data.getRowCount()];
    rowCount = 0;
    for (TableRow row : data.rows()) {
      int match = row.getInt("match");
      int order = row.getInt("order");
      String attacker = row.getString("attacker");
      String defender = row.getString("defender");
      boolean myKO = row.getString("myKO").equals("TRUE");

      events[rowCount] = new KOEvent (
        match,
        order,
        attacker,
        defender,
        myKO
        );
      rowCount++;
    }
    Table totalData = loadTable("TotalCount.csv", "header");
    totalEvent = new KOTotal[totalData.getRowCount()];
    rowCount = 0;
    for (TableRow row : totalData.rows()) {
      int id = row.getInt("id");
      String pokemon = row.getString("pokemon");
      int count = row.getInt("count");
      String hexColorOne = row.getString("hexColorOne");
      String hexColorTwo = row.getString("hexColorTwo");
      boolean attacking = row.getString("attacking").equals("TRUE");
      totalEvent[rowCount] = new KOTotal (
        id,
        pokemon,
        count,
        hexColorOne,
        hexColorTwo,
        attacking
        );
      rowCount++;
    }
  }
  KOEvent[] getEvents() {
    return events;
  }
  KOTotal[] getTotalEvent() {
    return totalEvent;
  }
}
