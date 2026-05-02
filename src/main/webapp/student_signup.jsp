<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Student Signup</title>
        <%@include file="public_header.jsp"%>

        <style>

            #back{
                padding: 30px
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

            function getdepartments()
            {
                console.log("hello");
                var url = "./getdepartments";
                
                fetch(url)
                                .then(response => response.text())
                                .then(ans => renderAsHtml1(ans));

            }
            function renderAsHtml1(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                var output = ``;

                for (var i = 0; i < arr.length; i++)
                {
                    let mainobj = arr[i];
                    output += `<option value=` + mainobj.department_id + `>` + mainobj.department_name + `</option>`;
                }

                document.getElementById("out").innerHTML = output;
            }
            
            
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

            function signup()
            {
                var deptid = document.getElementById("out").value;
                var firstname = document.getElementById("fname").value;
                var lastname = document.getElementById("lname").value;
                var email = document.getElementById("email").value;
                var mobile = document.getElementById("mobile").value;
                var password = document.getElementById("password").value;
                var confirmpassword = document.getElementById("confirmpassword").value;
                var photo = document.getElementById("photo").files[0];

                var mailFormat = /\S+@\S+\.\S+/;

                if (firstname === "" || lastname === "" || email === "" || mobile === "" || password === "")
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
                        formdata.append("firstname", firstname);
                        formdata.append("lastname", lastname);
                        formdata.append("email", email);
                        formdata.append("mobile", mobile);
                        formdata.append("password", password);
                        formdata.append("deptid", deptid);
                        formdata.append("photo", photo);



                        var url = "./signupdetails";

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
                                window.open("http://localhost:8080/student_login.jsp", "_top");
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
    <body id="con" onload="getdepartments()">


        <%@include file="public_navbar.jsp"%>

        <div class="container-fluid" style="margin-top:75px">

            <div class="row">

                <div class="col-lg-6 col-sm-12" style="padding-left:80px;padding-right:80px">
                    <img src="images/4058743_2122017_1.jpg" class="img-fluid" alt="sign up" width="1206" height="812" style="padding-top: 80px;padding-bottom: 75px;padding-left: 4px" >
                </div>

                <div class="col-lg-6 mt-2 col-sm-12" id="back">
                    <form>
                        <h1 class="text-center mb-2" style="color:#009990;text-shadow: 2px 2px 8px white"><b>Register Here <i class="fa fa-arrow-circle-down" aria-hidden="true"></i></b></h1>
                        <h4 class="text-center mb-3" style="color:#D44960;text-shadow: 2px 2px 8px white"><b>Basic Details</b></h4>
                      
                        <div class="row">
                            <div class="col-md-6 col-sm-12">
                                <div class="mb-3" >
                                    <label for="fname" style="color:#233265"><b>First Name <span style="color:red">*</span></b></label>
                                    <input type="text" required name="fname" id="fname" placeholder="First Name"
                                           class="form-control">
                                </div>
                            </div>
                            <div class="col-md-6 col-sm-12">
                                <div class="mb-3" >
                                    <label for="lname" style="color:#233265"><b>Last Name <span style="color:red">*</span></b></label>
                                    <input type="text" required name="lname" id="lname" placeholder="Last Name"
                                           class="form-control">

                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-3" >
                                    <label for="email" style="color:#233265"><b>Email <span style="color:red">*</span></b></label>
                                    <input type="email" required name="email" id="email" placeholder="Email"
                                           class="form-control" onchange="validateemail()">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-3" >
                                    <label for="mobile" style="color:#233265"><b>Mobile-No <span style="color:red">*</span></b></label>
                                    <input type="tel" required name="mobile" id="mobile" placeholder="Mobile No"
                                           class="form-control" maxlength="10">

                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-3">
                                    <label for="password" style="color:#233265"><b>Password <span style="color:red">*</span></b></label>
                                    <input type="password" required name="password" id="password" placeholder="Password"
                                           class="form-control" onkeyup="passwordstrength()" onchange="removelabel()">
                                    <label id="passlabel"></label>

                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-3">
                                    <label for="confirmpassword" style="color:#233265"><b>Confirm Password <span style="color:red">*</span></b></label>
                                    <input type="password" required name="confirmpassword" id="confirmpassword" placeholder="Confirm Password"
                                           class="form-control" onchange="checkconfirmpassword()">
                                </div>
                            </div>
                        </div>


                        <div class="mb-3">
                            <label for="confirmpassword" style="color:#233265"><b>Select Department <span style="color:red">*</span></b></label>
                            <select class="form-select" id="out">

                            </select>
                        </div>

                        <div class="mb-3">
                            <label for="photo" style="color:#233265"><b>Photo </b></label>
                            <input type="file" required name="photo" id="photo" 
                                   class="form-control">

                        </div>


                        <div class=" custom-control custom-checkbox mb-3">
                            <input type="checkbox" class="custom-control-input" id="check3">
                            <label class="custom-control-label" for="check3"  style="color:#233265">I agree to the <span style="color:#ba0000">Terms & Conditions</span> , <span style="color:#ba0000">Privacy Policy</span> and <span style="color:#ba0000">Terms & Policy</span></label>
                        </div>

                        <div class="row">
                            <div class="col-sm-3">

                            </div>
                            <div class="col-md-6 d-grid">
                                <button type="button" value="sign up" class="btn butt mt-2" style="margin:3px" onclick="signup()">Sign
                                    Up</button>
                            </div>
                            <div class="col-sm-3">

                            </div>
                        </div>

                        <p class="text-center" style="padding-top:8px;color:#233265"><b>Already have an account ?</b> <a href="student_login.jsp" style="color:#D44960"
                                                                                                                         >login</a></p>

                        <!--                        <div class="row">
                                                    <div class="col-md-12 d-grid">
                                                        <span class="or mb-3" style="color:#233265">Or Sign Up With</span>
                                                        <a href="#" class="btn btn-outline-danger btn-block mt-2" onclick="" style="padding-left: 110px;padding-right: 110px"><img src="images/search.png" alt="google" width="40" height="30" style="padding-right:10px ">Continue With Google</a>
                                                        <a href="#" class="btn btn-outline-primary btn-block mt-2" onclick="" style="padding-left: 110px;padding-right: 95px;margin-top: 4px;margin-bottom: 4px"><img src="images/facebook.png" alt="google" width="40" height="30" style="padding-right:10px ">Continue With Facebook</a>
                                                        <a href="#" class="btn btn-outline-dark btn-block mt-2" onclick="" style="padding-left: 110px;padding-right: 120px;"><img src="images/apple.png" alt="google" width="40" height="30" style="padding-right:10px ">Continue With Apple</a>
                                                    </div>
                                                </div>-->
                    </form>
                </div>
            </div>
        </div>

        <%@include file="public_footer.jsp"%>
    </body>
</html>
