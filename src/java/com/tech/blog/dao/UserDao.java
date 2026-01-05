package com.tech.blog.dao;

import com.tech.blog.entities.User;
import java.sql.*;

public class UserDao {

    private final Connection con;

    public UserDao(Connection con) {
        this.con = con;
    }

    //method insert to DB
    public boolean saveUser(User user) {
        //user-database
            boolean f=false;
        try {
            String query = "insert into tech_user (name,phone,email,password,profile)values (?,?,?,?,?)";
            PreparedStatement pmt = this.con.prepareStatement(query);
            pmt.setString(1, user.getName());
            pmt.setString(2,user.getPhone() );
            pmt.setString(3,user.getEmail() );
            pmt.setString(4,user.getPassword() );
            pmt.setString(5,user.getProfile());
            
            pmt.executeUpdate();
            f=true;
            
        } catch (Exception e) {
            e.printStackTrace();
        }
        return f;
    }
    
    //get user by user email and password
    
    public User getUserEmailandPassword(String email , String password){
        User user=null;
        try{
            String query="select * from tech_user where email=? and password=?";
            PreparedStatement pmt=this.con.prepareStatement(query);
            pmt.setString(1, email);
            pmt.setString(2, password);
            
            ResultSet set=pmt.executeQuery();
            if(set.next()){
                user=new User();
                
                //data from db
                String name=set.getString("name");
                //set data to user obj
                user.setName(name);
                //set and get in same
                user.setId(set.getInt("id"));
                user.setEmail(set.getString("email"));
                user.setPhone(set.getString("phone"));
                user.setPassword(set.getString("password"));
                user.setDate(set.getTimestamp("rdate"));
                user.setProfile(set.getString("profile"));
                
                
            }
        }catch(Exception e){
            e.printStackTrace();
            
        }
        
        
        
        
        return user;
       
    }

    public boolean UpdateUser(User user){
        boolean f=false;
        try{
            String query="Update tech_user set name=? ,phone=?, email=? ,password=?,profile=? where id=?";
            PreparedStatement pmt = this.con.prepareStatement(query);
            pmt.setString(1, user.getName());
            pmt.setString(2,user.getPhone() );
            pmt.setString(3,user.getEmail() );
            pmt.setString(4,user.getPassword() );
            pmt.setString(5,user.getProfile());
            pmt.setInt(6,user.getId());
            
           int row= pmt.executeUpdate();
            f=(row>0);
            
        }catch(Exception e){
            e.printStackTrace();
        }
        return f;
    }
    
    
      public User getUserByUid(int uid){
        User user=null;
        try{
            String query="select * from tech_user where id=?";
            PreparedStatement pmt=this.con.prepareStatement(query);
            pmt.setInt(1, uid);
            
            
            ResultSet set=pmt.executeQuery();
            if(set.next()){
                user=new User();
                
                //data from db
                String name=set.getString("name");
                //set data to user obj
                user.setName(name);
                //set and get in same
                user.setEmail(set.getString("email"));
                user.setPhone(set.getString("phone"));
                user.setPassword(set.getString("password"));
                user.setDate(set.getTimestamp("rdate"));
                user.setProfile(set.getString("profile"));
                user.setId(uid);
            }
        }catch(Exception e){
            e.printStackTrace();
            
        }
        
        
        
        
        return user;
       
    }
}
