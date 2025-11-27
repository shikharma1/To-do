package com.library;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL = "jdbc:mysql://localhost:3306/taskdb?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
    private static final String USER = "root";
    private static final String PASSWORD = "admin";

    public static Connection getConnection() {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection(URL, USER, PASSWORD);
            System.out.println("✔ DB Connected");
            return conn;
        } catch (ClassNotFoundException e) {
            System.out.println("❌ JDBC DRIVER NOT FOUND");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("❌ SQL CONNECTION FAILED");
            e.printStackTrace();
        } catch (Exception e) {
            System.out.println("❌ UNKNOWN ERROR");
            e.printStackTrace();
        }
        return null;
    }
}
