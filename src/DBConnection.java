import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection con = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                    System.getenv().getOrDefault("PHOTOALBUM_DB_URL", "jdbc:mysql://localhost:3306/photoalbum"),
                    System.getenv().getOrDefault("PHOTOALBUM_DB_USER", "photoalbum_user"),
                    System.getenv("PHOTOALBUM_DB_PASSWORD"));

        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}