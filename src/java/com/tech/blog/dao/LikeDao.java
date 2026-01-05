/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.dao;
import java.sql.*;

public class LikeDao {
   Connection con;

    public LikeDao(Connection con) {
        this.con = con;
    }
   
    public boolean insertLike(int postid , int uid){
         boolean f=false;
        
        try{
        String q="insert into postLike ( pid ,uid) values (?,?)  ";
        PreparedStatement p=this.con.prepareStatement(q);
        p.setInt(1, postid);
        p.setInt(2, uid);
        p.executeUpdate();
               
        f=true  ;
        
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return f;
    }
    
    
    public int countLikeOnPost(int pid){
        int count=0;
        try{
            
        String q="select count(*) from postLike where pid=?";
        PreparedStatement p=this.con.prepareStatement("q");
        p.setInt(1, pid);
        ResultSet r=p.executeQuery();
        if(r.next()){
            count=r.getInt("count(*)");
        }
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return count;
    }
    
    public boolean isLikedByUser(int pid, int uid){
        boolean f=false;
        try{
            PreparedStatement p=this.con.prepareStatement("select * from postLike where pid=? and uid=?");
            p.setInt(1, pid);
            p.setInt(2, uid);
            ResultSet set= p.executeQuery();
            if(set.next()){
                f=true;
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return f;
    }
    
      
    public boolean deleteLike (int pid, int uid){
        boolean f=false;
        try{
            PreparedStatement p=this.con.prepareStatement("delete from postLike where pid=? and uid=?");
            p.setInt(1, pid);
            p.setInt(2, uid);
            p.executeUpdate();            
                f=true;
            
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return f;
    }
}
