<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Admin dashboard</title>
        <%@include file="admin_header.jsp"%>


        <script>

            function callfunctions()
            {
                countstudents();
                countrecruiters();
                countjobs();
                countcategories();
                countdepartments();
                document.getElementById("mail").value = "harman@gmail.com";
            }

            function countstudents()
            {
                var url = "./countstudents";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml1(ans));
            }
            function renderAsHtml1(ans)
            {
                var obj = JSON.parse(ans);


                var arr = obj.ans;

                document.getElementById("totalstudents").innerHTML = arr[0].students;

            }


            function countrecruiters()
            {

                var url = "./countrecruiters";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml2(ans));
            }
            function renderAsHtml2(ans)
            {

                var obj = JSON.parse(ans);

                var arr = obj.ans;

                document.getElementById("totalrecruiters").innerHTML = arr[0].recruiters;

            }


            function countjobs()
            {
                var url = "./countjobs";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml3(ans));
            }
            function renderAsHtml3(ans)
            {

                var obj = JSON.parse(ans);
                var arr = obj.ans;

                document.getElementById("totaljobs").innerHTML = arr[0].jobs;

            }


            function countcategories()
            {
                var url = "./countcategories";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
            {

                var obj = JSON.parse(ans);
                var arr = obj.ans;
                document.getElementById("totalcategories").innerHTML = arr[0].categories;

            }


            function countdepartments()
            {
                var url = "./countdepartments";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml5(ans));
            }
            function renderAsHtml5(ans)
            {

                var obj = JSON.parse(ans);
                var arr = obj.ans;
                document.getElementById("totaldepartments").innerHTML = arr[0].departments;

            }


            function checkoldpassword()
            {
                var oldpassword = document.getElementById("oldpassword").value;
                console.log(oldpassword);
                var url = "./checkoldpassword?password=" + oldpassword;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml11(ans));
            }
            function renderAsHtml11(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Please enter correct Old Password",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Old password is Correct",
                        icon: "success",
                        button: "OK"
                    });

                }
            }


            function checkconfirmpassword()
            {
                var newpassword = document.getElementById("newpassword").value;
                var confirmnewpassword = document.getElementById("confirmnewpassword").value;

                if (newpassword === confirmnewpassword)
                {
                    swal({
                        title: "Success!",
                        text: "Matched Success",
                        icon: "success",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Error!",
                        text: "Password should be match",
                        icon: "warning",
                        button: "OK"
                    });
                }
            }


            function changeadminpassword()
            {
                var email = document.getElementById("mail").value;
                var oldpassword = document.getElementById("oldpassword").value;
                var newpassword = document.getElementById("newpassword").value;
                var confirmnewpassword = document.getElementById("confirmnewpassword").value;


                if (email === "" || oldpassword === "" || newpassword === "" || confirmnewpassword === "")
                {
                    swal({
                        title: "Error!",
                        text: "Please Fill All Required Details",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {

                    if (newpassword !== confirmnewpassword)
                    {
                        swal({
                            title: "Error!",
                            text: "New Password should be Match",
                            icon: "warning",
                            button: "OK"
                        });
                    } else
                    {
                        var formdata = new FormData();
                        formdata.append("email", email);
                        formdata.append("newpassword", newpassword);


                        var url = "./adminchangepassword";

                        fetch(url, {method: "POST", body: formdata})
                                .then(response => response.text())
                                .then(ans => renderAsHtml12(ans));
                    }
                }
            }
            function renderAsHtml12(ans)
            {
                console.log(ans);

                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Email not Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Change Password Success",
                        icon: "success",
                        button: "OK"
                    });

                }
            }


            function logout()
            {
                var url = "./adminremovesession";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml13(ans));
            }
            function renderAsHtml13(ans)
            {
                console.log(ans);

                if (ans.match("true"))
                {
                    window.open("http://localhost:8080/index.jsp", "_top");
                }
            }

        </script>
    </head>
    <body onload="callfunctions()" style="background-color: white;
          border: solid 1px black">
        
        <%
            String adminemail = (String)(session.getAttribute("adminemail"));
            
            if(adminemail==null)
            {
                response.sendRedirect("admin_login.jsp");
            }
        %>

        <%@include file="admin_navbar.jsp"%>

        <div class="content" style="margin-bottom: 47px">

            <div class="container-fluid">

                <div class="row" style="padding-top:10px">

                    <div class="col-sm-4">

                        <h1 style="color:#233265"><i class="fa fa-bars" aria-hidden="true"></i> <b>Welcome</b></h1>
                    </div>

                    <div class="col-sm-4 mt-3">
                        <form class="d-flex" style="padding-left:5px">
                            <input class="form-control me-2" type="text" placeholder="Search">
                            <button type="button" class="btn butt">
                                <i class="fa fa-search"></i>
                            </button>

                        </form>
                    </div>

                    <div class="col-sm-4 mt-2">
                        <div class="row">
                            <div class="col-sm-4">

                            </div>
                            <div class="col-sm-2 mb-4">

                            </div>
                            <div class="col-sm-6" align="center">
                                <div class="btn-group">
                                    <button class="btn" type="button">
                                        <img class="admin img-fluid" src="images/setting.png" alt="admin" > Harman
                                    </button>
                                    <button type="button" class="btn dropdown-toggle dropdown-toggle-split" data-bs-toggle="dropdown" aria-expanded="false">
                                        <span class="visually-hidden">Toggle Dropdown</span>
                                    </button>
                                    <ul class="dropdown-menu">
                                        <li><a href="" data-bs-toggle="modal" data-bs-target="#changepassword" class="dropdown-item"><i class="fa fa-lock" aria-hidden="true"></i> Change Password</a></li>
                                        <li><a href="" onclick="logout()" class="dropdown-item"><i class="fa fa-sign-out" aria-hidden="true"></i> Log out</a></li>
                                    </ul>
                                </div>
                            </div>
                        </div>

                    </div>  

                </div>

            </div>

            <hr style="border-top: 1px solid black">

            <div class="container" style="background-color: white;">
                <div class="row mb-3">
                    <div class="col-sm-12">
                        <h1 align="center" style="color:#233265"><img src="images/online-resume.png" class="img-fluid" alt="admin" width="60" height="35"> <b>Admin Dashboard</b></h1>
                    </div>
                </div>
            </div>

            <hr style="border-top: 1px solid black">

            <div class="container" style="">
                <div class="row mb-5">
                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/category.png" alt="students"> Categories</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totalcategories">122</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/corporate.png" alt="students"> Departments</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totaldepartments">22</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/approved.png" alt="students"> Jobs</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totaljobs">42</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>



                </div>
                <div class="row mb-5">

                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/graduated.png" alt="students"> Students</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totalstudents">52</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/selection.png" alt="students"> Recruiters</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totalrecruiters">12</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                    <div class="col-lg-3" style="border:solid 1px black;border-radius: 10px">
                        <h2 class="text-center" style="color:#233265"><img class="img-fluid logo1" src="images/contact-mail.png" alt="students"> Contacts</h2>
                        <hr style="border-top: 1px solid #233265">
                        <h4 class="text-center" style="color:#233265" id="totalstudents">10</h4>
                        <div class="row mt-2 mb-2">
                            <div class="col-sm-6" align="right">
                                <input type="button" class="btn butt" value="Add" >
                            </div>
                            <div class="col-sm-6" align="left">
                                <input type="button" class="btn butt" value="View" >
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>


                </div>
            </div>
        </div>

        <div class="modal fade" id="changepassword">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">

                        </div>
                        <div class="modal-body">
                            <div class="container">
                                <div class="row">
                                    <div class="col-sm-6 mt-5">
                                        <img align="center" src="images/Screenshot_22.png" class="img-fluid" alt="login">
                                    </div>
                                    <div class="col-sm-6">
                                        <form>

                                            <h2 class="text-center mb-2" style="color:#233265"><i class="fa fa-key" aria-hidden="true"></i> Change Password</h2>

                                            <div class="form-group mb-2">

                                                <label for="mail" class="text-center" style="color:#233265"><b>Email:</b></label>
                                                <input  type="text" id="mail" name="mail" required="" value=""
                                                        placeholder="Email" class="form-control">
                                            </div>


                                            <div class="form-group mb-2">

                                                <label for="oldpassword" class="text-center" style="color:#233265"><b>Old Password:</b></label>
                                                <input  type="password" id="oldpassword" name="oldpassword" required=""
                                                        placeholder="Old Password" class="form-control" onchange="checkoldpassword()">
                                            </div>

                                            <div class="form-group mb-2">

                                                <label for="newpassword" class="text-center" style="color:#233265"><b>New Password:</b></label>
                                                <input  type="password" id="newpassword" name="newpassword" required=""
                                                        placeholder="New Password" class="form-control">
                                            </div>

                                            <div class="form-group mb-4">
                                                <label for="confirmnewpassword" style="color:#233265"><b>Confirm New Password: </b></label>
                                                <input  type="password" id="confirmnewpassword" name="confirmnewpassword" required=""
                                                        placeholder="Confirm New Password" class="form-control" onchange="checkconfirmpassword()">
                                            </div>

                                            <div class=" form-group" align="center">

                                                <input type="button" value="Change Password" class="btn butt" onclick="changeadminpassword()">
                                            </div>
                                        </form>
                                    </div>
                                </div>
                            </div>

                        </div>
                        <div class="modal-footer">
                            <button class="btn" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>

