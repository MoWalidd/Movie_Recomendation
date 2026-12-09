
public class Main {

    public static void main(String[] args) {

        HashTableManager manager = new HashTableManager();

        MovieDatabase.loadMovies(manager);

        System.out.println("\n--- Search by Genre: Sci-Fi ---");

        for (Movie movie : manager.searchByGenre("Sci-Fi")) {
            System.out.println(movie.getTitle());
        }

        System.out.println("\n--- Search by Actor: Tom Cruise ---");

        for (Movie movie : manager.searchByActor("Tom Cruise")) {
            System.out.println(movie.getTitle());
        }
        System.out.println("\n--- Search by Genre: Horror ---");

for (Movie movie : manager.searchByGenre("Horror")) {
    System.out.println(movie.getTitle());
}
System.out.println("\n--- Search by Actor: Unknown Actor ---");

for (Movie movie : manager.searchByActor("Unknown Actor")) {
    System.out.println(movie.getTitle());
}
System.out.println("\n--- Case Insensitive Test ---");

for (Movie movie : manager.searchByGenre("SCI-FI")) {
    System.out.println(movie.getTitle());
}

for (Movie movie : manager.searchByActor("tom cruise")) {
    System.out.println(movie.getTitle());
}
System.out.println("\n--- Multiple Genre Test ---");

for (Movie movie : manager.searchByGenre("Action")) {
    System.out.println(movie.getTitle());
}
System.out.println("\n--- Multiple Actor Test ---");

for (Movie movie : manager.searchByActor("Robert Downey Jr.")) {
    System.out.println(movie.getTitle());
}
    }
}
