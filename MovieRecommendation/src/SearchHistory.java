
import java.util.ArrayList;

public class SearchHistory {

    private ArrayList<String> searchedGenres;
    private ArrayList<String> searchedActors;
    private ArrayList<Integer> searchedMovieIds;

    public SearchHistory() {
        searchedGenres = new ArrayList<>();
        searchedActors = new ArrayList<>();
        searchedMovieIds = new ArrayList<>();
    }

    public void addGenreSearch(String genre) {
        if (!searchedGenres.contains(genre.toLowerCase())) {
            searchedGenres.add(genre.toLowerCase());
        }
    }

    public void addActorSearch(String actor) {
        if (!searchedActors.contains(actor.toLowerCase())) {
            searchedActors.add(actor.toLowerCase());
        }
    }

    public void addMovieSearch(Movie movie) {
        if (!searchedMovieIds.contains(movie.getId())) {
            searchedMovieIds.add(movie.getId());
        }
    }

    public ArrayList<String> getSearchedGenres() {
        return searchedGenres;
    }

    public ArrayList<String> getSearchedActors() {
        return searchedActors;
    }

    public ArrayList<Integer> getSearchedMovieIds() {
        return searchedMovieIds;
    }
}
