<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Job Details</title>

        <%@include file="public_header.jsp"%>

        <style>
            .back{
                /*                background-image: url("images/white-texture.jpg");*/
                background-color: white;
                background-position: center;
                background-repeat: no-repeat;
                background-size: cover;
                position: relative;
                border-radius: 54px;
            }
            .back1{
                /* background-color: #e3f2fd;*/
                padding: 22px;
                margin-top: 50px;
                background-color: white;
            }

            .back2{
                /* background-color: #e3f2fd;*/
                padding: 22px;
                margin-top: 2px;
                background-color: white;
            }

            .progress{
                background-color: gainsboro;
            }

            .table-light{
                color: #233265;
            }

            .coursephoto{
                width: 400px;
                height: 300px;
            }

            .butt2 {
                /*                background-image: linear-gradient(to right,#b04774 , #1F86C0);*/
                background-color:#EB516B;
                color:white;
            }

            .butt2:hover {
                background-color: #EB516B;
                color:white;
            }

        </style>

        <script>

            <%   
               String id = request.getParameter("job_id");
            %>
            var id = <%= id %>;
            function go()
            {
                viewjobdetails(id);
            }


            function viewjobdetails(id)
            {
                console.log(id);

                var url = "./viewjobdetails?jobid=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
            {

                var obj = JSON.parse(ans);
                var arr = obj.ans;
                console.log(arr);

                var names = arr[0].key_skills;
                var nameArr = names.split(',');
                console.log(nameArr);

                var output = `<div class="col-sm-1">

                    </div>
                    <div class="col-sm-10 back1" style="box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;border-radius: 15px;background-color: #EFFFFC">
                        <div class="row">
                            <div class="col-sm-6">
                                <h1 align="left" style="color:#233265">` + arr[0].title + `</h1>
                                <h4 align="left" style="color:#C7455A;padding-top: 20px">` + arr[0].full_name + `</h4>
                                <div align="left" style="margin-top:20px">
                                    <h6 class="mt-3" style="color:#233265"><i class="fa fa-clock-o" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> ` + arr[0].experience + `</h6>
                                    <h6 class="mt-3" style="color:#233265"><i class="fa fa-briefcase" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> Rs. ` + arr[0].salary + `</h6>
                                    <h6 class="mt-3" style="color:#233265"><i class="fa fa-share-square-o" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> ` + arr[0].vacancy + ` Openings</h6>
                                    <h6 class="mt-3" style="color:#233265"><i class="fa fa-hourglass-end" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> Deadline - ` + arr[0].last_date + ` </h6>
                                    <h6 class="mt-3" style="color:#233265"><i class="fa fa-map-marker" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> ` + arr[0].location + `</h6>

                                    <a href="student_apply_job.jsp?job_id=` + arr[0].job_id + `" class="btn butt" style="margin-top:20px;padding:10px"><h6>Apply Job</h6></a>
                                </div>
                            </div>
                            <div class="col-sm-6" style="padding-top:40px" align="center">
                                <img src="myuploads/` + arr[0].photo + `" alt="java" class="img-fluid coursephoto" id="courseimage" style="border-radius:40px"/>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>`;

                document.getElementById("output").innerHTML = output;

                var output2 = ``;
                for (let i = 0; i < nameArr.length; i++) {

                    output2 += `<div class="col-sm-3" align="center">
                                        <span><h6 style="padding:10px;background-color: #2B3056;border-radius: 10px;color:white">` + nameArr[i] + `</h6></span>
                                    </div>`;

                }
                output += ``;
                document.getElementById("output2").innerHTML = output2;


                document.getElementById("education").innerHTML = arr[0].qualification;
                document.getElementById("description").innerHTML = arr[0].job_description;
                document.getElementById("salary").innerHTML = arr[0].salary;
                document.getElementById("experience").innerHTML = arr[0].experience;
                document.getElementById("location").innerHTML = arr[0].location;
                document.getElementById("jobtitle").innerHTML = arr[0].title;
                document.getElementById("industrytype").innerHTML = arr[0].industry_type;
                document.getElementById("functionalarea").innerHTML = arr[0].functional_area;
                document.getElementById("vacancy").innerHTML = arr[0].vacancy;
                document.getElementById("gender").innerHTML = arr[0].gender;
                document.getElementById("country").innerHTML = arr[0].country;
                document.getElementById("lastdate").innerHTML = arr[0].last_date;

                document.getElementById("companyname").innerHTML = "About " + arr[0].full_name;
                document.getElementById("companydesc").innerHTML = arr[0].company_description;
            }

        </script>

    </head>
    <body onload="go()" class="back">

        <%
            String name = (String)(session.getAttribute("name"));
            String email = (String)(session.getAttribute("email"));
            
             if(name==null && email==null)
             {
         %>
                <%@include file="public_navbar.jsp"%>
         <% 
              }
             else
             {
         %>
                <%@include file="student_navbar.jsp"%>
         <%       
             }
         %>

        <div class="container-fluid" style="margin-top:75px;padding-bottom:56px">
            <div class="container">
                <div class="row" id="output">

                </div>
            </div>
        </div>

        <div class="container-fluid" style="padding-bottom:56px">
            <div class="container">
                <div class="row">
                    <div class="col-sm-1">

                    </div>
                    <div class="col-sm-10 back2" style="box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;border-radius: 15px;background-color: #EFFFFC">
                        <div class="row">
                            <div class="col-sm-12">
                                <h2 style="color:#233265">Key Skills</h2>
                                <div class="row" id="output2">

                                </div>
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-sm-12">
                                <h2 style="color:#233265">Education</h2>
                                <div class="row">
                                    <div class="col-sm-12" align="left">
                                        <span style="color:#233265"><p id="education">Any Bachelor Degree</p></span>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="row mt-3">
                            <div class="col-sm-12">
                                <h2 style="color:#233265">Job Description</h2>
                                <div class="row">
                                    <div class="col-sm-12" align="left">
                                        <span style="color:#233265"><p id="description">Requires Project Manager for a reputed FinTech Company</p></span>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Salary - </b></span><p style="color:#233265" id="salary">12 - 20k</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Qualification - </b></span><p style="color:#233265" id="qualification">Graduate</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Eligibility - </b></span><p style="color:#233265" id="experience">1 - 5 Years experience in any technical project</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Location - </b></span><p style="color:#233265" id="location">Gurugram - Delhi</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Role - </b></span><p style="color:#233265" id="jobtitle">Project Manager</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Industry Type - </b></span><p style="color:#233265" id="industrytype">IT Hardware & Networking / IT-Software / Software Services</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Functional Area - </b></span><p style="color:#233265" id="functionalarea">IT Software - Application Programming / Maintenance</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>No of Vacancy - </b></span><p style="color:#233265" id="vacancy">6</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Last Date to Apply - </b></span><p style="color:#233265" id="lastdate">21 June, 2023</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Gender - </b></span><p style="color:#233265" id="gender">Male</p>
                                    </div>
                                    <div class="col-sm-12" align="left">
                                        <span style="color: #C7455A"><b>Job Country - </b></span><p style="color:#233265" id="country">India</p>
                                    </div>
                                    <hr style="border-top: 1px solid #233265">
                                </div>
                                <div class="row">
                                    <div class="col-sm-4">

                                    </div>
                                    <div class="col-sm-4" align="center">
                                        <a href="student_apply_job.jsp" class="btn butt" style="margin-top:20px;padding:10px"><h6>Apply Job</h6></a>
                                    </div>
                                    <div class="col-sm-4">

                                    </div>
                                </div>

                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                </div>
            </div>
        </div>

        <div class="container-fluid" style="padding-bottom:56px">
            <div class="container">
                <div class="row">
                    <div class="col-sm-1">

                    </div>
                    <div class="col-sm-10 back2" style="box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;border-radius: 15px;background-color: #EFFFFC">
                        <div class="row">
                            <div class="col-sm-12">
                                <h2 style="color:#233265" id="companyname">About Nagarro</h2>
                                <div class="row">
                                    <div class="col-sm-12" align="center">
                                        <p style="word-spacing: 10px;text-align: justify" id="companydesc">
                                            Nagarro SE is a digital engineering company. It offers application development and management, digital product engineering, artificial intelligence and machine learning, cloud solutions, digital marketing, IoT solutions, digital commerce solutions, managed services, and others. The company's geographical segment includes North America, Central Europe, Rest of Europe, and Rest of World. It derives a majority of its revenue from the Central Europe segment
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-sm-1">

                    </div>
                </div>
            </div>
        </div>

        <%@include file="public_footer.jsp"%>
    </body>
</html>

