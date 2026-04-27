/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB40/StatelessEjbClass.java to edit this template
 */
package ejb;

import jakarta.annotation.Resource; // Correct for Jakarta EE
import jakarta.ejb.Stateless;        // Correct for Jakarta EE
import java.sql.Connection;          // Standard JDK
import java.sql.PreparedStatement;   // Standard JDK          // Add this for your SELECT queries
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;         // Standard JDK
import model.User;
/**
 *
 * @author Kp computer
 */
@Stateless
public class UserBean {

  @Resource(lookup="jdbc/PostgresDB")
    private DataSource ds;

  
     public boolean registerUser(User user){

        try{

            Connection con = ds.getConnection();

          String sql = "INSERT INTO users(name,email,password,gender,age,height,weight,phone,city_id) VALUES(?,?,?,?,?,?,?,?,?)";

  PreparedStatement ps = con.prepareStatement(sql);

ps.setString(1,user.getName());
ps.setString(2,user.getEmail());
ps.setString(3,user.getPassword());
ps.setString(4,user.getGender());
ps.setInt(5,user.getAge());
ps.setDouble(6,user.getHeight());
ps.setDouble(7,user.getWeight());
ps.setString(8,user.getPhone());
ps.setLong(9,user.getCityId());   // ✅ NEW

            int i = ps.executeUpdate();

            if(i>0)
                return true;

        }
        catch(Exception e){
            e.printStackTrace();
        }

        return false;
    }
     
   public List<String[]> getAllCities(){

        List<String[]> list = new ArrayList<>();

        try{
            Connection con = ds.getConnection();

            String sql = "SELECT city_id, city_name FROM cities";
            PreparedStatement ps = con.prepareStatement(sql);

            var rs = ps.executeQuery();

            while(rs.next()){
                String[] city = new String[2];
                city[0] = rs.getString("city_id");
                city[1] = rs.getString("city_name");

                list.add(city);
            }

        }catch(Exception e){
            e.printStackTrace();
        }

        return list;
    }
    
     public boolean loginUser(String email, String password){

         
    try{
        Connection con = ds.getConnection();

        String sql = "SELECT * FROM users WHERE email=? AND password=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, email);
        ps.setString(2, password);

        var rs = ps.executeQuery();

        if(rs.next()){
            return true;
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return false;
  }
     
public User getUserByEmail(String email){

    User user = null;

    try{
        Connection con = ds.getConnection();

        String sql = "SELECT * FROM users WHERE email=?";
        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, email);

        var rs = ps.executeQuery();

        if(rs.next()){
            user = new User();

            user.setId(rs.getInt("id"));
            user.setName(rs.getString("name"));
            user.setEmail(rs.getString("email"));
            user.setGender(rs.getString("gender"));
            user.setAge(rs.getInt("age"));
            user.setHeight(rs.getDouble("height"));
            user.setWeight(rs.getDouble("weight"));
            user.setPhone(rs.getString("phone"));
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return user;
}

   public boolean updateUser(User user){

    boolean status = false;

    try{
        Connection con = ds.getConnection();  // ✅ FIXED

        String sql = "UPDATE users SET name=?, age=?, gender=?, height=?, weight=?, phone=? WHERE email=?";

        PreparedStatement ps = con.prepareStatement(sql);

        ps.setString(1, user.getName());
        ps.setInt(2, user.getAge());
        ps.setString(3, user.getGender());
        ps.setDouble(4, user.getHeight());
        ps.setDouble(5, user.getWeight());
        ps.setString(6, user.getPhone());
        ps.setString(7, user.getEmail());

        int i = ps.executeUpdate();

        if(i > 0){
            status = true;
        }

    }catch(Exception e){
        e.printStackTrace();
    }

    return status;
}




}
