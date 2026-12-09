import java.util.ArrayList;
import java.util.HashMap;
import java.util.Set;
public class HashTableManager {

    private HashMap<String, ArrayList<Movie>> genreMap;
    private HashMap<String, ArrayList<Movie>> actorMap;

    // Constructor
    public HashTableManager() {
        genreMap = new HashMap<>();
        actorMap = new HashMap<>();
    }

    // Add movie
    public void addMovie(Movie movie) { // هحتاج دالة getactor , movie .getgenre من الي هيعمل كلاس movie 

    for (String genre : movie.getGenres()) { /* هنضيف الفيلم على حسب ال genere  */
        genreMap.putIfAbsent(genre.toLowerCase(), new ArrayList<>()); // لو مش موجوده هنكريت genere جديده
        genreMap.get(genre.toLowerCase()).add(movie);
    }

    for (String actor : movie.getActors()) { 
        actorMap.putIfAbsent(actor.toLowerCase(), new ArrayList<>());
        actorMap.get(actor.toLowerCase()).add(movie);
    }


    }

    // Search by genre تعرضلي الافلام كلها الموجوده في الgenre ده 
    public ArrayList<Movie> searchByGenre(String genre) {
            if (genreMap.containsKey(genre.toLowerCase())) { // استخدمت هنا دالة getcontain الي هي بتتشك هل ال key ده موجود ولا لأ 
         return genreMap.get(genre.toLowerCase());
    }

    return new ArrayList<Movie>();
}
    

    // Search by actor هنا نفس فكرة ال genre بس المره دي للمثل 
    public ArrayList<Movie> searchByActor(String actor) {
        if(actorMap.containsKey(actor.toLowerCase())){
          return actorMap.get(actor.toLowerCase()); // هتجيب ال values  المربوطه باسم ال key الي هي هتكون arraylist مثلا 
    } 
    return new ArrayList<Movie>();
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
