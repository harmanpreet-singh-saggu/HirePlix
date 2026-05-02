<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>All Jobs</title>
        <%@include file="admin_header.jsp"%>

        <style>

            div.content {
                margin-left: 250px;
                padding: 1px 16px;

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


            function callfunctions()
            {
                getjobs();
                getcategory();
                getrecruiter();
            }

            // Code for View jobs
            function getjobs()
            {
                var url = "./getjobsfromDB";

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
                                            <th class="text-center">Job Title</th>
                                            <th class="text-center">Location</th>
                                            <th class="text-center">Vacancies</th>
                                            <th class="text-center">Experience</th>
                                            <th class="text-center">Salary</th>
                                            <th class="text-center">Qualification</th>
                                            <th class="text-center">Gender</th>
                                            <th class="text-center">Last date</th>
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
                                            <td align="center">` + mainobj.title + `</td>
                                            <td align="center">` + mainobj.location + `</td>
                                            <td align="center">` + mainobj.vacancy + `</td>
                                            <td align="center">` + mainobj.experience + `</td>
                                            <td align="center">` + mainobj.salary + `</td>
                                            <td align="center">` + mainobj.qualification + `</td>
                                            <td align="center">` + mainobj.gender + `</td>
                                            <td align="center">` + mainobj.last_date + `</td>
                                            <td class="text-center">
                                                <button class="btn butt" onclick="deljob('` + mainobj.job_id + `')">Delete <i class="fa fa-trash"></i></button>
                                                <button class="btn butt" data-bs-toggle='modal' data-bs-target='#editjob' onclick="editjob('` + mainobj.job_id + `')">Edit <i class="fa fa-pencil"></i></button>
                                            </td>
                                        </tr>`;
                    count++;
                }

                output += `</tbody></table>`;

                document.getElementById("jobout").innerHTML = output;
            }

            // View category Code
            function getcategory()
            {
                var url = "./getcategoriesfromDB";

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
                    output += `<option value=` + mainobj.category_id + `>` + mainobj.category_name + `</option>`;
                }

                document.getElementById("out1").innerHTML = output;
            }


            // View recruiter Code
            function getrecruiter()
            {
                var url = "./getrecruitersfromDB";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml2(ans));
            }
            function renderAsHtml2(ans)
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
                    output += `<option value=` + mainobj.recruiter_id + `>` + mainobj.full_name + `</option>`;
                }

                document.getElementById("out2").innerHTML = output;
            }

            function addjob()
            {
                var categoryid = document.getElementById("out1").value;
                var recruiterid = document.getElementById("out2").value;

                var title = document.getElementById("title").value;
                var location = document.getElementById("location").value;
                var vacancy = document.getElementById("vacancy").value;
                var experience = document.getElementById("experience").value;
                var salary = document.getElementById("salary").value;
                var qualification = document.getElementById("qualification").value;
                var industrytype = document.getElementById("industrytype").value;
                var funcationalarea = document.getElementById("functionalarea").value;
                var gender = document.getElementById("gender").value;
                var country = document.getElementById("country").value;
                var keyskills = document.getElementById("skills").value;
                var description = document.getElementById("description").value;
                var lastdate = document.getElementById("lastdate").value;

                if (title === "" || location === "" || vacancy === "" || experience === "" || salary === "" ||
                        qualification === "" || industrytype === "" || funcationalarea === "" ||
                        gender === "" || country === "" || lastdate === "" || keyskills === "" || description === "")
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
                    formdata.append("categoryid", categoryid);
                    formdata.append("recruiterid", recruiterid);
                    formdata.append("title", title);
                    formdata.append("location", location);
                    formdata.append("vacancy", vacancy);
                    formdata.append("experience", experience);
                    formdata.append("salary", salary);
                    formdata.append("qualification", qualification);
                    formdata.append("industrytype", industrytype);
                    formdata.append("funcationalarea", funcationalarea);
                    formdata.append("gender", gender);
                    formdata.append("country", country);
                    formdata.append("keyskills", keyskills);
                    formdata.append("description", description);
                    formdata.append("lastdate", lastdate);

                    var url = "./addjob";

                    fetch(url, {method: "POST", body: formdata})
                            .then(response => response.text())
                            .then(ans => renderAsHtml3(ans));
                }
            }
            function renderAsHtml3(ans)
            {
                console.log(ans);

                if (ans.match("Fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Job Already Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Job Added Successfully",
                        icon: "success",
                        button: "OK"
                    })
                            .then((value) => {
                                location.reload();
                            });

                }
            }

            // Code for Delete job
            function deljob(id)
            {
                var url = "./deljobinDB?id=" + id;

                fetch(url)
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
                        text: "ID not Exists",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    location.reload();
                }
            }


            // Edit job Code
            function editjob(id)
            {

                var url = "./editjobinDB?id=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml5(ans));
            }
            function renderAsHtml5(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                document.getElementById("editjobid").value = arr[0].job_id;
                document.getElementById("edittitle").value = arr[0].title;
                document.getElementById("editlocation").value = arr[0].location;
                document.getElementById("editvacancy").value = arr[0].vacancy;
                document.getElementById("editexperience").value = arr[0].experience;
                document.getElementById("editsalary").value = arr[0].salary;
                document.getElementById("editqualification").value = arr[0].qualification;
                document.getElementById("editindustrytype").value = arr[0].industry_type;
                document.getElementById("editfunctionalarea").value = arr[0].functional_area;
                document.getElementById("editgender").value = arr[0].gender;
                document.getElementById("editcountry").value = arr[0].country;
                document.getElementById("editskills").value = arr[0].key_skills;
                document.getElementById("editdescription").value = arr[0].job_description;
                document.getElementById("editlastdate").value = arr[0].last_date;
            }


            // Update job Code
            function updatejob()
            {

                var jobid = document.getElementById("editjobid").value
                var title = document.getElementById("edittitle").value;
                var location = document.getElementById("editlocation").value;
                var vacancy = document.getElementById("editvacancy").value;
                var experience = document.getElementById("editexperience").value;
                var salary = document.getElementById("editsalary").value;
                var qualification = document.getElementById("editqualification").value;
                var industrytype = document.getElementById("editindustrytype").value;
                var functionalarea = document.getElementById("editfunctionalarea").value;
                var gender = document.getElementById("editgender").value;
                var country = document.getElementById("editcountry").value;
                var keyskills = document.getElementById("editskills").value;
                var description = document.getElementById("editdescription").value;
                var lastdate = document.getElementById("editlastdate").value;

                var formdata = new FormData();

                formdata.append("jobid", jobid);
                formdata.append("title", title);
                formdata.append("location", location);
                formdata.append("vacancy", vacancy);
                formdata.append("experience", experience);
                formdata.append("salary", salary);
                formdata.append("qualification", qualification);
                formdata.append("industrytype", industrytype);
                formdata.append("functionalarea", functionalarea);
                formdata.append("gender", gender);
                formdata.append("country", country);
                formdata.append("keyskills", keyskills);
                formdata.append("description", description);
                formdata.append("lastdate", lastdate);

                var url = "./updatejobinDB";

                fetch(url, {method: "POST", body: formdata})
                        .then(response => response.text())
                        .then(ans => renderAsHtml6(ans));
            }
            function renderAsHtml6(ans)
            {
                console.log(ans);
                if (ans.match("fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Job ID not Exists",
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
                    <h1 class="text-center p-3" style="color:white"><img class="img-fluid logo1" src="images/approved.png" alt="students"> Jobs</h1>
                </div>
            </div>
        </div>

        <div class="content" style="margin-bottom: 47px">
            <div class="container">
                <h4>Add<i class="fa fa-plus fa-2x p-3" data-bs-toggle="modal" data-bs-target="#addjob" style="color:#EE7096"></i></h4>
                <br>

                <div class="table-responsive">
                    <div id="jobout">

                    </div>
                </div>

            </div>
        </div>

        <div class="modal fade" id="addjob">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Add Job</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event">

                                <div class="mb-3">
                                    <label for="confirmpassword" style="color:#233265"><b>Select Category <span style="color:red">*</span></b></label>
                                    <select class="form-select" id="out1">

                                    </select>
                                </div>

                                <div class="mb-3">
                                    <label for="confirmpassword" style="color:#233265"><b>Select Recruiter <span style="color:red">*</span></b></label>
                                    <select class="form-select" id="out2">

                                    </select>
                                </div>

                                <div class="form-group mb-3">
                                    <label for="title" class="text-center" style="color:#233265"><b>Job Title:</b></label>
                                    <input type="text" id="title" name="title" required="" placeholder="Enter Job Title" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="location" class="text-center" style="color:#233265"><b>Location:</b></label>
                                    <input type="text" id="location" name="location" required="" placeholder="Enter Location" class="form-control">
                                </div>

                                <div class="mb-2"  align="left">
                                    <label for="description" class=' text-center' style="color:#233265"><b>Job Description <label style="color:red"> *</label></b></label>
                                    <textarea required name="description" id="description" placeholder="Job Description" class="form-control" style="border-radius: 30px;border-color:#233265 " ></textarea>

                                </div>
                                
                                <div class="mb-2"  align="left">
                                    <label for="skills" class=' text-center' style="color:#233265"><b>Key Skills <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="skills" id="skills" placeholder="Key Skills" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="vacancy" class="text-center" style="color:#233265"><b>Vacancy:</b></label>
                                    <input type="number" id="vacancy" name="vacancy" required="" placeholder="Enter Vacancy" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="experience" class="text-center" style="color:#233265"><b>Experience:</b></label>
                                    <input type="number" id="experience" name="experience" required="" placeholder="Enter Experience" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="salary" class="text-center" style="color:#233265"><b>Salary:</b></label>
                                    <input type="text" id="salary" name="salary" required="" placeholder="Enter Salary" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="qualification" class="text-center" style="color:#233265"><b>Qualification:</b></label>
                                    <input type="text" id="qualification" name="qualification" required="" placeholder="Enter Qualification" class="form-control">
                                </div>         

                                <div class="form-group mb-3">
                                    <label for="industrytype" class="text-center" style="color:#233265"><b>Industry Type:</b></label>
                                    <input type="text" id="industrytype" name="industrytype" required="" placeholder="Enter Industry Type" class="form-control">
                                </div>

                                <div class="form-group mb-3">
                                    <label for="functionalarea" class="text-center" style="color:#233265"><b>Functional Area:</b></label>
                                    <input type="text" id="functionalarea" name="functionalarea" required="" placeholder="Enter Functional Area" class="form-control">
                                </div>


                                <div class="form-group mb-3">
                                    <label for="gender" class="text-center" style="color:#233265"><b>Gender:</b></label>
                                    <input type="text" id="gender" name="gender" required="" placeholder="Enter Gender" class="form-control">
                                </div>


                                <div class="form-group mb-3">
                                    <label for="country" class="text-center" style="color:#233265"><b>Country:</b></label>
                                    <input type="text" id="country" name="country" required="" placeholder="Enter Country" class="form-control">
                                </div>


                                <div class="form-group mb-3">
                                    <label for="lastdate" class="text-center" style="color:#233265"><b>Last to Apply:</b></label>
                                    <input type="date" id="lastdate" name="lastdate" required="" placeholder="Enter Last Date" class="form-control">
                                </div>

                                <div class=" form-group" align="center">
                                    <input type="button" value="Add New Student" class="btn butt btn-category" onclick="addjob()">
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

        <div class="modal fade" id="editjob">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header">
                            <h1 class="text-center" style="color:#EE7096" align="center">Edit Job</h1>
                        </div>
                        <div class="modal-body">
                            <form id="event1">

                                <input type="hidden" name="editjobid" id="editjobid">

                                <div class="form-group mb-3">

                                    <label for="edittitle" class="text-center" style="color:#233265"><b>Job Title:</b></label>
                                    <input  type="text" id="edittitle" name="edittitle" required="" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">
                                    <label for="editdescription" class="text-center" style="color:#233265"><b>Job Description:</b></label>
                                    <input  type="text" id="editdescription" name="editdescription" required="" class="form-control">
                                </div>
                                
                                <div class="form-group mb-3">
                                    <label for="editskills" class="text-center" style="color:#233265"><b>Key Skills:</b></label>
                                    <input  type="text" id="editskills" name="editskills" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editlocation" class="text-center" style="color:#233265"><b>Location:</b></label>
                                    <input  type="text" id="editlocation" name="editlocation" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editvacancy" class="text-center" style="color:#233265"><b>Vacancy:</b></label>
                                    <input  type="text" id="editvacancy" name="editvacancy" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editexperience" class="text-center" style="color:#233265"><b>Experience:</b></label>
                                    <input  type="text" id="editexperience" name="editexperience" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editsalary" class="text-center" style="color:#233265"><b>Salary:</b></label>
                                    <input  type="text" id="editsalary" name="editsalary" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editqualification" class="text-center" style="color:#233265"><b>Qualification:</b></label>
                                    <input  type="text" id="editqualification" name="editqualification" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editindustrytype" class="text-center" style="color:#233265"><b>Industry Type:</b></label>
                                    <input  type="text" id="editindustrytype" name="editindustrytype" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editfunctionalarea" class="text-center" style="color:#233265"><b>Functional Area:</b></label>
                                    <input  type="text" id="editfunctionalarea" name="editfunctionalarea" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editgender" class="text-center" style="color:#233265"><b>Gender:</b></label>
                                    <input  type="text" id="editgender" name="editgender" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editcountry" class="text-center" style="color:#233265"><b>Country:</b></label>
                                    <input  type="text" id="editcountry" name="editcountry" required="" class="form-control">
                                </div>

                                <div class="form-group mb-3">

                                    <label for="editlastdate" class="text-center" style="color:#233265"><b>Last to Apply:</b></label>
                                    <input  type="text" id="editlastdate" name="editlastdate" required="" class="form-control">
                                </div>

                                <div class=" form-group" align="center">
                                    <input type="button" value="Update" class="btn butt btn-category" name="Update" onclick="updatejob()">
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


