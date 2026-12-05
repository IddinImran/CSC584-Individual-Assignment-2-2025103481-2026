package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
        "jdbc:derby://localhost:1527/StudentProfileDB";

    private static final String USER = "App";
    private static final String PASSWORD = "APP";

    public static Connection getConnection() {

        try {

            System.out.println("Starting Derby connection...");
            System.out.println("Database URL: " + URL);

            Class.forName(
                "org.apache.derby.jdbc.ClientDriver"
            );

            System.out.println("Derby driver loaded.");

            Connection connection =
                DriverManager.getConnection(
                    URL, USER, PASSWORD
                );

            System.out.println("Database connected successfully!");

            return connection;

        } catch (ClassNotFoundException e) {

            System.err.println("ERROR: Derby driver not found.");
            e.printStackTrace();

        } catch (SQLException e) {

            System.err.println("ERROR: Derby database connection failed.");
            System.err.println("SQL State: " + e.getSQLState());
            System.err.println("Error Code: " + e.getErrorCode());
            System.err.println("Message: " + e.getMessage());

            e.printStackTrace();

        }

        return null;
    }
}


