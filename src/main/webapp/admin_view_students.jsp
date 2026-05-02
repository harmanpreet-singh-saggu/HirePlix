<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Students</title>
        <%@include file="admin_header.jsp"%>

        <style>
            .logo1{
                width: 50px;
                height: 50px;
            }

            .logo
            {
                width:100px;
                height:100px;
            }

            .table td{
                background-color: #e8e6e6;
                border:solid 1px black;
            }
            .tablehead th{
                background-color: #006E67;
                color:white;
                border:solid 1px black;
            }

            div.content {
                margin-left: 260px;
                padding: 1px 16px;

            }

        </style>

        <script>

            function callfunctions()
            {
                getstudents();
                getdepartments();
            }

            // Code for View students
            function getstudents()
            {
                var url = "./getstudentsfromDB";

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
                var count = 1;

                var output = `<table class="table table-hover" >
                                  <caption>Student Table</caption>
                                    <thead class="tablehead">
                                        <tr>
                                            <th class="text-center">Sr.No</th>
                                            <th class="text-center">First Name</th>
                                            <th class="text-center">Last Name</th>
                                            <th class="text-center">Email</th>
                                            <th class="text-center">Mobile No</th>
                                            <th class="text-center">Photo</th>
                                            <th class="text-center">Controls</th>
                                        </tr>
                                    </thead>
                                 <tbody>`;
                for (var i = 0; i < arr.length; i++)
                {
                    let mainobj = arr[i];
                    output += `
                                        <tr>
                                            <td align="center">` + count + `</td>
                                            <td align="center">` + mainobj.first_name + `</td>
                                            <td align="center">` + mainobj.last_name + `</td>
                                            <td align="center">` + mainobj.email + `</td>
                                            <td align="center">` + mainobj.mobile_no + `</td>
                                            <td align="center"><img src= "myuploads/` + mainobj.photo + `" class="img-fluid logo"></td>
                                            <td class="text-center">
                                                
                                                <button class="btn butt" onclick="delstudent('` + mainobj.email + `')">Delete <i class="fa fa-trash"></i></button>
                                                <button class="btn butt" data-bs-toggle='modal' data-bs-target='#editstudent' onclick="editstudent('` + mainobj.email + `')">Edit <i class="fa fa-pencil"></i></button>
                                            </td>
                                        </tr>`;
                    count++;
                }

                output += `</tbody></table>`;

                document.getElementById("studentout").innerHTML = output;
            }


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

            function addstudent()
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
                                .then(ans => renderAsHtml2(ans));
                    }
                }
            }
            function renderAsHtml2(ans)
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
                                location.reload();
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


            // Code for Delete student
            function delstudent(email)
            {
                console.log(email);

                var url = "./delstudentinDB?email=" + email;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml3(ans));
            }
            function renderAsHtml3(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Category Already Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    location.reload();
                }
            }


            // Edit student Code
            function editstudent(email)
            {

                var url = "./editstudentinDB?email=" + email;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                document.getElementById("editdepartmentid").value = arr[0].department_id;
                document.getElementById("editfirstname").value = arr[0].first_name;
                document.getElementById("editlastname").value = arr[0].last_name;
                document.getElementById("editemail").value = arr[0].email;
                document.getElementById("editmobileno").value = arr[0].mobile_no;
                document.getElementById("image").src = "myuploads/" + arr[0].photo;
            }


            // Update student Code
            function updatestudent()
            {
                var departmentid = document.getElementById("editdepartmentid").value;
                var firstname = document.getElementById("editfirstname").value;
                var lastname = document.getElementById("editlastname").value;
                var email = document.getElementById("editemail").value;
                var mobileno = document.getElementById("editmobileno").value;
                var photo = document.getElementById("editstudentimage").files[0];

                var formdata = new FormData();
                formdata.append("departmentid", departmentid);
                formdata.append("firstname", firstname);
                formdata.append("lastname", lastname);
                formdata.append("email", email);
                formdata.append("mobileno", mobileno);
                formdata.append("photo", photo);

                var url = "./updatestudentinDB";

                fetch(url, {method: "POST", body: formdata})
                        .then(response => response.text())
                        .then(ans => renderAsHtml5(ans));
            }
            function renderAsHtml5(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Department ID Already Exists",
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



        </script>

    </head>
    <body onload="callfunctions()">
        
        <%
            String adminemail = (String)(session.getAttribute("adminemail"));
            
            if(adminemail==null)
            {
                response.sendRedirect("admin_login.jsp");
            }
        %>

        <%@include file="admin_navbar.jsp"%>
        <div class="container-fluid" style="background-color:#003B37">
            <div class="row" style="padding-left:124px">
                <div class="col-sm-12">
                    <h1 class="text-center p-3" style="color:white"><img class="img-fluid logo1" src="images/graduated.png" alt="students"> Students</h1>
                </div>
            </div>
        </div>

        <div class="content" style="margin-bottom: 47px">
            <div class="container">
                <h4>Add<i class="fa fa-plus fa-2x p-3" data-bs-toggle="modal" data-bs-target="#addstudent" style="color:#EE7096"></i></h4>
                <br>

                <div class="table-responsive">
                    <div id="studentout">

                    </div>
                </div>

            </div>
        </div>

        <div class="modal fade" id="addstudent">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Add Student</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event">

                                <div class="form-group mb-3">
                                    <label for="fname" class="text-center" style="color:#233265"><b>First Name:</b></label>
                                    <input type="text" id="fname" name="fname" required="" placeholder="Enter First Name" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="lname" class="text-center" style="color:#233265"><b>Last Name:</b></label>
                                    <input type="text" id="lname" name="lname" required="" placeholder="Enter Last Name" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="email" class="text-center" style="color:#233265"><b>Email:</b></label>
                                    <input type="text" id="email" name="email" required="" placeholder="Enter Email" class="form-control" onchange="validateemail()">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="mobile" class="text-center" style="color:#233265"><b>Mobile-No:</b></label>
                                    <input type="tel" id="mobile" name="mobile" required="" placeholder="Enter Mobile-No" class="form-control" maxlength="10">
                                </div>

                                <div class="mb-3">
                                    <label for="password" style="color:#233265"><b>Password <span style="color:red">*</span></b></label>
                                    <input type="password" required name="password" id="password" placeholder="Password"
                                           class="form-control" onkeyup="passwordstrength()" onchange="removelabel()">
                                    <label id="passlabel"></label>
                                </div>

                                <div class="mb-3">
                                    <label for="confirmpassword" style="color:#233265"><b>Confirm Password <span style="color:red">*</span></b></label>
                                    <input type="password" required name="confirmpassword" id="confirmpassword" placeholder="Confirm Password"
                                           class="form-control" onchange="checkconfirmpassword()">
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

                                <div class=" form-group" align="center">
                                    <input type="button" value="Add New Student" class="btn butt btn-category" onclick="addstudent()">
                                </div>

                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-category close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editstudent">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Edit Student</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event1">

                                <input type="hidden" name="editdepartmentid" id="editdepartmentid">

                                <div class="form-group mb-3">

                                    <label for="editfirstname" class="text-center" style="color:#233265"><b>First Name:</b></label>
                                    <input  type="text" id="editfirstname" name="editfirstname" required=""

                                            placeholder="First Name" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">

                                    <label for="editlastname" class="text-center" style="color:#233265"><b>Last Name:</b></label>
                                    <input  type="text" id="editlastname" name="editlastname" required=""

                                            placeholder="Last Name" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">

                                    <label for="editemail" class="text-center" style="color:#233265"><b>Email:</b></label>
                                    <input  type="text" id="editemail" name="editemail" required=""

                                            placeholder="Email" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">

                                    <label for="editmobileno" class="text-center" style="color:#233265"><b>Mobile-No:</b></label>
                                    <input  type="text" id="editmobileno" name="editmobileno" required=""

                                            placeholder="Mobile No" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="editstudentimage" style="color:#233265"><b>Student Photo: </b></label>
                                    <input type="file" name="editstudentimage" id="editstudentimage" class="form-control">
                                    <img align="center" id="image" src="" alt="" style="height: 100px">
                                </div>


                                <div class=" form-group" align="center">
                                    <input type="button" value="Update" class="btn butt btn-category" name="Update" onclick="updatestudent()">
                                </div>


                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-category close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </body>
</html>

