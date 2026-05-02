<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>All Categories</title>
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

            div.content {
                margin-left: 250px;
                padding: 1px 16px;

            }

            .btn-category{
                background-color:  #233265;
                color:white;
            }

            .btn-category:hover {
                /*                background-color:  #ecb2dc;*/
                background-color: #EE7096;
                color:white;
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

        </style>

        <script>

            // View Category Code
            function getcategory()
            {
                var url = "./getcategoriesfromDB";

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
                              <caption>Categories Table</caption>
                                <thead class="tablehead">
                                    <tr>
                                        <th class="text-center">Sr.No</th>
                                        <th class="text-center">Category Name</th>
                                        <th class="text-center">Category Description</th>
                                        <th class="text-center">Category Photo</th>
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
                                        <td align="center">` + mainobj.category_name + `</td>
                                        <td align="center">` + mainobj.category_description + `</td>
                                        <td align="center"><img src= "myuploads/` + mainobj.category_photo + `" class="img-fluid logo"></td>
                                        <td class="text-center">
                                            <button class="btn butt" onclick="delcategory('` + mainobj.category_id + `')">Delete <i class="fa fa-trash"></i></button>
                                            <button class="btn butt" data-bs-toggle='modal' data-bs-target='#editcategory' onclick="editcategory('` + mainobj.category_id + `')">Edit <i class="fa fa-pencil"></i></button>
                                        </td>
                                    </tr>`;
                    count++;
                }

                output += `</tbody></table>`;

                document.getElementById("out").innerHTML = output;
            }


            // Add Category Code
            function addcategory()
            {
                var categoryname = document.getElementById("categoryname").value;
                var categorydescription = document.getElementById("categorydescription").value;
                var categoryphoto = document.getElementById("categoryimage").files[0];

                var formdata = new FormData();
                formdata.append("categoryname", categoryname);
                formdata.append("categorydescription", categorydescription);
                formdata.append("categoryphoto", categoryphoto);

                var url = "./addcategory";

                fetch(url, {method: "POST", body: formdata})
                        .then(response => response.text())
                        .then(ans => renderAsHtml1(ans));
            }
            function renderAsHtml1(ans)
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
                } 
                else
                {
                    swal({
                        title: "Success!!",
                        text: "Category Added Successfully",
                        icon: "success",
                        button: "OK",
                        dangerMode: true

                    })
                            .then((value) => {
                                if (value) {
                                    location.reload();
                                } else {

                                }
                            });

                }
            }


            // Delete Category Code
            function delcategory(id)
            {
                console.log(id);

                var url = "./delcategoryinDB?id=" + id;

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
                        text: "Category Already Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    location.reload();
                }
            }


            // Edit Category Code
            function editcategory(id)
            {
                console.log(id);

                var url = "./editcategoryinDB?id=" + id;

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

                console.log(arr[0].category_id);
                console.log(arr[0].category_name);
                console.log(arr[0].category_description);
                console.log(arr[0].category_photo);


                document.getElementById("editcategoryid").value = arr[0].category_id;
                document.getElementById("editcategoryname").value = arr[0].category_name;
                document.getElementById("editcategorydescription").value = arr[0].category_description;
                document.getElementById("image").src = "myuploads/" + arr[0].category_photo;
            }


            // Update Category Code
            function updatecategory()
            {
                var categoryid = document.getElementById("editcategoryid").value;
                var categoryname = document.getElementById("editcategoryname").value;
                var categorydescription = document.getElementById("editcategorydescription").value;
                var categoryphoto = document.getElementById("editcategoryimage").files[0];

                var formdata = new FormData();
                formdata.append("categoryid", categoryid);
                formdata.append("categoryname", categoryname);
                formdata.append("categorydescription", categorydescription);
                formdata.append("categoryphoto", categoryphoto);

                console.log(categoryid);
                console.log(categoryname);
                console.log(categorydescription);
                console.log(categoryphoto);

                var url = "./updatecategoryinDB";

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
                        text: "Category ID Already Exists",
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
    <body onload="getcategory()">
        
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
                    <h1 class="text-center p-3" style="color:white"><img class="img-fluid logo1" src="images/category.png" alt="students"> Categories</h1>
                </div>
            </div>
        </div>

        <div class="content" style="margin-bottom: 47px">
            <div class="container">
                <h4>Add<i class="fa fa-plus fa-2x p-3" data-bs-toggle="modal" data-bs-target="#addcategory" style="color:#EE7096"></i></h4>
                <br>

                <div class="table-responsive">
                    <div id="out">

                    </div>
                </div>

            </div>
        </div>

        <div class="modal fade" id="addcategory">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Add Category</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event">

                                <div class="form-group mb-3">
                                    <label for="categoryname" class="text-center" style="color:#233265"><b>Category Name:</b></label>
                                    <input type="text" id="categoryname" name="categoryname" required="" placeholder="Enter Category Name" class="form-control">
                                </div>


                                <div class="form-group mb-3">
                                    <label for="categorydescription" class="text-center" style="color:#233265"><b>Category Description:</b></label>
                                    <textarea name="categorydescription" id="categorydescription" required="" placeholder="Enter Category Description" class="form-control"></textarea>
                                </div>


                                <div class="form-group mb-3">
                                    <label for="categoryimage" style="color:#233265"><b>Category Photo: </b></label>
                                    <input type="file" name="categoryimage" id="categoryimage" class="form-control">
                                </div>

                                <div class=" form-group" align="center">
                                    <input type="button" value="Add Category" class="btn btn-category" onclick="addcategory()">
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

        <div class="modal fade" id="editcategory">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Edit Category</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event1">

                                <input type="hidden" name="editcategoryid" id="editcategoryid">

                                <div class="form-group mb-3">

                                    <label for="editcategoryname" class="text-center" style="color:#233265"><b>Category Name:</b></label>
                                    <input  type="text" id="editcategoryname" name="editcategoryname" required=""

                                            placeholder="Category Name" class="form-control">
                                </div>


                                <div class="form-group mb-3">

                                    <label for="editcategorydescription" class="text-center" style="color:#233265"><b>Category Description:</b></label>
                                    <textarea name="editcategorydescription" id="editcategorydescription" required=""

                                              placeholder="Category Description"
                                              class="form-control"></textarea>

                                </div>

                                <!--                                    <div class="form-group mb-3">
                                                                        <label for="editcategoryimage" style="color:#233265"><b>Category Photo: </b></label>
                                                                        <input type="file" class="form-control" id="categoryimage">
                                                                        <img align="center" id="editcategoryimage" src="" alt="" style="height: 100px">
                                                                    </div>-->

                                <div class="form-group mb-3">
                                    <label for="editcategoryimage" style="color:#233265"><b>Category Photo: </b></label>
                                    <input type="file" name="editcategoryimage" id="editcategoryimage" class="form-control">
                                    <img align="center" id="image" src="" alt="" style="height: 100px">
                                </div>


                                <div class=" form-group" align="center">
                                    <input type="button" value="Update" class="btn btn-category" name="Update" onclick="updatecategory()">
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

