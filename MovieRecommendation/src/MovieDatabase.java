
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

public class MovieDatabase {

    public static void loadMovies(HashTableManager manager) {

        String sql = "SELECT MovieID, Title, Rating FROM Movies";

        try (Connection con = DatabaseConnection.connect();
             PreparedStatement stmt = con.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {

            while (rs.next()) {

                int id = rs.getInt("MovieID");
                String title = rs.getString("Title");
                double rating = rs.getDouble("Rating");

                ArrayList<String> genres = getGenres(con, id);
                ArrayList<String> actors = getActors(con, id);

                Movie movie = new Movie(
                    id, title, genres, actors, rating
                );

                manager.addMovie(movie);
            }

            System.out.println("Movies loaded successfully!");

        } catch (SQLException e) {
            System.out.println("Error loading movies: " + e.getMessage());
        }
    }

    private static ArrayList<String> getGenres(Connection con, int movieId)
            throws SQLException {

        ArrayList<String> genres = new ArrayList<>();

        String sql =
            "SELECT g.GenreName " +
            "FROM Genres g " +
            "JOIN MovieGenres mg ON g.GenreID = mg.GenreID " +
            "WHERE mg.MovieID = ?";

        try (PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setInt(1, movieId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    genres.add(rs.getString("GenreName"));
                }
            }
        }

        return genres;
    }

    private static ArrayList<String> getActors(Connection con, int movieId)
            throws SQLException {

        ArrayList<String> actors = new ArrayList<>();

        String sql =
            "SELECT a.ActorName " +
            "FROM Actors a " +
            "JOIN MovieActors ma ON a.ActorID = ma.ActorID " +
            "WHERE ma.MovieID = ?";

        try (PreparedStatement stmt = con.prepareStatement(sql)) {

            stmt.setInt(1, movieId);

            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    actors.add(rs.getString("ActorName"));
                }
            }
        }

        return actors;
    }
}
