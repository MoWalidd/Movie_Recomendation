import java.sql.Connection;
import java.sql.DriverManager;

public class DatabaseConnection {

    public static Connection connect() {

        String url = "jdbc:mysql://localhost:3306/MovieRecommendationDB";
        String username = "root";
        String password = "root";

        try {
            Connection con = DriverManager.getConnection(
                url, username, password
            );

            System.out.println("Connected Successfully!");

            return con;

        } catch (Exception e) {
            System.out.println(e.getMessage());
            return null;
        }
    }
}