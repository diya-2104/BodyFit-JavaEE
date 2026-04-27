/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package services;

import ejb.ReviewBean;
import jakarta.ejb.EJB;
import jakarta.ws.rs.FormParam;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.POST;
import jakarta.ws.rs.Path;
import jakarta.ws.rs.Produces;
import jakarta.ws.rs.core.MediaType;
import java.util.List;
import model.Review;

/**
 *
 * @author Kp computer
 */

@Path("/reviews")
public class ReviewService {

    @EJB
    ReviewBean reviewejb;

    // ✅ ADD REVIEW
    @POST
    @Path("/add")
    public String addReview(
            @FormParam("email") String email,
            @FormParam("rating") int rating,
            @FormParam("comment") String comment) {

        Review r = new Review();

        r.setEmail(email);
        r.setRating(rating);
        r.setComment(comment);

        boolean status = reviewejb.addReview(r);

        if (status)
            return "success";
        else
            return "error";
    }

    // ✅ GET ALL REVIEWS (for displaying in JSP)
    @GET
    @Path("/all")
    @Produces(MediaType.APPLICATION_JSON)
    public List<Review> getAllReviews() {
        return reviewejb.getAllReviews();
    }
}