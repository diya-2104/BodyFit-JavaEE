/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package com.mycompany.bodyfit01.servlet;

import com.mycompany.bodyfit01.dao.AdminDAO;
import com.mycompany.bodyfit01.model.MembershipRequest;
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
@WebServlet("/admin/memberships")
public class MembershipServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection conn = (Connection) getServletContext().getAttribute("DBConnection");

        try {
            AdminDAO dao = new AdminDAO(conn);

            List<MembershipRequest> list = dao.getMembershipRequests();
//            request.setAttribute("membershipRequests", list);

        request.setAttribute("page", "memberships.jsp");
        request.getRequestDispatcher("/admin/layout.jsp").forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }

//        request.getRequestDispatcher("/admin/memberships.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        Connection conn = (Connection) getServletContext().getAttribute("DBConnection");

        try {
            AdminDAO dao = new AdminDAO(conn);

            long id = Long.parseLong(request.getParameter("id"));
            String action = request.getParameter("action");

            if ("approve".equals(action)) {
                dao.approveMembership(id);
            } else {
                dao.rejectMembership(id);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect(request.getContextPath() + "/admin/memberships");
    }
}