package servlets;

import ejb.UserBean;
import jakarta.ejb.EJB;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.WebServlet;
import java.io.IOException;
import model.User;

@WebServlet("/profile")
public class ProfileServlet extends HttpServlet {

    @EJB
    UserBean userejb;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Fetch user object directly from the Session
        HttpSession session = request.getSession(false); 
        User user = (session != null) ? (User) session.getAttribute("user") : null;
        
        // 2. Security Check: If no user in session, redirect to login
        if (user == null) {
            System.out.println("DEBUG: No user found in session, redirecting to login.");
            response.sendRedirect(request.getContextPath() + "/JSP/login.jsp");
            return;
        }

        // 3. Set the user attribute so the JSP can read it
        request.setAttribute("user", user);
        
        // 4. Forward to the JSP
        request.getRequestDispatcher("JSP/profile.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get the current session
        HttpSession session = request.getSession(false);
        User sessionUser = (session != null) ? (User) session.getAttribute("user") : null;

        if (sessionUser == null) {
            response.sendRedirect(request.getContextPath() + "/JSP/login.jsp");
            return;
        }

        try {
            // 2. Map form parameters to a new User object
            User updatedUser = new User();
            updatedUser.setEmail(sessionUser.getEmail()); // Email should not change
            updatedUser.setName(request.getParameter("name"));
            updatedUser.setAge(Integer.parseInt(request.getParameter("age")));
            updatedUser.setGender(request.getParameter("gender"));
            updatedUser.setHeight(Double.parseDouble(request.getParameter("height")));
            updatedUser.setWeight(Double.parseDouble(request.getParameter("weight")));
            updatedUser.setPhone(request.getParameter("phone"));

            // 3. Update the Database
            boolean status = userejb.updateUser(updatedUser);

            if (status) {
                // 4. CRUCIAL: Update the object in the session memory
                session.setAttribute("user", updatedUser); 
                response.sendRedirect(request.getContextPath() + "/profile?msg=success");
            } else {
                response.sendRedirect("profile?msg=error");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("profile?msg=invalid_input");
        }
    }
}