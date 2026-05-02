<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Recruiter Jobs</title>
        <%@include file="recruiter_header.jsp"%>


        <style>
            .table td{
                background-color: #ECF6FD;
                border:solid 1px black;
            }
            .tablehead th{
                background-color: #233265;
                color:white;
                border:solid 1px black;
            }

            .logo
            {
                width:500px;
                height:100px;
            }
        </style>

        <script>

            // Code for View jobs
            function getjobs()
            {
                var url = "./getrecruiterjobs";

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

                if (arr.length === 0)
                {
                    var output1 = `
                                    <div class="container">
                                        <div class="alert alert-danger" align="center">
                                            You are not added any job yet
                                        </div>
                                    </div>`;
                    document.getElementById("out").innerHTML = output1;
                } else
                {
                    var output = ``;
                    for (var i = 0; i < arr.length; i++)
                    {
                        let mainobj = arr[i];
                        output += `
        <div class="container" style="margin-bottom: 80px">
            <div class="row">
                <div class="col-sm-12" style="box-shadow: 5px 4px 14px 4px #888888">
                    <div class="row">
                        <div class="col-sm-5 p-3" align="left">
                            <img class="img-fluid course" src="myuploads/` + mainobj.photo + `" alt="java">
                        </div>
                        <div class="col-sm-7 p-5" align="center">
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Job Name - </b></h4>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h4>` + mainobj.title + `</h4>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Location - </b></h4>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h4>` + mainobj.location + `</h4>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Vacancies - </b></h3>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h6>` + mainobj.vacancy + `</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Experience - </b></h3>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h6>` + mainobj.experience + `</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Salary - </b></h3>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h6>` + mainobj.salary + `</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-4" align="left">
                                    <h3 style="color:#233265"><b>Last_date - </b></h3>
                                </div>
                                <div class="col-sm-8" align="left">
                                    <h6>` + mainobj.last_date + `</h6>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-12" align="center">
                                    <button class="btn butt" onclick="deljob('` + mainobj.job_id + `')">Delete <i class="fa fa-trash"></i></button>
                                    <button class="btn butt" data-bs-toggle='modal' data-bs-target='#editjob' onclick="editjob('` + mainobj.job_id + `')">Edit <i class="fa fa-pencil"></i></button>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>`;
                    }

                    document.getElementById("out").innerHTML = output;
                }


            }


            // Code for Delete job
            function deljob(id)
            {
                var url = "./deljobinDB?id=" + id;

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


            // Edit job Code
            function editjob(id)
            {

                var url = "./editjobinDB?id=" + id;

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
                
                var jobid = document.getElementById("editjobid").value;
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
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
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
            
            
            function removesession()
            {
                console.log("Remove session");

                var url = "./recruiterremovesession";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml5(ans));
            }
            function renderAsHtml5(ans)
            {
                console.log(ans);
                if(ans.match("true"))
                {
                    window.open("http://localhost:8080/index.jsp", "_top");
                }
            }


        </script>

    </head>
    <body id="body" onload="getjobs()">

        <%
            String recruitername = (String)(session.getAttribute("recruitername"));
            String recruiteremail = (String)(session.getAttribute("recruiteremail"));
            
             if(recruitername==null && recruiteremail==null)
             {
                response.sendRedirect("recruiter_login.jsp");
             }
        %>

        <%@include file="recruiter_navbar.jsp"%>
        <div class="p-5" style="margin-top:90px" align="center">
            <h1 style="color:#233265">Recruiter Jobs</h1>
        </div>
        <div id="out">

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
                                    <label for="editskills" class="text-center" style="color:#233265"><b>Key Skills:</b></label>
                                    <input  type="text" id="editskills" name="editskills" required="" class="form-control">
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
                            <button class="btn buttbtn-category close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </body>
</html>

