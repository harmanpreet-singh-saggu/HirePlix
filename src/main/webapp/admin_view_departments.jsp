<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Departments</title>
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
                getdepartments();
            }

            // Code for View students
            function getdepartments()
            {
                var url = "./getdepartments";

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
                                  <caption>Department Table</caption>
                                    <thead class="tablehead">
                                        <tr>
                                            <th class="text-center">Sr.No</th>
                                            <th class="text-center">Department Name</th>
                                            <th class="text-center">Department Description</th>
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
                                            <td align="center">` + mainobj.department_name + `</td>
                                            <td align="center">` + mainobj.department_description + `</td>
                                            <td align="center"><img src= "myuploads/` + mainobj.department_photo + `" class="img-fluid logo"></td>
                                            <td class="text-center">
                                                
                                                <button class="btn butt mb-2" onclick="deldepartment('` + mainobj.department_id + `')">Delete <i class="fa fa-trash"></i></button>
                                                <button class="btn butt mb-2" data-bs-toggle='modal' data-bs-target='#editdepartment' onclick="editdepartment('` + mainobj.department_id + `')">Edit <i class="fa fa-pencil"></i></button>
                                            </td>
                                        </tr>`;
                    count++;
                }

                output += `</tbody></table>`;

                document.getElementById("departmentout").innerHTML = output;
            }


            function adddepartment()
            {
                var name = document.getElementById("name").value;
                var description = document.getElementById("description").value;
                var photo = document.getElementById("photo").files[0];

                if (name === "" || description === "")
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
                        formdata.append("description", description);
                        formdata.append("photo", photo);

                        var url = "./adddepartment";

                        fetch(url, {method: "POST", body: formdata})
                                .then(response => response.text())
                                .then(ans => renderAsHtml1(ans));
                    
                }
            }
            function renderAsHtml1(ans)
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
                        text: "Added Success",
                        icon: "success",
                        button: "OK"
                    })
                            .then((value) => {
                                location.reload();
                            });

                }
            }


            // Code for Delete department
            function delstudent(id)
            {
                var url = "./deldepartmentinDB?id=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml2(ans));
            }
            function renderAsHtml2(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "ID not Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    location.reload();
                }
            }


            // Edit department Code
            function editdepartment(id)
            {

                var url = "./editdepartmentinDB?id=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml3(ans));
            }
            function renderAsHtml3(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                document.getElementById("editdepartmentid").value = arr[0].department_id;
                document.getElementById("editname").value = arr[0].department_name;
                document.getElementById("editdescription").value = arr[0].department_description;
                document.getElementById("image").src = "myuploads/" + arr[0].department_photo;
            }


            // Update department Code
            function updatedepartment()
            {
                var departmentid = document.getElementById("editdepartmentid").value;
                var name = document.getElementById("editname").value;
                var description = document.getElementById("editdescription").value;
                var photo = document.getElementById("editdepartmentimage").files[0];

                var formdata = new FormData();
                formdata.append("departmentid", departmentid);
                formdata.append("name", name);
                formdata.append("description", description);
                formdata.append("photo", photo);

                var url = "./updatedepartmentinDB";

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
                        text: "Department ID not Exists",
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
                    })
                    .then((value) => {
                                location.reload();
                            });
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
                    <h1 class="text-center p-3" style="color:white"><img class="img-fluid logo1" src="images/corporate.png" alt="students"> Departments</h1>
                </div>
            </div>
        </div>

        <div class="content" style="margin-bottom: 47px">
            <div class="container">
                <h4>Add<i class="fa fa-plus fa-2x p-3" data-bs-toggle="modal" data-bs-target="#adddepartment" style="color:#EE7096"></i></h4>
                <br>

                <div class="table-responsive">
                    <div id="departmentout">

                    </div>
                </div>

            </div>
        </div>
        
        <div class="modal fade" id="adddepartment">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Add Department</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event">

                                <div class="form-group mb-3">
                                    <label for="name" class="text-center" style="color:#233265"><b>Department Name:</b></label>
                                    <input type="text" id="name" name="name" required="" placeholder="Enter Name" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="description" class="text-center" style="color:#233265"><b>Department Description:</b></label>
                                    <input type="text" id="description" name="description" required="" placeholder="Enter Description" class="form-control">
                                </div>
                                
                                <div class="mb-3">
                                    <label for="photo" style="color:#233265"><b>Department Photo:</b></label>
                                    <input type="file" required name="photo" id="photo" 
                                           class="form-control">

                                </div>

                                <div class=" form-group" align="center">
                                    <input type="button" value="Add New Student" class="btn butt btn-category" onclick="adddepartment()">
                                </div>

                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn butt btn-category close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="editdepartment">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Edit Department</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event1">

                                <input type="hidden" name="editdepartmentid" id="editdepartmentid">

                                <div class="form-group mb-3">

                                    <label for="editname" class="text-center" style="color:#233265"><b>Department Name:</b></label>
                                    <input  type="text" id="editname" name="editname" required="" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">

                                    <label for="editdescription" class="text-center" style="color:#233265"><b>Department Description:</b></label>
                                    <input  type="text" id="editdescription" name="editdescription" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="editdepartmentimage" style="color:#233265"><b>Department Photo: </b></label>
                                    <input type="file" name="editdepartmentimage" id="editdepartmentimage" class="form-control">
                                    <img align="center" id="image" src="" alt="" style="height: 100px">
                                </div>

                                <div class=" form-group" align="center">
                                    <input type="button" value="Update" class="btn butt btn-category" name="Update" onclick="updatedepartment()">
                                </div>


                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn butt btn-category close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

    </body>
</html>

