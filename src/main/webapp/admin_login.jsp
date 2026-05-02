<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Admin Login</title>

        <%@include file="public_header.jsp"%>


        <style>

            #formback {
                /*                background-image: linear-gradient(to bottom ,#FBF6E0 ,#FFE1ED);*/
                /*                background-color:#FBF6E0;*/
                padding-top: 65px;
                padding-left: 100px;
                padding-right: 100px;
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

            function login()
            {
                var email = document.getElementById("email").value;
                var password = document.getElementById("password").value;

                if (email === "" || password === "")
                {
                    swal({
                        title: "Error!",
                        text: "Please fill all details !!",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    var formdata = new FormData();
                    formdata.append("email", email);
                    formdata.append("password", password);

                    var url = "./adminlogincheck";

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
                        text: "Admin Login Success",
                        icon: "success",
                        button: "OK"
                    });
                    window.open("http://localhost:8080/admin_homepage.jsp", "_top");
                }
            }

        </script>

    </head>
    <body id="body">


        <!--Include Navbar-->
        <%@include file="public_navbar.jsp"%>

        <div class="container" style="margin-top:130px;margin-bottom: 50px;box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;">
            <div class="row">
                <div class="col-sm-6" style="background-color:white;padding:10px">
                    <img src="images/7140739_3515462.jpg" class="img-fluid" alt="login" width="550" height="550">
                </div>

                <div class="col-md-6" align="center" id="formback" style="background-color:white">
                    <form>
                        <img src="images/system-administrator.png" class="img-fluid" alt="login logo" width="50" height="50">
                        <h1 class="text-center mb-5 " style="color:#233265">Login as a Admin User</h1>

                        <div class="form-group mb-4" id=paddingtop>
                            <label for="email" class=' text-center' style="color:#233265"><b>Email</b></label>
                            <input type="text" required name="Username" id="email" placeholder="Email" class="form-control">
                        </div>

                        <div class="form-group mb-4">
                            <label for="password" class="text- text-center" style="color:#233265"><b>Password</label>
                            <input type="password" required name="password" id="password" placeholder="Password" class="form-control">
                        </div>

                        <div class="row mt-5 ">
                            <div class="col-md-12 d-grid">
                                <input type="button" class="btn butt" onclick="login()" value="Log in">
                            </div>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <%@include file="public_footer.jsp"%>
    </body>
</html>

