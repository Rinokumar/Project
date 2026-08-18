package com.rent;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    public static Connection getConnection() {

        Connection conn = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            conn = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/rent_anything",
                    "root",
                    "Annai@1234$");

        } catch (Exception e) {
            e.printStackTrace();
        }

        return conn;
    }
}