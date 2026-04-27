/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package services;

import ejb.WorkoutBean;
import jakarta.ejb.EJB;
import jakarta.ws.rs.FormParam;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import model.WorkoutProgram;

@Path("/workouts")
public class WorkoutService {

    @EJB
    WorkoutBean workoutejb;

    @POST
    @Path("/add")
    public String addProgram(
            @FormParam("programName") String programName,
            @FormParam("difficulty") String difficulty,
            @FormParam("duration") int duration) {

        WorkoutProgram p = new WorkoutProgram();

        p.setProgram_name(programName);
        p.setDifficulty(difficulty);
        p.setDuration_weeks(duration);

        boolean status = workoutejb.addProgram(p);

        if (status)
            return "success";
        else
            return "error";
    }
    
    @POST
    @Path("/delete")
    public String deleteProgram(@FormParam("id") int id) {

    boolean status = workoutejb.deleteProgram(id);

    if (status)
        return "deleted";
    else
        return "error";
   }
}
