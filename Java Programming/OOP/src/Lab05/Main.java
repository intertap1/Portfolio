package Lab05;

public class Main {
    public static void main(String[] args) {
        Film f1 = new Film("Paddington",2014,50);
        // TODO: create f2 for "Inside Out" (2015) Capacity: 40
        Film f2 = new Film("Inside Out",2015,40);
        // TODO: print "Paddington (2014)" and Inside Out (2015)"
        f1.printSummary();
        f2.printSummary();

        // Film f3 = new Film(); java: constructor Film in class Lab05.Film cannot be applied to given types;
        // Error given as it is trying to assign the film constructor without enough variables

        // TODO: sell 12 Paddington tickets and 30 Inside Out tickets, try to sell 15 more Inside Out tickets and -3 Paddington tickets, then print the report.
        f1.sellTickets(12);
        f2.sellTickets(30);
        f2.sellTickets(15);
        f1.sellTickets(-3);
        FilmSociety city = new FilmSociety("City");
        city.addFilm(f1);
        city.addFilm(f2);
        city.printReport();
    }
}
