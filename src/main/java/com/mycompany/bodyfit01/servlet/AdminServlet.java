    /*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.bodyfit01.servlet;

import com.mycompany.bodyfit01.dao.AdminDAO;
import com.mycompany.bodyfit01.dao.ReportDAO;
import com.mycompany.bodyfit01.model.CityTransfer;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.sql.Connection;
import java.util.List;

/**
 *
 * @author DSK
 */
@WebServlet("/admin/dashboard")
public class AdminServlet extends HttpServlet {

    // ✅ LOAD DASHBOARD
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("AdminServlet HIT");

        Connection conn = (Connection) getServletContext().getAttribute("DBConnection");

        if (conn == null) {
            response.getWriter().println("Database connection not found!");
            return;
        }

        try {
            ReportDAO reportDAO = new ReportDAO(conn);
            AdminDAO adminDAO = new AdminDAO(conn);

            // 📊 DASHBOARD STATS (CARDS)
            request.setAttribute("totalUsers", reportDAO.getTotalUsers());
            request.setAttribute("activeMemberships", reportDAO.getActiveMemberships());
            // 🔁 TRANSFER REQUESTS
            List<CityTransfer> list = adminDAO.getRequests();
            request.setAttribute("requests", list);
                        request.setAttribute("page", "dashboard.jsp");
            request.getRequestDispatcher("/admin/layout.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }

        // ✅ FORWARD (correct path)
//        RequestDispatcher rd = request.getRequestDispatcher("/admin/dashboard.jsp");
//        rd.forward(request, response);
    }

    // ✅ HANDLE APPROVE / REJECT
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection conn = (Connection) getServletContext().getAttribute("DBConnection");

        if (conn == null) {
            response.getWriter().println("Database connection not found!");
            return;
        }

        try {
            AdminDAO dao = new AdminDAO(conn);

            long id = Long.parseLong(request.getParameter("id"));
            String action = request.getParameter("action");

            if ("approve".equalsIgnoreCase(action)) {
                dao.approve(id);
            } else if ("reject".equalsIgnoreCase(action)) {
                dao.reject(id);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }

    @Override
    public String getServletInfo() {
        return "Admin Dashboard Servlet";
    }
}