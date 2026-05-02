<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Job Application</title>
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
            
            <%   
               String id = request.getParameter("job_id");
            %>
            var id = <%= id %>;

            function callfunctions()
            {
                getstudentdetails();
            }


            function getstudentdetails()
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

                let currentDate = new Date().toJSON().slice(0, 10);
                console.log(currentDate);
                
                document.getElementById("firstname").value = arr[0].first_name;
                document.getElementById("lastname").value = arr[0].last_name;
                document.getElementById("Email").value = arr[0].email;
                document.getElementById("mobile").value = arr[0].mobile_no;
                document.getElementById("applydate").value = currentDate;
            }


            function applyjob()
            {
                var firstname = document.getElementById("firstname").value;
                var lastname = document.getElementById("lastname").value;
                var email = document.getElementById("Email").value;
                var mobile = document.getElementById("mobile").value;
                var applydate = document.getElementById("applydate").value;
                var resume = document.getElementById("resume").files[0];
                
                var formdata = new FormData();
                formdata.append("firstname", firstname);
                formdata.append("lastname", lastname);
                formdata.append("email", email);
                formdata.append("mobile", mobile);
                formdata.append("jobid", id);
                formdata.append("applydate", applydate);
                formdata.append("resume", resume);
                formdata.append("status", "Pending");

                var url = "./applyjob";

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
                        text: "Already applied for this drive !!",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!",
                        text: "Applied Successful",
                        icon: "success",
                        button: "OK"
                    })
                    .then((value) => {
                               location.reload();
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

        <div class="container" style="margin-top:100px;margin-bottom: 50px">
            <div class="row">
                <div class="col-sm-6 mt-4">
                    <img src="images/Online resume-pana.png" class="img-fluid" alt="login">
                </div>

                <div class="col-md-6 mt-4" id="formback" style="padding-left: 70px;padding-right: 70px">
                    <div class="row">
                        <div class="col-sm-12">
                            <form>
                                <h1 class="mt-2" style="color:#009990" align="center"><b>Apply Job</b> <img src="images/resume.png " alt="logo" class="img-fluid logo1"></h1>
                                <div class="form-group mb-2">
                                    <label for="firstname" style="color:#233265;text-align: left"><b>First Name:</b></label>
                                    <input type="text" required name="firstname" id="firstname" placeholder="First Name" class="form-control" disabled="">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="lastname" style="color:#233265;text-align: left"><b>Last Name:</b></label>
                                    <input type="text" required name="lastname" id="lastname" placeholder="Last Name" class="form-control" disabled="">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="Email" class=' text-center' style="color:#233265"><b>Email:</b></label>
                                    <input type="email" required name="Email" id="Email" placeholder="Email" class="form-control" disabled="">
                                </div>

                                <div class="form-group mb-2">
                                    <label for="mobile" class="text- text-center" style="color:#233265"><b>Mobile No:</b></label>
                                    <input type="tel" required name="mobile" id="mobile" placeholder="Mobile No" class="form-control" disabled="">
                                </div>
                                
                                <div class="form-group mb-2">
                                    <label for="applydate" class="text- text-center" style="color:#233265"><b>Apply Date:</b></label>
                                    <input type="date" required name="applydate" id="applydate" placeholder="Apply Date" class="form-control" disabled="">
                                </div>

                                <div class="">
                                    <label for="resume" style="color:#233265"><b>Upload CV </b></label>
                                    <input type="file" required name="resume" id="resume" class="form-control">
                                </div>
                                
                                <div class="mt-1">
                                    <label style="color:#233265">If you not have Resume ? <a href="student_create_resume.jsp" style="color:red">Create CV</a></label>
                                </div>

                                <div class="row mt-3">
                                    <div class="col-sm-3">

                                    </div>
                                    <div class="col-md-6" align="center">
                                        <input type="button" class="btn butt" value="Apply Job" onclick="applyjob()">
                                        
                                    </div>
                                    <div class="col-sm-3">

                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@include file="student_footer.jsp"%>
    </body>
</html>

