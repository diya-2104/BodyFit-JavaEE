package servlets;

import ejb.WorkoutBean;
import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.util.List;
import model.User;
import model.WorkoutProgram;

@WebServlet("/workouts")
public class WorkoutServlet extends HttpServlet {
    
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

        // ✅ FETCH ONLY USER-SPECIFIC DATA
        List<WorkoutProgram> list = workoutBean.getProgramsByEmail(email);

        System.out.println("Workout List Size: " + list.size()); // DEBUG

        request.setAttribute("programs", list);

        request.getRequestDispatcher("JSP/workout.jsp").forward(request, response);
      }

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        
         HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");

        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String email = user.getEmail();


        if ("delete".equals(action)) {

    int id = Integer.parseInt(request.getParameter("id"));

    boolean status = workoutBean.deleteProgram(id);

    if (status) {
        response.sendRedirect("workouts?success=deleted");
    } else {
        response.sendRedirect("workouts?error=deletefail");
    }

    return;
}
        // ================= UPDATE =================
if ("update".equals(action)) {

    int id = Integer.parseInt(request.getParameter("id"));
    String name = request.getParameter("programName");
    String difficulty = request.getParameter("difficulty");
    int duration = Integer.parseInt(request.getParameter("duration"));

    WorkoutProgram p = new WorkoutProgram();
    p.setProgram_id(id);
    p.setProgram_name(name);
    p.setDifficulty(difficulty);
    p.setDuration_weeks(duration);
    p.setEmail(email); 

    boolean status = workoutBean.updateProgram(p);

    if (status)
        response.sendRedirect("workouts?success=updated");
    else
        response.sendRedirect("workouts?error=updatefail");

    return;
}
       
        String name = request.getParameter("programName");
        String difficulty = request.getParameter("difficulty");
        int duration = Integer.parseInt(request.getParameter("duration"));

        WorkoutProgram p = new WorkoutProgram();
        p.setProgram_name(name);
        p.setDifficulty(difficulty);
        p.setDuration_weeks(duration);
         p.setEmail(email);

        boolean status = workoutBean.addProgram(p);

        response.setContentType("text/plain");

       if (status) {
    response.sendRedirect("workouts?success=added");
} else {
    response.sendRedirect("workouts?error=failed");
}
        
        
    }
}
