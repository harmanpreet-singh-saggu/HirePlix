<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Student Home</title>
        <%@include file="student_header.jsp"%>

        <script>

            function callfunctions()
            {
                getjobs();
                total_jobs_in_category();
                getrecruiters();
            }

            function getjobs()
            {
                var url = "./getjobs";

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

                var names = arr[2].key_skills;
                var nameArr = names.split(',');
                console.log(nameArr);

                // Accessing individual values
                console.log(nameArr[0]);
                console.log(nameArr[1]);

                var output = `<div class="row" style="padding:20px">`;
                for (let i = 0; i < arr.length; i++) {
                    let mainobj = arr[i];
                    
                    output += `<div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem;">
                        <div class="row mt-4 p-3">
                            <div class="col-sm-4">
                                <img class="card-img-top img-fluid" src="myuploads/` + mainobj.photo + `" alt="adv java" width="60" height="60">
                            </div>
                            <div class="col-sm-8">
                                <div class="row" align="left">
                                    <div class="col-sm-12">
                                        <a href="job_details.jsp?job_id=` + mainobj.job_id + `" style="color:black"><h5 class="card-title">` + mainobj.title + `</h5></a>
                                    </div>
                                    <div class="col-sm-12">
                                        Full Time
                                    </div>
                                </div>
                            </div>
                        </div>
                        <hr style="border-top: 1px solid black">
                        <div class="card-body">
                            <div class="row mb-2">
                                <div class="row">
                                    <div class="col-sm-6" align="left">
                                        <h6><img class="img-fluid" src="images/arrow-right.png" alt="adv java" width="20" height="20"> Salary :</h6>
                                    </div>
                                    <div class="col-sm-6" align="left">
                                        <p>` + mainobj.salary + `</p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-6" align="left">
                                        <h6><img class="img-fluid" src="images/arrow-right.png" alt="adv java" width="20" height="20"> Vacancy :</h6>
                                    </div>
                                    <div class="col-sm-6" align="left">
                                        <p>` + mainobj.vacancy + ` Persons</p>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-sm-6" align="left">
                                        <h6><img class="img-fluid" src="images/arrow-right.png" alt="adv java" width="20" height="20"> Deadline :</h6>
                                    </div>
                                    <div class="col-sm-6" align="left">
                                        <p>` + mainobj.last_date + `</p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer">
                            <div class="row">
                                <div class="col-sm-2">

                                </div>
                                <div class="col-sm-8" align="center">
                                    <a href="job_details.jsp?job_id=` + mainobj.job_id + `" class="btn butt" >Apply Now <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>`;

                }
                output += `</div>`;
                document.getElementById("out").innerHTML = output;
            }


            function total_jobs_in_category()
            {
                var url = "./total_jobs_in_category";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml2(ans));
            }
            function renderAsHtml2(ans)
            {

                var obj = JSON.parse(ans);
                var arr = obj.ans;
                console.log(arr);

                document.getElementById("dev").innerHTML = arr[0].total + " Jobs";
                document.getElementById("photography").innerHTML = arr[2].total + " Jobs";
                document.getElementById("sales").innerHTML = arr[4].total + " Jobs";
                document.getElementById("mechanical").innerHTML = arr[7].total + " Jobs";
                document.getElementById("doctor").innerHTML = arr[8].total + " Jobs";
                document.getElementById("bussiness").innerHTML = arr[9].total + " Jobs";
                document.getElementById("design").innerHTML = arr[10].total + " Jobs";
                document.getElementById("teaching").innerHTML = arr[11].total + " Jobs";

            }
            
            
            // Code for View recruiters
            function getrecruiters()
            {
                var url = "./getrecruitersfromDB";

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
                
                var output = `<div class="row" style="padding:20px">`;
                for (let i = 0; i < arr.length; i++) {
                    let mainobj = arr[i];
                    
                    output += `<div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="myuploads/`+mainobj.photo+`" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">`+mainobj.full_name+`</h4></a>
                                        </div>
                                        <div class="col-sm-12">
                                            <h6>India</h6>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="card-footer">
                            <div class="row">
                                <div class="col-sm-2">

                                </div>
                                <div class="col-sm-8" align="center">
                                    <a href="about_company.jsp?recruiter_id=` + mainobj.recruiter_id + `" style="color:#233265">View Details <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>`;

                }
                output += `</div>`;

                document.getElementById("recruiterout").innerHTML = output;
            }
            
            
            function searchjobs()
            {
                var search = document.getElementById("search").value;
                var url = "./getsearchjobs?search=" + search;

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

                var output = ``;

                for (let i = 0; i < arr.length; i++) {
                    let mainobj = arr[i];
                    output += `<option value="` + mainobj.title + `">`;
                }
                document.getElementById("searchjobs").innerHTML = output;

            }
          

            function searching()
            {
                var message = document.getElementById("search").value;
                console.log(message);
                window.open("http://localhost:8080/search_jobs.jsp?search="+message, "_top");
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

        <div style="background-color: white">
            <div class="row" style="width:100.8%">
                <div class="col-lg-6" align="left" style="padding-top:220px;padding-left: 50px">
                    <div class="row" align="center">
                        <div class="col-lg-12">
                            <h1 class="display-2" style="color:#233265"><b>Your Career's <span style="color:#009990">Opportunity</span></b></h1>
                            <h6 style="padding-top:50px">2400 People's are daily reached in this portal, 100 users added job portal !!!</h6>
                        </div>
                    </div>
                    <div class="row mt-5">
                        <div class="col-sm-1">

                        </div>
                        <div class="col-lg-10">
                            <form class="d-flex mt-3" style="padding-left:25px">
                                <input list="searchjobs" class="form-control" type="text" placeholder="Search by Job Title" onkeyup="searchjobs()" id="search" style="border-color:#233265">
                                <datalist id="searchjobs">
   
                                </datalist> 
                                <input class="btn btn2 my-2 my-sm-0" type="button" style="margin-left:10px" onclick="searching()" value="Search">
                            </form>
                        </div>
                        <div class="col-sm-1">

                        </div>
                    </div>
                </div>
                <div class="col-lg-6" align="center" style="padding-top: 80px">
                    <img src="images/9653334_4197795.jpg" class="img-fluid" alt="logo" width="600" height="600">
                </div>
            </div>
        </div>

        <div style="margin-top:20px">
            <h1 class="display-7" style="text-align: center;color:#233265 "><b>Trending Jobs <span style="color:#009990">Category</span></b></h1>
            <h6 align='center' style="margin-top:35px;color: #756c70">To choose your trending <label style="color:#009990">job dream</label> and to make future bright</h6>
        </div>

        <div  style="padding-left:100px;padding-right: 100px">
            <div class="row" style="padding:20px">
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/medicine.png" alt="art & finance">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Doctors</h4>
                                <h6 id="doctor">25 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/portfolio_1.png" alt="finance">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Business</h4>
                                <h6 id="bussiness">17 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>

                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/coding_1.png" alt="C">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Development</h4>
                                <h6 id="dev">112 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>

                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/mechanic.png" alt="C">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Mechanical</h4>
                                <h6 id="mechanical">11 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div style="padding-left:100px;padding-right: 100px">
            <div class="row" style="padding:20px">
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/interior-design.png" alt="art & finance">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Designing</h4>
                                <h6 id="design">41 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class=" img-fluid logo1" src="images/sales.png" alt="finance">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Sales</h4>
                                <h6 id="sales">17 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="img-fluid col-md-4" style="text-align:center">
                                <img class="logo1" src="images/photography_1.png" alt="C">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Photography</h4>
                                <h6 id="photography">25 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="images/teachings.png" alt="C">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h4>Teaching</h4>
                                <h6 id="teaching">30 Jobs</h6>
                            </div>
                        </div>

                    </div>
                </div>
            </div>
        </div>

        <div style="margin-top:150px">
            <h1 class="display-7" style="text-align: center;color:#233265 "><b>Latest Featured <span style="color:#009990">Jobs</span></b></h1>
            <h6 align='center' style="margin-top:35px;color: #756c70">To choose your trending <label style="color:#009990">job dream</label> and to make future bright</h6>
        </div>

        <div style="padding-left:40px;padding-right:40px" id="out">
            <hr style="border-top: 1px solid black">

        </div>

        <div style="margin-top:20px">
            <h1 class="display-7" style="text-align: center;color:#233265 "><b>Our Top <span style="color:#009990">Recruiters</span></b></h1>
            <h6 align='center' style="margin-top:35px;color: #756c70">To choose your trending <label style="color:#009990">job dream</label> and to make future bright</h6>
        </div>

        <div style="padding-left:40px;padding-right:40px" id="recruiterout">
            <hr style="border-top: 1px solid black">

        </div>

        <%@include file="student_footer.jsp"%>
    </body>
</html>

