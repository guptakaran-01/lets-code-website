<%-- 
    Document   : index
    Created on : 29-Dec-2025, 6:36:42 pm
    Author     : HP
--%>

<%@page import="com.tech.helper.ConnectionProvider"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import ="java.sql.*" %>
<%@page errorPage="Error_page.jsp" %>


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
        </style>
        
    </head>

    <body>

        <!--navbar-->
        <%@include file="NavbarDesign.jsp" %>

        <!--banner-->
        <div class="container-fluid  p-0 m-0">
            <div class="jumbotron primary_background banner-background text-white  ">

                <div class="container">
                    <h4>Welcome to Let’s Code With Karan</h4>
                    <p> </p>
                    <p> A platform dedicated to helping learners improve their programming skills through clear concepts, structured guidance, and hands-on examples. My goal is to make coding approachable for everyone by simplifying technical topics and showing how they work in real applications. Join me as we explore coding, problem-solving, and the world of software development.</p>

                    <a href="Register.jsp" class="btn btn-outline-light"> <span class="fa fa-user-plus "></span> Register</a> 
                    <a href="login.jsp" class="btn btn-outline-light"> <span class="	fa fa-user-circle-o fa-spin "></span> Login</a> 
                </div>
            </div>
        </div>

        <div class="container">
            <div class="row mb-4 ">
                <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">Java</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">Android</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">Python</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
            </div>
            
            
            <div class="row">
                <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">JSP</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">Servlet</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
                 <div class="col-md-4">
                    <div class="card" style="width: 18rem;">
                        <div class="card-body">
                            <h5 class="card-title">Spring</h5>
                            <p class="card-text">Java powers everything from Android apps to large-scale enterprise systems. </p>
                            <a href="#" class="btn primary_background text-white">Read More</a>
                        </div>
                    </div>
                </div>
                
            </div>
            
        </div>

        <!--javascript-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
        <script src="js/js.js" type="text/javascript"></script>


    </body>
</html>
