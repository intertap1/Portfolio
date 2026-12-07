public class Book {



    // TODO 1: fields  title (String), author (String), pages (int)
    String title;
    String author;
    int pages;

    Book(String title,String author,int pages) {
        this.title = title;
        this.author = author;
        this.pages = pages;
    }

    void describe() {
        IO.println(title + " by " + author + " (N " + pages + ")");
    }

    // TODO 3: method describe() that prints:  Title by Author (N pages)
    boolean isLong() {
        if (pages > 300) {
            return true;
        } else {
            return false;
        }
    }

}