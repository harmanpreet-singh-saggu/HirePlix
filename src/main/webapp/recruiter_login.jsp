
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Recruiter Login</title>
        
        <%@include file="public_header.jsp"%>
        
        
        <style>   
  
            
            #back23{
                padding-top:50px;
                padding-right:100px;
                padding-left:90px;
                padding-bottom:50px;
            }
            
            span {
                display: flex;
                flex-direction: row;
            }
            span:before, span:after{
                content: "";
                flex: 1 1;
                border-bottom: 0.5px solid;
                margin: auto;
            }
            span:before {
                margin-right: 10px
            }
            span:after {
                margin-left: 10px
            }
        </style>
        
        <script>

            function recruiterlogin()
            {
                var name = document.getElementById("name").value;
                var email = document.getElementById("email").value;
                var password = document.getElementById("password").value;


                if (name === "" || email === "" || password === "")
                {
                    swal({
                        title: "Error!",
                        text: "Please Fill All Required Details",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    var formdata = new FormData();
                    formdata.append("name", name);
                    formdata.append("email", email);
                    formdata.append("password", password);

                    var url = "./recruiterlogin";

                    fetch(url, {method: "POST", body: formdata})
                            .then(response => response.text())
                            .then(ans => renderAsHtml(ans));
                }
            }

            function renderAsHtml(ans)
            {
                console.log(ans);

                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Email or Password is Incorrect !!",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Login Success",
                        icon: "success",
                        button: "Proceed",
                        dangerMode: true
                        
                    })
                            .then((value) => {
                                if (value) {
                                    window.open("http://localhost:8080/recruiter_homepage.jsp", "_top");
                                } else {
                                    
                                }
                            });
                }
            }

        </script>
        
    </head>
    <body>
        
        <%@include file="public_navbar.jsp"%>
        
        <div class="container" style="margin-top:125px;margin-bottom: 40px;box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;">
            <div class="row">    
                <div class="col-sm-6" style="padding-top:65px;padding-left:65px;padding-right:65px">
                    <img src="images/4957412_Mobile-login-Cristina.jpg" class="img-fluid" alt="login">
                </div>
                
                <div class="col-sm-6" align="center" id="back23">
                    <form>
                        <h1><i class="fa fa-briefcase" aria-hidden="true" style="color:#2B3056"></i></h1>
                        <h1 class="text-center mb-5 " style="color:#2B3056">Recruiter Login</h1>

                        <div class="mb-2"  align="left">
                            <label for="name" class=' text-center' style="color:#2B3056"><b>In-Charge Name <label style="color:red"> *</label></b></label>
                            <input type="text" required name="name" id="name" placeholder="Enter Name" class="form-control">
                        </div>
                        
                        <div class="mb-2"  align="left">
                            <label for="email" class=' text-center' style="color:#2B3056"><b>Email <label style="color:red"> *</label></b></label>
                            <input type="text" required name="email" id="email" placeholder="Enter Email" class="form-control" >
                        </div>

                        <div class="mb-2" align="left">
                            <label for="password" class="text- text-center" style="color:#2B3056"><b>Password <label style="color:red"> *</label></b></label>
                            <input type="password" required name="password" id="password" placeholder="Enter Password" class="form-control" >
                        </div>
                        
                        <div class="mb-3" align="left">
                            <a href="" class="text-center" style="color:#D44960"><b>Forgot Password ? </b></a>
                            
                        </div>

                        <div class="row mt-5 mb-2">
                            <div class="col-md-12 d-grid">
                                <button type="button" class="btn butt"  onclick="recruiterlogin()">Log in</button>
                            </div>
                        </div>
                        
                        <div class="row" align="center">
                            <div class="col-md-12 d-grid">
                                <label  class="custom-control-label" style="color:#233265"><b>Don't have an account ? </b><a href="recruiter_signup.jsp" style="color:#D44960"
                                                                                                                         >Signup</a></label>
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>
        
        <%@include file="public_footer.jsp"%>
    </body>
</html>

