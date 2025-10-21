package com.pushpal.db;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

// This is our recipe for connecting to the pantry (database)
public class DatabaseConnector {

    // The address of our pantry
    private static final String URL = "jdbc:mysql://localhost:3306/pushpal_db";
    // The username for the pantry door
    private static final String USER = "root";
    // The password for the pantry door <-- CHANGE THIS!
    private static final String PASSWORD = "root";

    // A function that tries to open the pantry door
    public static Connection getConnection() {
        Connection connection = null;
        try {
            // This line loads our translator (the .jar file)
            Class.forName("com.mysql.cj.jdbc.Driver");
            // This line tries to open the connection
            connection = DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            System.out.println("Driver not found. Make sure the JAR file is in the lib folder.");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("Connection Failed! Check URL, username, and password.");
            e.printStackTrace();
        }
        return connection;
    }
}