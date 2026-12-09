import java.util.ArrayList;

public class Movie {

    private int id;
    private String title;
    private ArrayList<String> genres;
    private ArrayList<String> actors;
    private double rating;

    // Constructor
    public Movie(int id, String title,
                 ArrayList<String> genres,
                 ArrayList<String> actors,
                 double rating) {

        this.id = id;
        this.title = title;
        this.genres = genres;
        this.actors = actors;
        this.rating = rating;
    }

    // Getters imp for HashTable
    public int getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public ArrayList<String> getGenres() {
        return genres;
    }

    public ArrayList<String> getActors() {
        return actors;
    }

    public double getRating() {
        return rating;
    }
}