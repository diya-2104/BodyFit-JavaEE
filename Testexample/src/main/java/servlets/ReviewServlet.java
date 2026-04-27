/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import ejb.ReviewBean;
import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.Review;
import model.User;

/**
 *
 * @author Kp computer
 */
@WebServlet("/review")
public class ReviewServlet extends HttpServlet {

  
    @EJB
    ReviewBean reviewejb;
    
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        var list = reviewejb.getAllReviews();
    request.setAttribute("reviews", list);

    request.getRequestDispatcher("JSP/review.jsp").forward(request, response);
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        try {
            // 1. Get logged-in user from session
            HttpSession session = request.getSession();
            User user = (User) session.getAttribute("user");

            if (user == null) {
                response.sendRedirect("login.jsp");
                return;
            }

            String email = user.getEmail();

            // 2. Get form data
            int rating = Integer.parseInt(request.getParameter("rating"));
            String comment = request.getParameter("comment");

            // 3. Create Review object
            Review r = new Review();
            r.setEmail(email);
            r.setRating(rating);
            r.setComment(comment);

            // 4. Call EJB
            boolean status = reviewejb.addReview(r);

            // 5. Redirect with message
            if (status) {
                response.sendRedirect(request.getContextPath() + "/review?success=1");

            } else {
                response.sendRedirect(request.getContextPath() + "/review?error=1");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/review?error=1");
        }
    }

   
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
