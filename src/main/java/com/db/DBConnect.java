package com.db;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnect {

    public static Connection getConn() {
        
        Connection conn = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            conn = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/jobportal",
                "root",
                "root"
            );
            
            System.out.println("Database Connected Successfully!");
            
        } catch (ClassNotFoundException e) {
            System.out.println("Driver not found: " + e.getMessage());
            e.printStackTrace();
            
        } catch (Exception e) {
            System.out.println("Connection Failed: " + e.getMessage());
            e.printStackTrace();
        }
        
        return conn;
    }
}