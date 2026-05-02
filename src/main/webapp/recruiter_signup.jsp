<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Recruiter Sign up</title>

        <%@include file="public_header.jsp"%>

        <style>

            #con{
                background-image: linear-gradient(#afe0f6,#f1a7c9,#cbd9e0);
            }

            #back{
                padding-left: 20px;
                padding-right: 50px;
                padding-top:20px;
                padding-bottom: 30px;
            }


            .or {
                display: flex;
                flex-direction: row;
            }
            .or:before, .or:after{
                content: "";
                flex: 1 1;
                border-bottom: 0.5px solid;
                margin: auto;
            }
            .or:before {
                margin-right: 10px
            }
            .or:after {
                margin-left: 10px
            }
        </style>

        <script>

            function checkconfirmpassword()
            {
                var password = document.getElementById("password").value;
                var confirmpassword = document.getElementById("confirmpassword").value;

                if (password === confirmpassword)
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

            function validateemail()
            {
                var email = document.getElementById("email").value;
                var mailFormat = /\S+@\S+\.\S+/;
                if (email.match(mailFormat)) {
                    swal({
                        title: "Success!!",
                        text: "Valid Email Address",
                        icon: "success",
                        button: "OK"
                    });
                    return false;
                } else
                {
                    swal({
                        title: "Error!",
                        text: "Invalid Email Address",
                        icon: "warning",
                        button: "OK"
                    });
                    return true;
                }
            }

            function recruitersignup()
            {
                var fullname = document.getElementById("fullname").value;
                var email = document.getElementById("email").value;
                var incharge = document.getElementById("incharge").value;
                var mobile = document.getElementById("mobileno").value;
                var password = document.getElementById("password").value;
                var address = document.getElementById("address").value;
                var description = document.getElementById("description").value;
                var confirmpassword = document.getElementById("confirmpassword").value;
                var photo = document.getElementById("photo").files[0];

                var mailFormat = /\S+@\S+\.\S+/;

                if (fullname === "" || incharge === "" || email === "" || mobile === "" || password === "" || address === "" || description === "")
                {
                    swal({
                        title: "Error!",
                        text: "Please Fill All Required Details",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {

                    if (password !== confirmpassword)
                    {
                        swal({
                            title: "Error!",
                            text: "Password should be Match",
                            icon: "warning",
                            button: "OK"
                        });
                    } else if (!email.match(mailFormat))
                    {
                        swal({
                            title: "Error!",
                            text: "Invalid Email Address",
                            icon: "warning",
                            button: "OK"
                        });
                    } else
                    {
                        var formdata = new FormData();
                        formdata.append("fullname", fullname);
                        formdata.append("email", email);
                        formdata.append("incharge", incharge);
                        formdata.append("mobile", mobile);
                        formdata.append("password", password);
                        formdata.append("address", address);
                        formdata.append("description", description);
                        formdata.append("photo", photo);



                        var url = "./recruitersignup";

                        fetch(url, {method: "POST", body: formdata})
                                .then(response => response.text())
                                .then(ans => renderAsHtml(ans));
                    }
                }
            }
            function renderAsHtml(ans)
            {
                console.log(ans);

                if (ans.match("Fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Email Already Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Signup Success",
                        icon: "success",
                        button: "OK"
                    })
                            .then((value) => {
                                window.open("http://localhost:8080/recruiter_login.jsp", "_top");
                            });

                }
            }

            function passwordstrength()
            {
                var s = document.getElementById("password").value;

                if (s.length <= 5) {
                    document.getElementById("passlabel").innerHTML = "Poor - Atleast 1 Uppercase, 1 Lowercase, 1 Digits, 1 Special Characters";
                    document.getElementById("passlabel").style.color = "red";
                    document.getElementById("passlabel").className = "mt-1 alert alert-danger";
                } else if (s.length > 5 && s.length <= 8) {
                    document.getElementById("passlabel").innerHTML = "fair - Atleast 1 Uppercase, 1 Lowercase, 1 Digits, 1 Special Characters";
                    document.getElementById("passlabel").style.color = "orange";
                    document.getElementById("passlabel").className = "mt-1 alert alert-warning";
                } else if (s.length > 8 && s.length <= 15) {
                    document.getElementById("passlabel").innerHTML = "Good - Atleast 1 Uppercase, 1 Lowercase, 1 Digits, 1 Special Characters";
                    document.getElementById("passlabel").style.color = "blue";
                    document.getElementById("passlabel").className = "mt-1 alert alert-primary";
                } else if (s.length > 15) {
                    document.getElementById("passlabel").innerHTML = "Excellent - All Requirements are fullfilled";
                    document.getElementById("passlabel").style.color = "green";
                    document.getElementById("passlabel").className = "mt-1 alert alert-success";
                }
            }

            function removelabel()
            {
                document.getElementById("passlabel").innerHTML = "";
                document.getElementById("passlabel").style.color = "";
                document.getElementById("passlabel").className = "";
            }

        </script>

    </head>
    <body>

        <%@include file="public_navbar.jsp"%>

        <div class="container-fluid" style="margin-top:75px">

            <div class="row">

                <div class="col-md-7 mt-5" style="background-color: white">
                    <img src="images/9713606_4208421.jpg" class="img-fluid" alt="sign up" style="padding:90px">
                </div>


                <div class="col-md-5 mt-2" id="back">
                    <form id="hideform">
                        <h1 class="text-center" style="color:#233265;text-shadow: 2px 2px 8px white"><b>Recruiter Signup <i class="fa fa-briefcase" aria-hidden="true"></i></b></h1>


                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="fullname" style="color:#233265"><b>Company Name <label style="color:red"> *</label></b></b></label>
                                    <input type="text" required name="fullname" id="fullname" placeholder="Company Name"
                                           class="form-control">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="email" style="color:#233265"><b>Email <label style="color:red"> *</label></b></b></label>
                                    <input type="email" required name="email" id="email" placeholder="Email"
                                           class="form-control" onchange="validateemail()">

                                </div>
                            </div>
                        </div>


                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="incharge" style="color:#233265"><b>In-charge Name <label style="color:red"> *</label></b></b></label>
                                    <input type="text" required name="incharge" id="incharge" placeholder="In-charge Name"
                                           class="form-control">

                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="mobileno" style="color:#233265"><b>Mobile No <label style="color:red"> *</label></b></b></label>
                                    <input type="tel" required name="mobileno" id="mobileno" placeholder="Mobile-No"
                                           class="form-control" maxlength="10">

                                </div>
                            </div>
                        </div>

                        
                        <div class="mb-2">
                            <label for="description" class=' text-center' style="color:#233265"><b>Company Description <label style="color:red"> *</label></b></label>
                            <textarea required name="description" id="description" placeholder="Description" class="form-control" ></textarea>
                        </div>

                        
                        <div class="mb-2">
                            <label for="address" class=' text-center' style="color:#233265"><b>Address <label style="color:red"> *</label></b></label>
                            <textarea required name="address" id="address" placeholder="Address" class="form-control" ></textarea>
                        </div>

                        
                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="password" style="color:#233265"><b>Password <label style="color:red"> *</label></b></b></label>
                                    <input type="password" required name="password" id="password" placeholder="Password"
                                           class="form-control" onkeyup="passwordstrength()" onchange="removelabel()">
                                    <label id="passlabel"></label>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2">
                                    <label for="confirmpassword" style="color:#233265"><b>Confirm Password <label style="color:red"> *</label></b></b></label>
                                    <input type="password" required name="confirmpassword" id="confirmpassword" placeholder="Confirm Password"
                                           class="form-control" onchange="checkconfirmpassword()">
                                </div>
                            </div>
                        </div>

                        <div class="mb-3">
                            <label for="photo" style="color:#233265"><b>Photo </b></label>
                            <input type="file" required name="photo" id="photo" 
                                   class="form-control">

                        </div>

                        <div class="row mb-3">
                            <div class="col-md-12 d-grid">
                                <button type="button" value="sign up" class="btn butt mt-2" style="margin:3px" onclick="recruitersignup()">Create Account</button>
                            </div>
                        </div>

                        <div class="row" align="center">
                            <div class="col-md-12 d-grid">
                                <label  class="custom-control-label" style="color:#233265">By Signing Up, you agree to our <span style="color:#ba0000">Terms of use</span> & <span style="color:#ba0000">Privacy Policy</span></label>
                            </div>
                        </div>

                        <div class="row" align="center">
                            <div class="col-md-12 d-grid">
                                <label  class="custom-control-label" style="color:#233265"><b>Already have an account ? </b><a href="recruiter_login.jsp" style="color:#D44960"
                                                                                                                               >login</a></label>
                            </div>
                        </div>

                    </form>

                </div>




            </div>
        </div>

        <%@include file="public_footer.jsp"%>
    </body>
</html>

