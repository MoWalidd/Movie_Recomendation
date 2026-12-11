
public class Main {

    public static void main(String[] args) {

        // Create search history
        SearchHistory history = new SearchHistory();

        // Create HashTableManager
        HashTableManager manager = new HashTableManager(history);

        // Load movies from database
        MovieDatabase.loadMovies(manager);


        // Test Search by Title
        System.out.println("\n--- Search by Title: Spider ---");

        for (Movie movie : manager.searchByTitle("Spider")) {
            System.out.println(movie.getTitle());
        }


        // Test Search by Genre
        System.out.println("\n--- Search by Genre: Sci-Fi ---");

        for (Movie movie : manager.searchByGenre("Sci-Fi")) {
            System.out.println(movie.getTitle());
        }


        // Test Search by Actor
        System.out.println("\n--- Search by Actor: Tom Cruise ---");

        for (Movie movie : manager.searchByActor("Tom Cruise")) {
            System.out.println(movie.getTitle());
        }


        // Test Recommendations
        System.out.println("\n--- Recommended Movies ---");

        for (Movie movie :
                RecommendationEngine.getRecommendations(history, manager)) {

            System.out.println(movie.getTitle());
        }
    }
}
