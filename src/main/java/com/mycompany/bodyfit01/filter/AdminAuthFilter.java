package com.mycompany.bodyfit01.filter;
import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import java.io.IOException;

@WebFilter("/admin/*") // ✅ ONLY protect admin URLs
public class AdminAuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;

        String path = req.getRequestURI();

// Allow login page and login servlet
        if (path.contains("adminLogin.jsp") || path.contains("AdminLoginServlet")) {
            chain.doFilter(request, response);
            return;
        }
// Check session
        HttpSession session = req.getSession(false);

        if (session != null && session.getAttribute("admin") != null) {
            chain.doFilter(request, response); // ✅ allow access
        } else {
            res.sendRedirect(req.getContextPath() + "/admin/adminLogin.jsp"); // ❌ block
        }
    }
}