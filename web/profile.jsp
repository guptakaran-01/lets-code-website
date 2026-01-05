
<%@page import="com.tech.blog.entities.Category"%>
<%@page import="java.util.ArrayList"%>
<%@page import="com.tech.helper.ConnectionProvider"%>
<%@page import="com.tech.blog.dao.PostDao"%>
<%@page import="com.tech.blog.entities.Message"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.tech.blog.entities.User"%>

<%@page errorPage="Error_page.jsp" %>
<%
    User user = (User) session.getAttribute("currentuser");
    if (user == null) {
        response.sendRedirect("login.jsp");
    }
%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        <!--CSS-->        
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/css/bootstrap.min.css" integrity="sha384-xOolHFLEh07PJGoPkLv1IbcEPTNtaed2xpHsD9ESMhqIYd0nLMwNLD69Npy4HI+N" crossorigin="anonymous">
        <link href="css/style.css" rel="stylesheet" type="text/css"/>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
        <style>
            .banner-background{
                -webkit-clip-path: polygon(50% 0%, 100% 0, 98% 35%, 100% 100%, 75% 84%, 51% 100%, 24% 86%, 0 100%, 2% 35%, 0 0);
            }
             body{
                background:
                    linear-gradient(rgba(30, 0, 60, 0.75), rgba(30, 0, 60, 0.75)),
                    url("images/background.png");
                background-size: cover;
                background-attachment: fixed;
                background-position: center;
            }
        </style>
    </head>
    <body>
        
        <!--navbar-->

        <nav class="navbar navbar-expand-lg navbar-dark primary_background">
            <a class="navbar-brand" href="index.jsp"><span class="fa fa-caret-square-o-right"></span> LETS'S_CODE</a>
            <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarSupportedContent" aria-controls="navbarSupportedContent" aria-expanded="false" aria-label="Toggle navigation">
                <span class="navbar-toggler-icon"></span>
            </button>

            <div class="collapse navbar-collapse" id="navbarSupportedContent">
                <ul class="navbar-nav mr-auto">
                    <li class="nav-item active">
                        <a class="nav-link" href="#">Home <span class="fa fa-home"></span> <span class="sr-only">(current)</span></a>
                    </li>
                    <li class="nav-item dropdown">
                        <a class="nav-link dropdown-toggle" href="#" role="button" data-toggle="dropdown" aria-expanded="false">
                            Content <span class="fa fa-server"></span>
                        </a>
                        <div class="dropdown-menu">
                            <a class="dropdown-item" href="#">Java</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item" href="#">Servlet</a>
                            <div class="dropdown-divider"></div>
                            <a class="dropdown-item" href="#">JSP</a>
                        </div>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#">Contacts <span class="fa fa-phone-square"></span></a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="!#" data-toggle="modal" data-target="#postModal">Post <span class="fa fa-plus-square"></span></a>
                    </li>

                </ul>


                <ul class="navbar-nav mr-right">
                    <li class="nav-item">
                        <a class="nav-link" href="!#"  data-toggle="modal" data-target="#profileModal"> <span class="fa fa-user-circle-o "></span> <%= user.getName()%></a>
                    </li>
                </ul>

                <ul class="navbar-nav mr-right">
                    <li class="nav-item">
                        <a class="nav-link" href="LogoutServlet"><span class="fa fa-user "></span> Logout </a>
                    </li>
                </ul>

            </div>
        </nav>

        <!--navbar end-->

        <%
            Message m = (Message) session.getAttribute("msg");
            if (m != null) {
        %>
        <div class="alert <%= m.getCasClass()%>" role="alert">
            <%= m.getContent()%>
        </div>
        <%
                session.removeAttribute("msg");
            }
        %>
        
        
        
        <!--main body of page-->
        
        <main>
            <div class="conatainer">
                <div class="row ">
                    <!--first col for categories-->
                    <div class="col-md-3 ">
                        
                        <div class="list-group">
                            <a href="#" onclick="getPosts(0,this)" class=" c-link list-group-item list-group-item-action active" aria-current="true">
    All Posts
  </a>
                            <!--Categories-->
                            <%
                                PostDao p=new PostDao(ConnectionProvider.getConnection());
                                ArrayList<Category> list1= p.getAllCategories();
                                for(Category cc : list1){
                                %>
                                <a href="#" onclick="getPosts(<%= cc.getCid() %> , this)" class="c-link list-group-item list-group-item-action"> <%= cc.getName() %></a>
                                <%
                                
                                }
                                %>
  
</div>                                                
                    </div>
                    
                    <!--second category for actual post-->
                    <div class="col-md-8 " >
                        <div class="container text-center mt-2" id="loader" >
                            <i class="fa fa-refresh fa-4x fa-spin"></i>
                            <h4 class="mt-2">Loading ..</h4>
                        </div>
                        <div class="container-fluid" id="post-container">
                            
                        </div>
                        
                    </div>
                </div>
            </div>
            
        </main>        
        
        
        
        
        
        
        <!--end of main-->
        
        
        

        <!--profile modal-->

        <!-- Modal -->
        <div class="modal fade" id="profileModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header primary_background text-white">
                        <h5 class="modal-title" id="exampleModalLabel"><span class="fa fa-caret-square-o-right"></span> LETS'S CODE</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body">
                        <div class="contianer text-center">
                            <img src="pics/<%= user.getProfile()%>"/>
                            <br>
                            <%= user.getName()%>
                        </div>
                        <div id="profile-details">
                            <table class="table">

                                <tbody>
                                    <tr>
                                        <td>ID</td>
                                        <td><%= user.getId()%></td>
                                    </tr>
                                    <tr>
                                        <td>Email</td>
                                        <td><%= user.getEmail()%></td>
                                    </tr>

                                    <tr>
                                        <td>Contact No.</td>
                                        <td><%= user.getPhone()%></td>
                                    </tr>

                                    <tr>
                                        <td>Registration on</td>
                                        <td><%= user.getDate().toString()%></td>
                                    </tr>

                                </tbody>
                            </table>
                        </div>


                        <!--profile edit-->
                        <div id="profile-edit" style="display:none;">
                            <h4 class="mt-2 text-center primary_background text-white">Edit Details Carefully</h4>
                            <form action="EditServlet" method="post" enctype="multipart/form-data">
                                <table class="table">
                                    <tr>
                                        <td>ID</td>
                                        <td><%= user.getId()%></td>
                                    </tr>
                                    <tr>
                                        <td>Name</td>
                                        <td><input class="form-control" type="text" name="user_name" value="<%= user.getName()%>" > </td>
                                    </tr>
                                    <tr>
                                        <td>Email</td>
                                        <td><input class="form-control" type="email" name="user_email" value="<%= user.getEmail()%>" > </td>
                                    </tr>
                                    <tr>
                                        <td>Contact No.</td>
                                        <td><input class="form-control" type="text" name="user_phone" value="<%= user.getPhone()%>" > </td>
                                    </tr>
                                    <tr>
                                        <td>Password</td>
                                        <td><input class="form-control" type="password" name="user_password" value="<%= user.getPassword()%>" > </td>
                                    </tr>
                                    <tr>
                                        <td>Registration on</td>
                                        <td><%= user.getDate().toString()%></td>
                                    </tr>
                                    <tr>
                                        <td>New Profile</td>
                                        <td><input type="file" name="user_image" class="form-control">
                                        </td>
                                    </tr>

                                </table>
                                <div class="container text-center ">
                                    <button type="submit" class="btn btn-outline-success ">Save Changes</button>
                                </div>
                            </form>

                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-dismiss="modal">Close</button>
                        <button id="edit-profile-btn" type="button" class="btn btn-primary">Edit</button>
                    </div>
                </div>
            </div>
        </div>

        <!--profile modal end-->

        <!--post modal-->


        <!-- Modal -->
        <div class="modal fade" id="postModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header primary_background text-white text-center">
                        <h5 class="modal-title " id="exampleModalLabel">Enter post details</h5>
                        <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                            <span aria-hidden="true">&times;</span>
                        </button>
                    </div>
                    <div class="modal-body ">
                        <form  id="add-post-form " action="AddPostServlet" method="Post" enctype="multipart/form-data">
                            <div class="form-group ">
                                <select class="form-control " name="cid">
                                    <option selected disabled > --Select Categories-- </option>
                                   
                                    <%
                                        PostDao postd = new PostDao(ConnectionProvider.getConnection());
                                        ArrayList<Category> list = postd.getAllCategories();
                                        for (Category c : list) {
                                    %>
                                    <option value="<%= c.getCid() %>"> <%=c.getName()%> </option>
                                    <%
                                        }

                                    %>
                                    
                                </select>
                            </div>


                            <div class="form-group" >
                                <input name="ptitle" type="text" placeholder="Enter Post Title" class="form-control"/>
                            </div>
                            <div class="form-group">
                                <textarea  name="pcontent" placeholder="Enter Post Content" style="height: 150px" class="form-control"></textarea>
                            </div>
                            <div class="form-group">
                                <textarea  name="pcode" placeholder="Enter Program Code (if any)" style="height: 150px" class="form-control"></textarea>
                            </div>
                            <label>Add Post Picture</label>
                            <br>
                            <div class="form-group">
                                <input name="ppic" type="file" "/>
                            </div>
                            <div class="container  text-center " >
                                <button type="submit" class="btn btn-outline-primary">Post</button>
                            </div>

                        </form>


                    </div>
                    
                </div>
            </div>
        </div>

        <!--post modal end-->




        <!--javascript-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
         <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
        <script src="js/js.js" type="text/javascript"></script>

        <script>
            $(document).ready(function () {
                let editStatus = false;

                $("#edit-profile-btn").click(function () {

                    if (editStatus == false) {
                        $("#profile-details").hide();
                        $("#profile-edit").show();
                        editStatus = true;
                        $(this).text("Back");
                    } else {
                        $("#profile-details").show();
                        $("#profile-edit").hide();
                        editStatus = false;
                        $(this).text("Edit");
                    }

                });
            });


        </script>
        
        <!--now add postjs-->
        
        <script>
            $(document).ready(function (e){
                $("#add-post-form").on("submit" ,function(event){
//                   this code is called when form is submited
                   event.preventDefault();
                   console.log("done");
                   let form=new FormData(this);
                   //now requesting to server
                   $.ajax({
                       url:"AddPostServlet",
                       type:'POST',
                       data: form,
                       success: function (data, textStatus, jqXHR) {
                        //success
                        if(data.trim()=='done'){
                            
                        
                        swal("Post Successfull. Redirecting to Profile page")
                                        .then((value) => {
                                            window.location = "profile.jsp"
                                        });
                                    }else{
                                       swal("Unable to Post. Redirecting to Profile page")
                                        .then((value) => {
                                            window.location = "profile.jsp"
                                        });
                                    }
                    },
                    error: function (jqXHR, textStatus, errorThrown) {
                        swal("Something Went Wrong . Redirecting to Profile page")
                                        .then((value) => {
                                            window.location = "profile.jsp"
                                        });
                    },
                    processData: false,
                    contentType: false
                    
                   });
                });
                
            });
            </script>
            
            
            <!--loading post using ajax-->
            <script>
                function getPosts(catId ,temp){
                    $("#loader").show();
                        $("#post-container").hide();
                        
                   $(".c-link").removeClass('active');
                        
                      $.ajax({
                        url:"loadpost.jsp",
                        data:{cid:catId},
                        success: function (data, textStatus, jqXHR) {
                        console.log(data);
                        $("#loader").hide();
                        $("#post-container").show();
                        $("#post-container").html(data);
                        $(temp).addClass('active ');
                    }
                    });
                }
                $(document).ready(function (e){
                    let allPostRef=$('.c-link')[0];
                  getPosts(0,allPostRef);
                });
                
                </script>

    </body>
</html>
