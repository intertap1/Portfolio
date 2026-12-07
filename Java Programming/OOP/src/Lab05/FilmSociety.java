package Lab05;

public class FilmSociety {

    private String name;

    private Film[] films = new Film[10];

    private int count = 0;

    public FilmSociety(String name) {

        this.name = name;

    }

    public void addFilm(Film f) {

        // TODO: if full, print a message; otherwise store f and count++
        if (count == 9) {
            IO.println("Full.");
        } else {
            films[count] = f;
            count++;
        }
    }

    public int totalTicketsSold() {

        int total = 0;

        // TODO: loop i from 0 to count - 1
        for (int i = 0; i <= count-1; i++) {
            total += films[i].getTicketsSold();
        }
        return total;

    }

    public void printReport() {

        // TODO print the society name, each film's summary and the total.
        IO.println("=== " + name + " ===");
        for (int i = 0; i <= count-1; i++) {
            IO.println(films[i].getTitle() + ": " + films[i].getTicketsSold() + " sold, " + films[i].seatsLeft() + " seats left");
        }
        IO.println("Total tickets sold: " + totalTicketsSold());
    }


}