/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package servlets;

import ejb.UserBean;
import jakarta.ejb.EJB;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.*;
import java.net.HttpURLConnection;
import java.net.URL;
import java.util.List;


/**
 *
 * @author Kp computer
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @EJB
    UserBean userejb;
    
     @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> cities = userejb.getAllCities();
        request.setAttribute("cities", cities);

        request.getRequestDispatcher("/JSP/register.jsp").forward(request, response);
    }

    
    protected void doPost(HttpServletRequest request,HttpServletResponse response)
            throws ServletException,IOException{

        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String gender = request.getParameter("gender");
        int age = Integer.parseInt(request.getParameter("age"));
        double height = Double.parseDouble(request.getParameter("height"));
        double weight = Double.parseDouble(request.getParameter("weight"));
        String phone = request.getParameter("phone");
        long cityId = Long.parseLong(request.getParameter("city_id"));

        String result = "";

        try {
            // 🔥 CALL REST API
            URL url = new URL("http://localhost:8080/Testexample/api/users/register");

            HttpURLConnection con = (HttpURLConnection) url.openConnection();
            con.setRequestMethod("POST");
            con.setDoOutput(true);
            con.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");

            // SEND ALL FIELDS
            String params = "name=" + name +
                "&email=" + email +
                "&password=" + password +
                "&gender=" + gender +
                "&age=" + age +
                "&height=" + height +
                "&weight=" + weight +
                "&phone=" + phone +
                "&city_id=" + cityId;

            OutputStream os = con.getOutputStream();
            os.write(params.getBytes());
            os.flush();
            os.close();

            // READ RESPONSE
            BufferedReader br = new BufferedReader(
                    new InputStreamReader(con.getInputStream())
            );

            result = br.readLine();

        } catch (Exception e) {
            e.printStackTrace();
        }

      
      if (result != null && result.contains("success")) {
    response.sendRedirect(request.getContextPath() + "/JSP/login.jsp?msg=success");
} else {
    response.sendRedirect(request.getContextPath() + "/register?msg=error");
}

    }
}
