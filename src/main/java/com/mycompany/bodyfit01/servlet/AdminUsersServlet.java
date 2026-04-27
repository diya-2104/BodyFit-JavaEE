/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.bodyfit01.servlet;

import com.mycompany.bodyfit01.dao.ReportDAO;
import com.mycompany.bodyfit01.util.DBConnection;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.util.List;
import java.util.Map;

/**
 *
 * @author DSK
 */
@WebServlet("/admin/users")
public class AdminUsersServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Connection conn = DBConnection.getConnection();
//            AdminDAO dao = new AdminDAO(conn);

ReportDAO dao = new ReportDAO(conn);

request.setAttribute("totalUsers", dao.getTotalUsers());
request.setAttribute("planStats", dao.getPlanStats());
//request.setAttribute("users", dao.getAllUsers());

            List<Map<String, String>> users = dao.getAllUsers();

            request.setAttribute("users", users);

//            request.getRequestDispatcher("/admin/users.jsp")
//                   .forward(request, response);
            request.setAttribute("page", "users.jsp");
            request.getRequestDispatcher("/admin/layout.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}