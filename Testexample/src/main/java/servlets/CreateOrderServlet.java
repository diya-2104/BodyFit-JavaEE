/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import jakarta.servlet.RequestDispatcher;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.Base64;

/**
 *
 * @author Kp computer
 */
@WebServlet(name = "CreateOrderServlet", urlPatterns = {"/createOrder"})
public class CreateOrderServlet extends HttpServlet {

   

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
    }

   
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String plan = request.getParameter("plan");
        int amount = Integer.parseInt(request.getParameter("amount")) * 100; // ₹ → paise

        try {
            // 🔐 Razorpay TEST Keys (replace with yours)
            String keyId = "rzp_test_ShYxHHizyMjCDB";
            String keySecret = "szQP9o74nuZVtNg2U477z43M";

            // 🔑 Encode for Basic Auth
            String auth = keyId + ":" + keySecret;
            String encodedAuth = Base64.getEncoder().encodeToString(auth.getBytes());

            // 🌐 Razorpay Orders API
            URL url = new URL("https://api.razorpay.com/v1/orders");

            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setRequestProperty("Authorization", "Basic " + encodedAuth);
            conn.setRequestProperty("Content-Type", "application/json");
            conn.setDoOutput(true);

            // 📦 JSON body
            String jsonInput = "{"
                    + "\"amount\":" + amount + ","
                    + "\"currency\":\"INR\","
                    + "\"receipt\":\"txn_" + System.currentTimeMillis() + "\""
                    + "}";

            // 📤 Send request
            OutputStream os = conn.getOutputStream();
            os.write(jsonInput.getBytes());
            os.flush();
            os.close();

            // 📥 Read response
            BufferedReader br;
            if (conn.getResponseCode() == 200 || conn.getResponseCode() == 201) {
                br = new BufferedReader(new InputStreamReader(conn.getInputStream()));
            } else {
                br = new BufferedReader(new InputStreamReader(conn.getErrorStream()));
            }

            StringBuilder responseStr = new StringBuilder();
            String line;

            while ((line = br.readLine()) != null) {
                responseStr.append(line);
            }
            br.close();

            String responseJson = responseStr.toString();

            // 🔍 Extract order_id (simple parsing)
            String orderId = responseJson.split("\"id\":\"")[1].split("\"")[0];

            // 📤 Send data to payment.jsp
            request.setAttribute("orderId", orderId);
            request.setAttribute("amount", amount);
            request.setAttribute("plan", plan);

            RequestDispatcher rd = request.getRequestDispatcher("JSP/payment.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("JSP/membership.jsp?error=true");

        }
        
    }

   
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
