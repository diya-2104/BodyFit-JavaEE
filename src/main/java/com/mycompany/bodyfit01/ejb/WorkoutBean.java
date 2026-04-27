/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB40/StatelessEjbClass.java to edit this template
 */
package ejb;

import jakarta.annotation.Resource;
import jakarta.ejb.Stateless;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import model.WorkoutProgram;

@Stateless
public class WorkoutBean {

    @Resource(lookup = "jdbc/PostgresDB")
    private DataSource ds;

    public boolean addProgram(WorkoutProgram program) {

        try {
            Connection con = ds.getConnection();

            String sql = "INSERT INTO workout_programs(program_name, difficulty, duration_weeks, email) VALUES(?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, program.getProgram_name());
            ps.setString(2, program.getDifficulty());
            ps.setInt(3, program.getDuration_weeks());
            ps.setString(4, program.getEmail()); // ✅ NEW

            int i = ps.executeUpdate();

            if (i > 0)
                return true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
public List<WorkoutProgram> getProgramsByEmail(String email) {

    List<WorkoutProgram> list = new ArrayList<>();

    try {
        Connection con = ds.getConnection();

        String sql = "SELECT * FROM workout_programs WHERE email=?";
        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, email);

        var rs = ps.executeQuery();

        while (rs.next()) {
            WorkoutProgram p = new WorkoutProgram();

            p.setProgram_id(rs.getInt("program_id"));
            p.setProgram_name(rs.getString("program_name"));
            p.setDifficulty(rs.getString("difficulty"));
            p.setDuration_weeks(rs.getInt("duration_weeks"));
            p.setEmail(rs.getString("email")); // optional

            list.add(p);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return list;
}

 public boolean deleteProgram(int id) {

    try {
        Connection con = ds.getConnection();

        String sql = "DELETE FROM workout_programs WHERE program_id=?";

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setInt(1, id);

        int i = ps.executeUpdate();

        if (i > 0)
            return true;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}
 
 public boolean updateProgram(WorkoutProgram program) {

    try {
        Connection con = ds.getConnection();

        String sql = "UPDATE workout_programs SET program_name=?, difficulty=?, duration_weeks=? WHERE program_id=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, program.getProgram_name());
        ps.setString(2, program.getDifficulty());
        ps.setInt(3, program.getDuration_weeks());
        ps.setInt(4, program.getProgram_id());

        int i = ps.executeUpdate();

        return i > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}

}

