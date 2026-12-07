package Lab05;

            public class Film {
                private String title;
                private int year;
                private int capacity;
                private int ticketsSold;

                Film(String title, int year, int capacity) {
                    this.title = title;
                    this.year = year;
                    this.capacity = capacity;
                }

                int seatsLeft() {
                    return capacity - ticketsSold;
                }

                void printSummary() {
                    IO.println(title + " (" + year + ") " + seatsLeft() + " Seats left");
                }

                boolean sellTickets(int n) {
                    if (n <= 0 || ticketsSold + n > capacity) {
                        IO.println("Cannot sell " + n + " tickets as there are not enough available. Please try again!");
                        return false;
        }
        else {
            ticketsSold += n;
            return true;
        }
    }

    String getTitle() {
        return title + " (" + year + ")";
    }

    int getTicketsSold() {
        return ticketsSold;
    }

}
