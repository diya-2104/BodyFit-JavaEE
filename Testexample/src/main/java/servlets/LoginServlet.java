package servlets;

import ejb.UserBean;
import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Cookie;   // ADDED
import jakarta.servlet.http.HttpSession;


import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import model.User;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    @EJB
    UserBean userejb;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Get parameters from the login form
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String remember = request.getParameter("remember");

        String result = "";

        try {
            // 2. CALL REST API (Your existing logic)
            URL url = new URL("http://localhost:8080/Testexample/api/users/login");

            HttpURLConnection con = (HttpURLConnection) url.openConnection();
            con.setRequestMethod("POST");
            con.setDoOutput(true);
            con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");

            String params = "email=" + email + "&password=" + password;

            try (OutputStream os = con.getOutputStream()) {
                os.write(params.getBytes());
                os.flush();
            }

            // READ RESPONSE
            try (BufferedReader br = new BufferedReader(new InputStreamReader(con.getInputStream()))) {
                result = br.readLine();
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        // 3. HANDLE SUCCESSFUL LOGIN
        if (result != null && result.contains("success")) {
            
            // --- SESSION LOGIC ---
            // Fetch the full user record from DB using EJB and store in Session
            User loggedInUser = userejb.getUserByEmail(email);
            HttpSession session = request.getSession(false);
            session.setAttribute("user", loggedInUser); 
            
            // Console log for debugging
            System.out.println("DEBUG: Login Successful for " + email);
            if(loggedInUser != null) {
                System.out.println("DEBUG: User object stored in session: " + loggedInUser.getName());
            }

            // --- COOKIE LOGIC (Your existing logic + Path fix) ---
            // ALWAYS create this cookie so the Profile page knows who is logged in via Cookie recovery
            Cookie emailCookie = new Cookie("email", email);
            emailCookie.setMaxAge(60 * 60); // 1 hour session
            emailCookie.setPath("/");       // Crucial: makes cookie visible to the whole app (/profile)
            response.addCookie(emailCookie);

            // Keep your existing "Remember Me" logic for the login screen auto-fill
            if (remember != null) {
                Cookie passCookie = new Cookie("password", password);
                passCookie.setMaxAge(60 * 60 * 24); // 24 hours
                passCookie.setPath("/");
                response.addCookie(passCookie);
            }

            // Redirect to the workout page
            response.sendRedirect(request.getContextPath() + "/JSP/dashboard.jsp");
            
        } else {
            // 4. HANDLE FAILED LOGIN
            response.sendRedirect(request.getContextPath() + "/JSP/login.jsp?msg=error");
        }
    }
}