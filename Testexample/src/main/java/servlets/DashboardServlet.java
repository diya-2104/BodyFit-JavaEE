/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import ejb.WorkoutBean;
import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.User;
import model.WorkoutProgram;

/**
 *
 * @author Kp computer
 */
@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    
     @EJB
    WorkoutBean workoutBean;


    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
         HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = user.getEmail();

        
        List<WorkoutProgram> list = workoutBean.getProgramsByEmail(email);

        int totalPrograms = 0;
        int beginner = 0;
        int intermediate = 0;
        int totalWeeks = 0;

        if (list != null && !list.isEmpty()) {
            totalPrograms = list.size();
            for (WorkoutProgram p : list) {
                // Use equalsIgnoreCase to prevent case-sensitivity issues
                String diff = p.getDifficulty().trim();
                if (diff.equalsIgnoreCase("Beginner")) {
                    beginner++;
                } else if (diff.equalsIgnoreCase("Intermediate")) {
                    intermediate++;
                }
                totalWeeks += p.getDuration_weeks();
            }
        }

        // Pass data to JSP
        request.setAttribute("programs", list);
        request.setAttribute("totalPrograms", totalPrograms);
        request.setAttribute("beginner", beginner);
        request.setAttribute("intermediate", intermediate);
        request.setAttribute("totalWeeks", totalWeeks);

        // FORWARD to the JSP folder
        request.getRequestDispatcher("/JSP/dashboard.jsp").forward(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

    
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
