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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportDAO {

    private Connection conn;

    public ReportDAO(Connection conn) {
        this.conn = conn;
    }

    public int getTotalUsers() throws SQLException {
        return getCount("SELECT COUNT(*) FROM users");
    }

    public int getActiveMemberships() throws SQLException {
        return getCount("SELECT COUNT(*) FROM membership WHERE end_date >= CURRENT_DATE");
    }
        // TOTAL USERS
//    public int getTotalUsers() throws Exception {
//        ResultSet rs = conn.createStatement().executeQuery("SELECT COUNT(*) FROM users");
//        rs.next();
//        return rs.getInt(1);
//    }
//
//    // ACTIVE MEMBERS
//    public int getActiveMemberships() throws Exception {
//        ResultSet rs = conn.createStatement().executeQuery(
//                "SELECT COUNT(*) FROM membership WHERE status='ACTIVE'");
//        rs.next();
//        return rs.getInt(1);
//    }

 public List<Map<String, String>> getAllUsers() throws Exception {

        List<Map<String, String>> list = new ArrayList<>();

        String q = "SELECT user_id, name, email, city_id FROM users";

        ResultSet rs = conn.createStatement().executeQuery(q);

        while (rs.next()) {
            Map<String, String> user = new HashMap<>();

            user.put("id", rs.getString("user_id"));
            user.put("username", rs.getString("name"));
            user.put("email", rs.getString("email"));
            user.put("city", rs.getString("city_id"));

            list.add(user);
        }

        return list;
    }
 
    private int getCount(String sql) throws SQLException {
        Statement st = conn.createStatement();
        ResultSet rs = st.executeQuery(sql);
        rs.next();
        return rs.getInt(1);
    }
    
    // PLAN STATS
    public Map<String, Integer> getPlanStats() throws Exception {

        Map<String, Integer> map = new HashMap<>();

        String q = """
        SELECT 
            CASE 
                WHEN (end_date - start_date) <= 30 THEN 'Monthly'
                WHEN (end_date - start_date) <= 90 THEN 'Quarterly'
                ELSE 'Long Term'
            END AS plan,
            COUNT(*)
        FROM membership
        GROUP BY plan
        """;

        ResultSet rs = conn.createStatement().executeQuery(q);

        while (rs.next()) {
            map.put(rs.getString("plan"), rs.getInt("count"));
        }

        return map;
    }
}