public class BookShelf {

    public static void main(String[] args) {

        // TODO 5: create two Book objects, call describe() on each,
        Book book1 = new Book("Java Basics","J. Smith",350);
        Book book2 = new Book("Quick Guide","A. Khan",120);
        book1.describe();
        book2.describe();
        //         then print whether each one is long.
        IO.println("Is book 1 long?" + book1.isLong());
        IO.println("Is book 2 long?" + book2.isLong());

    }

}