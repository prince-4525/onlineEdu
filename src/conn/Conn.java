package conn;

import java.sql.*;

public class Conn {
    public static Connection getConn() {
        Connection con = null;
        String url = "jdbc:mysql://localhost:3306/";
        String username = "root";
        String password = "root";  // ya "" agar blank ho
        String database = "onlineedu";

        try {
            Class.forName("com.mysql.jdbc.Driver"); // updated driver
            con = DriverManager.getConnection(url + database, username, password);
            System.out.println("Connection created");
        } catch (Exception e) {
            e.printStackTrace();
        }

        return con;
    }
}
