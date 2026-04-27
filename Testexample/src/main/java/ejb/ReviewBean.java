/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/J2EE/EJB40/StatelessEjbClass.java to edit this template
 */
package ejb;

import jakarta.annotation.Resource;
import jakarta.ejb.Stateless;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import javax.sql.DataSource;
import model.Review;

/**
 *
 * @author Kp computer
 */
@Stateless
public class ReviewBean {

    @Resource(lookup = "jdbc/PostgresDB")
    private DataSource ds;

    // ✅ INSERT REVIEW
    public boolean addReview(Review review) {

        try {
            Connection con = ds.getConnection();

            String sql = "INSERT INTO review(email, rating, comment) VALUES (?, ?, ?)";
            PreparedStatement ps = con.prepareStatement(sql);

            ps.setString(1, review.getEmail());
            ps.setInt(2, review.getRating());
            ps.setString(3, review.getComment());

            int i = ps.executeUpdate();

            if (i > 0)
                return true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // ✅ GET ALL REVIEWS (optional but useful)
    public List<Review> getAllReviews() {

        List<Review> list = new ArrayList<>();

        try {
            Connection con = ds.getConnection();

            String sql = "SELECT * FROM review ORDER BY id DESC";
            PreparedStatement ps = con.prepareStatement(sql);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Review r = new Review();

                r.setId(rs.getInt("id"));
                r.setEmail(rs.getString("email"));
                r.setRating(rs.getInt("rating"));
                r.setComment(rs.getString("comment"));

                list.add(r);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }
}
