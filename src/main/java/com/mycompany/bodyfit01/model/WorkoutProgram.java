/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 *
 * @author Kp computer
 */
public class WorkoutProgram {
    private int program_id;
    private String program_name;
    private String difficulty;
    private int duration_weeks;
    private String email;


    public WorkoutProgram() {
    }

    public WorkoutProgram(int program_id, String program_name, String difficulty, int duration_weeks) {
        this.program_id = program_id;
        this.program_name = program_name;
        this.difficulty = difficulty;
        this.duration_weeks = duration_weeks;
    }
    
       public int getProgram_id() {
        return program_id;
    }

    public void setProgram_id(int program_id) {
        this.program_id = program_id;
    }

    public String getProgram_name() {
        return program_name;
    }

    public void setProgram_name(String program_name) {
        this.program_name = program_name;
    }

    public String getDifficulty() {
        return difficulty;
    }

    public void setDifficulty(String difficulty) {
        this.difficulty = difficulty;
    }

    public int getDuration_weeks() {
        return duration_weeks;
    }

    public void setDuration_weeks(int duration_weeks) {
        this.duration_weeks = duration_weeks;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    
    
}
