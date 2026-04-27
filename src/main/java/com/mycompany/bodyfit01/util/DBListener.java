/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.bodyfit01.util;

/**
 *
 * @author DSK
 */
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.sql.Connection;

@WebListener
public class DBListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        System.out.println("DBListener STARTED");

        Connection conn = DBConnection.getConnection();

        if (conn == null) {
            System.out.println(" DB Connection FAILED");
        } else {
            System.out.println(" DB Connection SUCCESS");
        }

        sce.getServletContext().setAttribute("DBConnection", conn);
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        try {
            Connection conn = (Connection) sce.getServletContext().getAttribute("DBConnection");
            if (conn != null) {
                conn.close();
                System.out.println("DB Connection Closed");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}