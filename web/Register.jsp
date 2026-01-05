<%-- 
    Document   : Register
    Created on : 30-Dec-2025, 12:39:58 pm
    Author     : HP
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page errorPage="Error_page.jsp" %>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Register Page</title>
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

        <main class="primary_background banner-background " style="padding-bottom: 100px">
            <div class="container">
                <div class="row">
                    <div class="col-md-6 offset-md-3">
                        <div class="card">
                            <div class="card-header text-center primary_background text-white">
                                <span class="fa fa-user-circle fa-2x "></span>
                                <p>Register Here</p>
                            </div>
                            <div class="card-body ">
                                <form id="reg-form" action="RegisterServlet">

                                    <div class="form-group ">
                                        <label for="input_name">Name</label>
                                        <input type="text" class="form-control" id="inputName" name="user_name" placeholder="Name">
                                    </div>
                                    <div class="form-group ">
                                        <label for="input_phone">Contact Details</label>
                                        <input type="number" class="form-control" id="inputPhone" name="user_phone" placeholder="Contact">
                                    </div>

                                    <div class="form-group ">
                                        <label for="inputEmail4">Email</label>
                                        <input type="email" class="form-control" id="inputEmail4" name="user_email" placeholder="Email">
                                    </div>

                                    <div class="form-group ">
                                        <label for="inputPassword4">Password</label>
                                        <input type="password" class="form-control" id="inputPassword4" name="user_password" placeholder="Password">
                                    </div>

                                    <div class="form-group">
                                        <div class="form-check">
                                            <input name="check" class="form-check-input" type="checkbox" id="gridCheck">
                                            <label class="form-check-label" for="gridCheck">
                                                Agree to terms and conditions
                                            </label>
                                        </div>
                                    </div>
                            </div>

                            <div class="card-footer text-center primary_background  text-white">
                                <div class="container text-center" id="loader" style="display:none; ">
                                    <span class="fa fa-refresh fa-spin fa-4x"></span>
                                    <h5>Please wait..</h5>

                                </div>
                                <button id="submit-btn" type="submit" class="btn btn-primary">Sign in</button>

                            </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </main>


        <!--javascript-->
        <script src="https://code.jquery.com/jquery-3.7.1.min.js" integrity="sha256-/JqT3SQfawRcv/BIHPThkBvs0OEvtFFmqPF/lYI/Cxo=" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/popper.js@1.16.1/dist/umd/popper.min.js" integrity="sha384-9/reFTGAW83EW2RDu2S0VKaIzap3H66lZH81PoYlFhbGU+6BZp6G7niu735Sk7lN" crossorigin="anonymous"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.2/dist/js/bootstrap.min.js" integrity="sha384-+sLIOodYLS7CIrQpBjl+C7nPvqq+FbNUBDunl/OZv93DB7Ln/533i8e/mZXLi/P+" crossorigin="anonymous"></script>
        <script src="js/js.js" type="text/javascript"></script>
        <script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>
        <script>
            $(document).ready(function () {
                console.log("loaded.")
                $('#reg-form').on('submit', function (event) {
                    event.preventDefault();




                    let form = new FormData(this);
                    $("#submit-btn").hide();
                    $("#loader").show();



                    //send to register
                    $.ajax({
                        url: "RegisterServlet",
                        type: 'POST',
                        data: form,
                        success: function (data, textStatus, jqXHR) {
                            console.log(data)
                            if (data.trim() === 'done') {


                                $("#submit-btn").show();
                                $("#loader").hide();
                                swal("Registered Successfull. Redirecting to login page")
                                        .then((value) => {
                                            window.location = "login.jsp"
                                        });
                            } else {
                                swal(data);
                                $("#submit-btn").show();
                                $("#loader").hide();
                            }

                        },
                        error: function (jqXHR, textStatus, errorThrown) {
                            console.log(jqXHR)
                            $("#submit-btn").show();
                            $("#loader").hide();
                            swal("Something Went Wrong try Again")
                                    .then((value) => {
                                        window.location = "Register.jsp"
                                    });
                        },
                        processData: false,
                        contentType: false
                    });
                });
            });
        </script>


    </body>
</html>
