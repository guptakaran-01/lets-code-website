    
package com.tech.blog.entities;
import java.sql.*;
public class User {
    private int id;
    private String phone;
    private String name;
    private String password;
    private String email;
    private Timestamp date;
    private String profile;

    public User(int id, String phone, String name, String password, String email, Timestamp date) {
        this.id = id;
        this.phone = phone;
        this.name = name;
        this.password = password;
        this.email = email;
        this.date = date;
    }

    public User() {
    }

    public User(String phone, String name, String password, String email) {
        this.phone = phone;
        this.name = name;
        this.password = password;
        this.email = email;
       
    }
    
    //getter and setters

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Timestamp getDate() {
        return date;
    }

    public void setDate(Timestamp date) {
        this.date = date;
    }

    public String getProfile() {
        return profile;
    }

    public void setProfile(String profile) {
        this.profile = profile;
    }
    
}
