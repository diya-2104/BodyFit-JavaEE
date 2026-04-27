/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.bodyfit01.util;

/**
 *
 * @author DSK
 */

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {

    private static final String URL = "jdbc:postgresql://localhost:5432/BodyFit";
    private static final String USER = "postgres";
    private static final String PASSWORD = "ora1234"; // change this

    public static Connection getConnection() {
    try {
        
        Class.forName("org.postgresql.Driver");
        System.out.println("DRIVER LOADED SUCCESSFULLY");
        return DriverManager.getConnection(URL, USER, PASSWORD);
        

    } catch (Exception e) {
        e.printStackTrace();
        System.out.println("DRIVER LOAD failed");
        return null;
    }
}
}