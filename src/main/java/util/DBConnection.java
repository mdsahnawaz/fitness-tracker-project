package util;

import java.sql.*;

public class DBConnection {
    private static final String URL = "jdbc:mysql://sql12.freesqldatabase.com/sql12745211";
    private static final String USER = "sql12745211";
    private static final String PASSWORD = "wIGvvQdItx";
    
    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            return DriverManager.getConnection(URL, USER, PASSWORD);
        } catch (ClassNotFoundException e) {
            throw new SQLException("Database driver not found", e);
        }
    }
}