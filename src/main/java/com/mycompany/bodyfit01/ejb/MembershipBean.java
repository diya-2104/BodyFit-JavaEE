/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB40/StatelessEjbClass.java to edit this template
 */
package ejb;

import jakarta.annotation.Resource;
import jakarta.ejb.Stateless;
import jakarta.ejb.LocalBean;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import javax.sql.DataSource;
import model.Membership;

/**
 *
 * @author Kp computer
 */
@Stateless
@LocalBean
public class MembershipBean {

     @Resource(lookup = "jdbc/PostgresDB")
    private DataSource ds;

    public boolean saveMembership(Membership m){

        try{
            Connection con = ds.getConnection();

            String sql = "INSERT INTO membership(email, plan_name, amount, status, payment_id) VALUES (?,?,?,?,?)";

            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, m.getEmail());
            ps.setString(2, m.getPlan_name());
            ps.setInt(3, m.getAmount());
            ps.setString(4, m.getStatus());
            ps.setString(5, m.getPayment_id());

            int i = ps.executeUpdate();

            if(i > 0)
                return true;

        }catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }
    
        // ✅ GET USER ACTIVE PLAN
    public String getUserPlan(String email){
        try{
            Connection con = ds.getConnection();

            String sql = "SELECT plan_name FROM membership WHERE email=? ORDER BY created_at DESC LIMIT 1";

            PreparedStatement ps = con.prepareStatement(sql);
            ps.setString(1, email);

            ResultSet rs = ps.executeQuery();

            if(rs.next()){
                return rs.getString("plan_name");
            }

        }catch(Exception e){
            e.printStackTrace();
        }
        return null;
    }
}
