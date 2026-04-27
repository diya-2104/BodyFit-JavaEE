/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package services;

import ejb.MembershipBean;
import jakarta.ejb.EJB;
import jakarta.ejb.Stateless;
import model.Membership;

/**
 *
 * @author Kp computer
 */
@Stateless
public class MembershipService {
    
     @EJB
    private MembershipBean membershipBean;
     
     public boolean addMembership(String email, String plan, int amount, String payment_id){

        Membership m = new Membership();

        m.setEmail(email);
        m.setPlan_name(plan);
        m.setAmount(amount);
        m.setStatus("SUCCESS");
        m.setPayment_id(payment_id);

        return membershipBean.saveMembership(m);
    }
     
      // ✅ GET PLAN
    public String getUserPlan(String email){
        return membershipBean.getUserPlan(email);
    }
    
}
