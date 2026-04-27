/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package services;

import ejb.UserBean;
import jakarta.ejb.EJB;
import jakarta.ws.rs.Consumes;
import jakarta.ws.rs.FormParam;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import model.User;

/**
 *
 * @author Kp computer
 */
@Path("/users")
public class UserService {
     
    @EJB
    UserBean userejb;

    
    @POST
    @Path("/register")
    @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
    public String register(
            @FormParam("name") String name,
            @FormParam("email") String email,
            @FormParam("password") String password,
            @FormParam("gender") String gender,
            @FormParam("age") int age,
            @FormParam("height") double height,
            @FormParam("weight") double weight,
            @FormParam("phone") String phone,
            @FormParam("city_id") long cityId){

        User user = new User();

        user.setName(name);
        user.setEmail(email);
        user.setPassword(password);
        user.setGender(gender);
        user.setAge(age);
        user.setHeight(height);
        user.setWeight(weight);
        user.setPhone(phone);
        user.setCityId(cityId);

        boolean status = userejb.registerUser(user);

         if(status)
        return "success";   // 🔥 IMPORTANT
    else
        return "error";
    }

   @POST
   @Path("/login")
   @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
   public String login(
        @FormParam("email") String email,
        @FormParam("password") String password){

    boolean status = userejb.loginUser(email, password);

    if(status)
        return "success";
    else
        return "error";
   }
   
  @POST
  @Path("/profile")
  @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
  @Produces(MediaType.APPLICATION_JSON)
public User getProfile(@FormParam("email") String email){
    return userejb.getUserByEmail(email);
}

 @POST
 @Path("/update")
 @Consumes(MediaType.APPLICATION_FORM_URLENCODED)
public String updateProfile(
        @FormParam("email") String email,
        @FormParam("name") String name,
        @FormParam("age") int age,
        @FormParam("gender") String gender,
        @FormParam("height") double height,
        @FormParam("weight") double weight,
        @FormParam("phone") String phone){

    User user = new User();

    user.setEmail(email);
    user.setName(name);
    user.setAge(age);
    user.setGender(gender);
    user.setHeight(height);
    user.setWeight(weight);
    user.setPhone(phone);

    boolean status = userejb.updateUser(user); // 🔥 call EJB

    if(status)
        return "success";
    else
        return "error";
}


}

