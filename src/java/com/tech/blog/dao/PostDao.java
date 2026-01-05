/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.tech.blog.dao;
import com.tech.blog.entities.Category;
import com.tech.blog.entities.Post;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PostDao {
    private Connection con;

    public PostDao(Connection con) {
        this.con = con;
    }
    
    public ArrayList<Category> getAllCategories(){
        ArrayList<Category> list=new ArrayList<>();
        
        try{
            String q="select * from categories";
            Statement st=con.createStatement();
            ResultSet set=st.executeQuery(q);
            while(set.next()){
                int cid=set.getInt("cid");
                String name=set.getString("name");
                String description=set.getString("description");
                Category c=new Category(cid,name,description);
                list.add(c);                
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        return list;
    }
    
    
    public boolean savePost(Post p){
        boolean f=false;
        
        try{
            String q="Insert into posts (ptitle , pcontent,pcode,ppic,catid,uid) values (?,?,?,?,?,?) ";
            PreparedStatement pst =con.prepareStatement(q);
            pst.setString(1,p.getPtitle());
            pst.setString(2, p.getPcontent());
            pst.setString(3, p.getPcode());
            pst.setString(4, p.getPpic());
            pst.setInt(5, p.getCatid());
            pst.setInt(6, p.getUid());
            pst.executeUpdate();
            f=true;
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        return f;
    }
    
    public List<Post> getAllPosts(){
        List<Post> list=new ArrayList<>();
        //fectching all post
        try{
            PreparedStatement pmt=con.prepareStatement("Select * from posts");
            ResultSet set=pmt.executeQuery();
            while(set.next()){
                
                int pid=set.getInt("pid");
                String ptitle=set.getString("ptitle");
                String pcontent=set.getString("pcontent");
                String pcode=set.getString("pcode");
                String ppic=set.getString("ppic");
                Timestamp pDate=set.getTimestamp("pdate");
                int catid=set.getInt("catid");
                int uid=set.getInt("uid");
                Post post=new Post(pid, ptitle, pcontent, pcode, ppic, pDate, catid, uid);
                list.add(post);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        return list;
    }
    
    public List<Post> getPostByCatId(int catId){
        List<Post> list=new ArrayList<>();
        //fetching all post by id
        
         try{
            PreparedStatement pmt=con.prepareStatement("Select * from posts where catid=?");
            pmt.setInt(1, catId);
            ResultSet set=pmt.executeQuery();
            while(set.next()){
                
                int pid=set.getInt("pid");
                String ptitle=set.getString("ptitle");
                String pcontent=set.getString("pcontent");
                String pcode=set.getString("pcode");
                String ppic=set.getString("ppic");
                Timestamp pDate=set.getTimestamp("pdate");
                int uid=set.getInt("uid");
                Post post=new Post(pid, ptitle, pcontent, pcode, ppic, pDate, catId, uid);
                list.add(post);
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        
        return list;
    }
    
    
    
    public Post getPostByPostId(int pId){
          Post p=null;
        //fetching all post by id
        
         try{
            PreparedStatement pmt=con.prepareStatement("Select * from posts where pid=?");
            pmt.setInt(1, pId);
            ResultSet set=pmt.executeQuery();
            while(set.next()){
                
                int catid=set.getInt("catid");
                String ptitle=set.getString("ptitle");
                String pcontent=set.getString("pcontent");
                String pcode=set.getString("pcode");
                String ppic=set.getString("ppic");
                Timestamp pDate=set.getTimestamp("pdate");
                int uid=set.getInt("uid");
                 p=new Post(pId, ptitle, pcontent, pcode, ppic, pDate, catid, uid);
                
            }
            
        }catch(Exception e){
            e.printStackTrace();
        }
        
        
        
        return p;
    }
    
}
