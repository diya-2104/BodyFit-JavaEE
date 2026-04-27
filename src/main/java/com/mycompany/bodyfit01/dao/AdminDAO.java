/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.bodyfit01.dao;

/**
 *
 * @author DSK
 */
import java.sql.*;
import java.util.*;
import com.mycompany.bodyfit01.model.CityTransfer;
import com.mycompany.bodyfit01.model.MembershipRequest;

public class AdminDAO {
    private Connection conn;
    public AdminDAO(Connection conn) {
        this.conn = conn;
    }

    // TRANSFER REQUESTS
    public List<CityTransfer> getRequests() throws Exception {

        List<CityTransfer> list = new ArrayList<>();

        String query = """
        SELECT 
            t.transfer_id,
            t.user_id,
            u.name AS username,
            t.from_city_id,
            c1.city_name AS from_city,
            t.to_city_id,
            c2.city_name AS to_city,
            t.status,
            t.membership_id,
            t.request_date
        FROM user_city_transfer t
        LEFT JOIN users u ON t.user_id = u.user_id
        LEFT JOIN cities c1 ON t.from_city_id = c1.city_id
        LEFT JOIN cities c2 ON t.to_city_id = c2.city_id
        ORDER BY t.request_date DESC
    """;

        PreparedStatement ps = conn.prepareStatement(query);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {

            CityTransfer t = new CityTransfer();

            t.setTransferId(rs.getLong("transfer_id"));
            t.setUserId(rs.getLong("user_id"));
            t.setFromCityId(rs.getLong("from_city_id"));
            t.setToCityId(rs.getLong("to_city_id"));
            t.setStatus(rs.getString("status"));
            t.setMembershipId(rs.getLong("membership_id"));
            t.setRequestDate(rs.getTimestamp("request_date"));

            // UI fields
            t.setUsername(rs.getString("username")); // now mapped to name
            t.setFromCityName(rs.getString("from_city"));
            t.setToCityName(rs.getString("to_city"));

            list.add(t);
        }

        System.out.println("Requests fetched: " + list.size()); // DEBUG

        return list;
    }

    // APPROVE
    public void approve(long id) throws Exception {

        conn.setAutoCommit(false);

        PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM user_city_transfer WHERE transfer_id=?");
        ps.setLong(1, id);
        ResultSet rs = ps.executeQuery();
        rs.next();

        long userId = rs.getLong("user_id");
        long newCity = rs.getLong("to_city_id");

        PreparedStatement ps2 = conn.prepareStatement(
                "UPDATE users SET city_id=? WHERE user_id=?");
        ps2.setLong(1, newCity);
        ps2.setLong(2, userId);
        ps2.executeUpdate();

        PreparedStatement ps3 = conn.prepareStatement(
                "UPDATE user_city_transfer SET status='APPROVED' WHERE transfer_id=?");
        ps3.setLong(1, id);
        ps3.executeUpdate();

        conn.commit();
    }

    // REJECT
    public void reject(long id) throws Exception {
        PreparedStatement ps = conn.prepareStatement(
                "UPDATE user_city_transfer SET status='REJECTED' WHERE transfer_id=?");
        ps.setLong(1, id);
        ps.executeUpdate();
    }
 
    public List<MembershipRequest> getMembershipRequests() throws Exception {
        List<MembershipRequest> list = new ArrayList<>();

        String sql = """
        SELECT 
            r.request_id,
            r.user_id,
            u.name,
            r.plan_type,
            r.status,
            r.request_date
        FROM membership_requests r
        LEFT JOIN users u ON r.user_id = u.user_id
        ORDER BY r.request_date DESC
    """;

        PreparedStatement ps = conn.prepareStatement(sql);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            MembershipRequest m = new MembershipRequest();

            m.setRequestId(rs.getLong("request_id"));
            m.setUserId(rs.getLong("user_id"));
            m.setUsername(rs.getString("name"));
            m.setPlanType(rs.getString("plan_type"));
            m.setStatus(rs.getString("status"));
            m.setRequestDate(rs.getTimestamp("request_date"));

            list.add(m);
        }

        return list;
    }

    public void approveMembership(long id) throws Exception {

        conn.setAutoCommit(false);

        PreparedStatement ps = conn.prepareStatement(
                "SELECT * FROM membership_requests WHERE request_id=?");
        ps.setLong(1, id);
        ResultSet rs = ps.executeQuery();
        rs.next();

        long userId = rs.getLong("user_id");
        String plan = rs.getString("plan_type");

        String endDateQuery = plan.equalsIgnoreCase("yearly")
                ? "CURRENT_DATE + INTERVAL '365 days'"
                : "CURRENT_DATE + INTERVAL '30 days'";

        PreparedStatement ps2 = conn.prepareStatement(
                "INSERT INTO membership(user_id, plan_type, start_date, end_date) VALUES (?, ?, CURRENT_DATE, " + endDateQuery + ")");

        ps2.setLong(1, userId);
        ps2.setString(2, plan);
        ps2.executeUpdate();

        PreparedStatement ps3 = conn.prepareStatement(
                "UPDATE membership_requests SET status='APPROVED' WHERE request_id=?");
        ps3.setLong(1, id);
        ps3.executeUpdate();

        conn.commit();
    }

    public void rejectMembership(long id) throws Exception {
        PreparedStatement ps = conn.prepareStatement(
                "UPDATE membership_requests SET status='REJECTED' WHERE request_id=?");
        ps.setLong(1, id);
        ps.executeUpdate();
    }
}