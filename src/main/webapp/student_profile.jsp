<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Student Profile</title>
        <%@include file="student_header.jsp"%>


        <style>

            .logo{
                width: 140px;
                height: 140px;
                border-radius: 50%;
                border: 2px dotted #EA4C89;
            }

            .logo1{
                width: 70px;
                height: 70px;
            }

            .progress-bar{
                background-color:#EE7096;
            }

            .center {
                display: block;
                margin-left: auto;
                margin-right: auto;
                width: 25%;
            }
            .center2 {
                display: block;
                margin-left: auto;
                margin-right: auto;
                width: 30%;
            }
        </style>

        <script>

            function callfunctions()
            {
                getprofiledetails();
            }

            function getprofiledetails()
            {
                var url = "./getprofiledetails";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml(ans));
            }
            function renderAsHtml(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                document.getElementById("firstname").value = arr[0].first_name;
                document.getElementById("lastname").value = arr[0].last_name;
                document.getElementById("Email").value = arr[0].email;
                document.getElementById("mobile").value = arr[0].mobile_no;
                document.getElementById("profile").src = "myuploads/" + arr[0].photo;


                document.getElementById("fname").value = arr[0].first_name;
                document.getElementById("lname").value = arr[0].last_name;
                document.getElementById("email").value = arr[0].email;
                document.getElementById("mobileno").value = arr[0].mobile_no;
                document.getElementById("editphoto").src = "myuploads/" + arr[0].photo;
                
                
                document.getElementById("mail").value = arr[0].email;

            }
            

            function updateprofile()
            {
                var fname = document.getElementById("fname").value;
                var lname = document.getElementById("lname").value;
                var email = document.getElementById("email").value;
                var mobile = document.getElementById("mobileno").value;
                var photo = document.getElementById("photo").files[0];

                var formdata = new FormData();
                formdata.append("fname", fname);
                formdata.append("lname", lname);
                formdata.append("email", email);
                formdata.append("mobile", mobile);
                formdata.append("photo", photo);

                var url = "./updateprofile";

                fetch(url, {method: "POST", body: formdata})
                        .then(response => response.text())
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Email Not Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!",
                        text: "Update Successful",
                        icon: "success",
                        button: "OK"
                    });
                    location.reload();
                }
            }
            
            
            function checkoldpassword()
            {
                var oldpassword = document.getElementById("oldpassword").value;
                console.log(oldpassword);
                var url = "./studentcheckoldpassword?password="+oldpassword;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml9(ans));
            }           
            function renderAsHtml9(ans)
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
            
            
            function changestudentpassword()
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
                } 
                else
                {

                    if (newpassword !== confirmnewpassword)
                    {
                        swal({
                            title: "Error!",
                            text: "New Password should be Match",
                            icon: "warning",
                            button: "OK"
                        });
                    }
                    else
                    {
                        var formdata = new FormData();
                        formdata.append("email", email);
                        formdata.append("newpassword", newpassword);


                        var url = "./studentchangepassword";

                        fetch(url, {method: "POST", body: formdata})
                                .then(response => response.text())
                                .then(ans => renderAsHtml10(ans));
                    }
                }
            }
            function renderAsHtml10(ans)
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
            
            
            function removesession()
            {
                console.log("Remove session");

                var url = "./studentremovesession";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml5(ans));
            }
            function renderAsHtml5(ans)
            {
                console.log(ans);

                swal({
                    title: "Are you sure to Log Out?",
                    icon: "warning",
                    button: true,
                    dangerMode: true
                })
                        .then((willDelete) => {
                            if (willDelete)
                            {
                                window.open("http://localhost:8080/index.jsp", "_top");
                            }
                        });
            }
            
        </script>
    </head>
    <body onload="callfunctions()">

        <%
            String name = (String)(session.getAttribute("name"));
            String email = (String)(session.getAttribute("email"));
            
             if(name==null && email==null)
             {
                response.sendRedirect("student_login.jsp");
             }
        %>

        <%@include file="student_navbar.jsp"%>
        
        <div class="container" style="margin-top:130px;margin-bottom: 50px;box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;">
            <div class="row">
                <div class="col-sm-6" style="background-color:white;padding-left:10px;padding-right:10px;padding-top:10px">
                    <img src="images/Profile data-rafiki.png" class="img-fluid" alt="login">
                </div>

                <div class="col-md-6" id="formback" style="background-color:white;padding-left: 70px;padding-right: 70px">
                    <div class="row">
                        <div class="col-sm-12">
                            <form>
                                <h3 class="mt-3" style="color:#EA4C89" align="center">PROFILE</h3>
                                <!--<img align="center" src="images/Screenshot_32-removebg-preview.png" class="img-fluid logo1 center" alt="login">-->
                                <img align="center" src="images/photo-1534528741775-53994a69daeb.jpg" class="img-fluid logo center" alt="login" id="profile">
                                <div class="form-group mb-2">
                                    <label for="firstname" style="color:#233265;text-align: left"><b>First Name:</b></label>
                                    <input type="text" required name="firstname" id="firstname" placeholder="First Name" class="form-control">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="lastname" style="color:#233265;text-align: left"><b>Last Name:</b></label>
                                    <input type="text" required name="lastname" id="lastname" placeholder="Last Name" class="form-control">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="Email" class=' text-center' style="color:#233265"><b>Email:</b></label>
                                    <input type="email" required name="Email" id="Email" placeholder="Email" class="form-control">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="mobile" class="text- text-center" style="color:#233265"><b>Mobile No:</b></label>
                                    <input type="tel" required name="mobile" id="mobile" placeholder="Mobile No" class="form-control">
                                </div>

                                <div class="row mt-5">
                                    <div class="col-sm-2">

                                    </div>
                                    <div class="col-md-8" align="center">
                                        <a href="" data-bs-toggle='modal' data-bs-target='#editprofile'  class="btn butt">Edit Profile</a>
                                        <a href="" data-bs-toggle='modal' data-bs-target='#changepassword'  class="btn butt">Change Password</a>
                                    </div>
                                    <div class="col-sm-2">

                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@include file="student_footer.jsp"%>

        <div class="modal fade" id="editprofile">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#233265"><i class="fa fa-pencil" aria-hidden="true"></i> Edit Profile</h1>
                        </div>
                        <div class="modal-body">
                            <form>

                                <div class="form-group">

                                    <label for="fname" class="text-center" style="color:#EA4C89"><b>First Name:</b></label>
                                    <input  type="text" id="fname" name="fname" required=""

                                            placeholder="First Name" class="form-control">
                                </div>


                                <div class="form-group">

                                    <label for="lname" class="text-center" style="color:#EA4C89"><b>Last Name:</b></label>
                                    <input  type="text" id="lname" name="lname" required=""

                                            placeholder="First Name" class="form-control">
                                </div>

                                <div class="form-group">

                                    <label for="email" class="text-center" style="color:#EA4C89"><b>Email:</b></label>
                                    <input  type="email" id="email" name="email" required=""

                                            placeholder="First Name" class="form-control">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="mobileno" class="text- text-center" style="color:#EA4C89"><b>Mobile No:</b></label>
                                    <input type="tel" required name="mobileno" id="mobileno" placeholder="Mobile No" class="form-control">
                                </div>

                                <div class="mb-2">
                                    <label for="photo" style="color:#EA4C89"><b>Photo: </b></label>
                                    <input type="file" name="photo" id="photo" class="form-control" >
                                    <img align="center" src="images/photo-1534528741775-53994a69daeb.jpg" class="img-fluid logo center2" alt="login" id="editphoto">
                                </div>

                                <div class="mt-3" align="center">
                                    <input type="button" value="Update Profile" class="btn" name="Update" onclick="updateprofile()">
                                </div>
                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn" data-bs-dismiss="modal">Close</button>
                        </div>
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
                                    <div class="col-sm-6">
                                        <img align="center" src="images/8376576_3826706.jpg" class="img-fluid" alt="login">
                                    </div>
                                    <div class="col-sm-6">
                                        <form>

                                            <h2 class="text-center mb-2" style="color:#233265"><i class="fa fa-key" aria-hidden="true"></i> Change Password</h2>

                                            <div class="form-group mb-2">

                                                <label for="mail" class="text-center" style="color:#EA4C89"><b>Email:</b></label>
                                                <input  type="email" id="mail" name="mail" required=""
                                                        placeholder="Email" class="form-control">
                                            </div>


                                            <div class="form-group mb-2">

                                                <label for="oldpassword" class="text-center" style="color:#EA4C89"><b>Old Password:</b></label>
                                                <input  type="password" id="oldpassword" name="oldpassword" required=""
                                                        placeholder="Old Password" class="form-control" onchange="checkoldpassword()">
                                            </div>

                                            <div class="form-group mb-2">

                                                <label for="newpassword" class="text-center" style="color:#EA4C89"><b>New Password:</b></label>
                                                <input  type="password" id="newpassword" name="newpassword" required=""
                                                        placeholder="New Password" class="form-control">
                                            </div>

                                            <div class="form-group mb-4">
                                                <label for="confirmnewpassword" style="color:#EA4C89"><b>Confirm New Password: </b></label>
                                                <input  type="password" id="confirmnewpassword" name="confirmnewpassword" required=""
                                                        placeholder="Confirm New Password" class="form-control" onchange="checkconfirmpassword()">
                                            </div>

                                            <div class=" form-group" align="center">

                                                <input type="button" value="Change Password" class="btn butt" name="changepassword" onclick="changestudentpassword()">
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

