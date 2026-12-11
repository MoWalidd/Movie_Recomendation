
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;

public class RecommendationEngine {

    public static ArrayList<Movie> getRecommendations(
            SearchHistory history,
            HashTableManager manager) {

        HashMap<Integer, Movie> candidates = new HashMap<>();
        HashMap<Integer, Integer> scores = new HashMap<>();

        HashSet<Integer> searchedMovies =
                new HashSet<>(history.getSearchedMovieIds());

        // Search using searched Genres
        for (String genre : history.getSearchedGenres()) {

            ArrayList<Movie> movies =
                    manager.searchByGenre(genre);

            for (Movie movie : movies) {

                if (!searchedMovies.contains(movie.getId())) {

                    candidates.put(movie.getId(), movie);

                    scores.put(
                        movie.getId(),
                        scores.getOrDefault(movie.getId(), 0) + 1
                    );
                }
            }
        }

        // Search using searched Actors
        for (String actor : history.getSearchedActors()) {

            ArrayList<Movie> movies =
                    manager.searchByActor(actor);

            for (Movie movie : movies) {

                if (!searchedMovies.contains(movie.getId())) {

                    candidates.put(movie.getId(), movie);

                    scores.put(
                        movie.getId(),
                        scores.getOrDefault(movie.getId(), 0) + 1
                    );
                }
            }
        }

        // Convert candidates to ArrayList
        ArrayList<Movie> recommendations =
                new ArrayList<>(candidates.values());

        // Sort by highest score
        recommendations.sort((m1, m2) ->
            Integer.compare(
                scores.get(m2.getId()),
                scores.get(m1.getId())
            )
        );

        // Return top 5 movies
        if (recommendations.size() > 5) {
            return new ArrayList<>(recommendations.subList(0, 5));
        }

        return recommendations;
    }
}
