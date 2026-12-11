
import java.util.ArrayList;
import java.util.HashMap;
import java.util.Set;

public class HashTableManager {

    private HashMap<String, ArrayList<Movie>> genreMap;
    private HashMap<String, ArrayList<Movie>> actorMap;
    private ArrayList<Movie> allMovies;

    // Search History
    private SearchHistory history;

    // Constructor
    public HashTableManager(SearchHistory history) {
        genreMap = new HashMap<>();
        actorMap = new HashMap<>();
        allMovies = new ArrayList<>();
        this.history = history;
    }

    // Add movie
    public void addMovie(Movie movie) {

        allMovies.add(movie);

        for (String genre : movie.getGenres()) {
            genreMap.putIfAbsent(genre.toLowerCase(), new ArrayList<>()); // لو مش موجوده هنكريت genere جديده
            genreMap.get(genre.toLowerCase()).add(movie);
        }

        for (String actor : movie.getActors()) {
            actorMap.putIfAbsent(actor.toLowerCase(), new ArrayList<>());
            actorMap.get(actor.toLowerCase()).add(movie);
        }
    }

    public ArrayList<Movie> searchByGenre(String genre) {

        history.addGenreSearch(genre); // تسجيل ال genre الي المستخدم بحث عنها

        if (genreMap.containsKey(genre.toLowerCase())) { // استخدمت هنا دالة contains الي هي بتتشك هل ال key ده موجود ولا لأ
            return genreMap.get(genre.toLowerCase());
        }

        return new ArrayList<Movie>();
    }

    // Search by actor هنا نفس فكرة ال genre بس المره دي للمثل
    public ArrayList<Movie> searchByActor(String actor) {

        history.addActorSearch(actor); // تسجيل اسم الممثل الي المستخدم بحث عنه

        if (actorMap.containsKey(actor.toLowerCase())) {
            return actorMap.get(actor.toLowerCase()); // هتجيب ال values المربوطه باسم ال key الي هي هتكون arraylist مثلا
        }

        return new ArrayList<Movie>();
    }

    // Search by title
    public ArrayList<Movie> searchByTitle(String title) {

        ArrayList<Movie> results = new ArrayList<>();

        for (Movie movie : allMovies) {

            if (movie.getTitle().toLowerCase().contains(title.toLowerCase())) {

                results.add(movie);
                history.addMovieSearch(movie);
            }
        }

        return results;
    }

    // Remove
    public void removeMovie(Movie movie) {

        for (String actor : movie.getActors()) {
            ArrayList<Movie> movieList = actorMap.get(actor.toLowerCase());

            if (movieList != null) {
                movieList.remove(movie);
            }
        }

        for (String genre : movie.getGenres()) {
            ArrayList<Movie> movieList = genreMap.get(genre.toLowerCase());

            if (movieList != null) {
                movieList.remove(movie);
            }
        }

        allMovies.remove(movie);
    }

    // Display all genres
    public Set<String> getAllGenres() {
        return genreMap.keySet();
    }

    // Display all actors
    public Set<String> getAllActors() {
        return actorMap.keySet();
    }
}
