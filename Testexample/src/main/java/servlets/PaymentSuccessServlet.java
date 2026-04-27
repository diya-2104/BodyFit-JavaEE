/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import services.MembershipService;

/**
 *
 * @author Kp computer
 */
@WebServlet("/paymentSuccess")
public class PaymentSuccessServlet extends HttpServlet {
    
      @EJB
    private MembershipService membershipService;

  
 

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
         String paymentId = request.getParameter("payment_id");
        String plan = request.getParameter("plan");
        int amount = Integer.parseInt(request.getParameter("amount")) / 100;

        HttpSession session = request.getSession();
        model.User user = (model.User) session.getAttribute("user");

        // 🔥 YOUR EMAIL FIELD USED HERE
        String email = user.getEmail();

        boolean status = membershipService.addMembership(email, plan, amount, paymentId);

         if(status){
            // ✅ FETCH PLAN AND STORE IN SESSION
            String userPlan = membershipService.getUserPlan(email);
            session.setAttribute("userPlan", userPlan);

            response.sendRedirect("JSP/membership.jsp?success=true");
        } else {
            response.sendRedirect("JSP/membership.jsp?error=true");
        }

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
