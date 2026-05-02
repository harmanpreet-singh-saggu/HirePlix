<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Recruiter Jobs</title>
        <%@include file="recruiter_header.jsp"%>

        <script>

            function callfunctions()
            {
                getcategory();
                getrecruiter();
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
                var url = "./getsinglerecruiter";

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

            function removesession()
            {
                console.log("Remove session");

                var url = "./expertremovesession";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml11(ans));
            }
            function renderAsHtml11(ans)
            {
                console.log(ans);
                if (ans.match("true"))
                {
                    window.open("http://localhost:8080/index.jsp", "_top");
                }
            }

        </script>

    </head>
    <body onload="callfunctions()">

        <%
            String recruitername = (String)(session.getAttribute("recruitername"));
            String recruiteremail = (String)(session.getAttribute("recruiteremail"));
            
             if(recruitername==null && recruiteremail==null)
             {
                response.sendRedirect("recruiter_login.jsp");
             }
        %>

        <%@include file="recruiter_navbar.jsp"%>

        <div class="container-fluid" style="background-color:white;margin-top: 100px">
            <div class="row"> 
                <div class="col-sm-6 mt-2" align="center" style="padding-left:100px;padding-right: 100px">
                    <form>  
                        <h1 class="text-center mb-4 " style="color:#233265;text-shadow: 2px 2px 8px white;">Add New Job <i class="fa fa-briefcase" aria-hidden="true"></i></h1>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label class=' text-center' style="color:#233265"><b>Select Category <label style="color:red"> *</label></b></label>
                                    <select class="form-select" style="border-radius: 30px;border-color:#233265" id="out1">

                                    </select>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label class=' text-center' style="color:#233265"><b>Select Company <label style="color:red"> *</label></b></label>
                                    <select class="form-select" style="border-radius: 30px;border-color:#233265" id="out2">

                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="title" class=' text-center' style="color:#233265"><b>Job Title <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="title" id="title" placeholder="Job Title" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="location" class=' text-center' style="color:#233265"><b>Location <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="location" id="location" placeholder="Location" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                        </div>

                        <div class="mb-2"  align="left">
                            <label for="description" class=' text-center' style="color:#233265"><b>Job Description <label style="color:red"> *</label></b></label>
                            <textarea required name="description" id="description" placeholder="Job Description" class="form-control" style="border-radius: 30px;border-color:#233265 " ></textarea>

                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="vacancy" class=' text-center' style="color:#233265"><b>Vacancies<label style="color:red"> *</label></b></label>
                                    <input type="text" required name="vacancy" id="vacancy" placeholder="Vacancies" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="experience" class=' text-center' style="color:#233265"><b>Experience <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="experience" id="experience" placeholder="Experience" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="salary" class=' text-center' style="color:#233265"><b>Salary <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="salary" id="salary" placeholder="Salary" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="qualification" class=' text-center' style="color:#233265"><b>Qualification <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="qualification" id="qualification" placeholder="Qualification" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="industrytype" class=' text-center' style="color:#233265"><b>Industry Type <label style="color:red"> *</label></b></label>
                                    <textarea required name="industrytype" id="industrytype" placeholder="Industry Type" class="form-control" style="border-radius: 30px;border-color:#233265 " ></textarea>

                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="functionalarea" class=' text-center' style="color:#233265"><b>Functional Area <label style="color:red"> *</label></b></label>
                                    <textarea required name="functionalarea" id="functionalarea" placeholder="Functional Area" class="form-control" style="border-radius: 30px;border-color:#233265 " ></textarea>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="gender" class=' text-center' style="color:#233265"><b>Gender <label style="color:red"> *</label></b></label>
                                    <select class="form-select" style="border-radius: 30px;border-color:#233265" id="gender">
                                        <option value="" selected="">Select Gender</option>
                                        <option value="Male">Male</option>
                                        <option value="Female">Female</option>
                                        <option value="Others">Others</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="country" class=' text-center' style="color:#233265"><b>Country <label style="color:red"> *</label></b></label>
                                    <select class="form-select" style="border-radius: 30px;border-color:#233265" id="country">
                                        <option value="" selected="">Select Country</option>
                                        <option value="India">India</option>
                                        <option value="Australia">Australia</option>
                                        <option value="Pakistan">Pakistan</option>
                                        <option value="New Zealand">New Zealand</option>
                                        <option value="Canada">Canada</option>
                                        <option value="Italy">Italy</option>
                                    </select>
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="skills" class=' text-center' style="color:#233265"><b>Key Skills <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="skills" id="skills" placeholder="Key Skills" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="mb-2"  align="left">
                                    <label for="lastdate" class=' text-center' style="color:#233265"><b>Last Date to Apply <label style="color:red"> *</label></b></label>
                                    <input type="date" required name="lastdate" id="lastdate" placeholder="Last Date to Apply" class="form-control" style="border-radius: 30px;border-color:#233265 ">
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-3">

                            </div>
                            <div class="col-md-6 d-grid">
                                <button type="button" value="Add Course" class="btn btn-danger mt-2" style="margin:3px" onclick="addjob()">Add Job</button>
                            </div>
                            <div class="col-sm-3">

                            </div>
                        </div>

                    </form>
                </div>
                <div class="col-sm-6">
                    <img src="images/9713626_4203251.jpg" class="img-fluid" alt="login">
                </div>
            </div>
        </div>

        <%@include file="recruiter_footer.jsp"%>
    </body>
</html>

