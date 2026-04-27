/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.bodyfit01.model;
/**
 *
 * @author DSK
 */
import java.sql.Timestamp;
public class CityTransfer {
    private long transferId;
    private long userId;
    private long fromCityId;
    private long toCityId;
    private String status;
    private long membershipId;
    private Timestamp requestDate;
    private String username;
    private String fromCityName;
    private String toCityName;

    // getters & setters
    public long getTransferId() {
        return transferId;
    }

    public void setTransferId(long transferId) {
        this.transferId = transferId;
    }

    public long getUserId() {
        return userId;
    }

    public void setUserId(long userId) {
        this.userId = userId;
    }

    public long getFromCityId() {
        return fromCityId;
    }

    public void setFromCityId(long fromCityId) {
        this.fromCityId = fromCityId;
    }

    public long getToCityId() {
        return toCityId;
    }

    public void setToCityId(long toCityId) {
        this.toCityId = toCityId;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public long getMembershipId() {
        return membershipId;
    }

    public void setMembershipId(long membershipId) {
        this.membershipId = membershipId;
    }

    public Timestamp getRequestDate() {
        return requestDate;
    }

    public void setRequestDate(Timestamp requestDate) {
        this.requestDate = requestDate;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getFromCityName() {
        return fromCityName;
    }

    public void setFromCityName(String fromCityName) {
        this.fromCityName = fromCityName;
    }

    public String getToCityName() {
        return toCityName;
    }

    public void setToCityName(String toCityName) {
        this.toCityName = toCityName;
    }
}