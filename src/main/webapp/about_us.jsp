<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>

        <title>About Us</title>
        <%@include file="public_header.jsp"%>

        <style>
            .teacherimg{
                width: 200px;
                height: 190px;
                border-radius: 50%;
            }

            .aboutlogo{
                width: 300px;
                height: 290px;
            }

            .wave-container {
                height: 40vh;
                background-color: #20B2AA;
                position: relative;
            }

            .wave-container::before {
                content: "";
                width: 100%;
                height: 130px;
                position: absolute;
                bottom: -0.3%;
                left: 0;
                background-size: auto;
                background-repeat: repeat no-repeat;
                background-position: 20vw bottom;
                background-image: url("data:image/svg+xml;utf8,<svg viewBox='0 0 1200 134' fill='none' xmlns='http://www.w3.org/2000/svg'><path d='M0 1C19.5523 3 32.2291 5 51.5 9C104.5 19 200 43 300 65C400 88 500 111 600 102C700 93 800 53 900 30C987.526 5 1085.36 -1 1150 0C1169.54 -1 1180.49 0 1200 1V134H1150C1100 134 1000 134 900 134C800 134 700 134 600 134C500 134 400 134 300 134C200 134 100 134 50 134H0V1.98128Z' fill='%23ffffff'/></svg>");
            }

            @media(max-width:850px) {
                .wave-container::before {
                    height: 65px
                }
            }
        </style>

        <script>
            function getexperts()
            {

                var url = "./getexpertsfromDB";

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

                var output = `<div class="row">`;

                for (let i = 0; i < arr.length; i++) {
                    let mainobj = arr[i];

                    output += `<div class="col-sm-3 mb-4">
                            <div class="row">
                                <div class="col-sm-12">
                                    <img class="img-fluid teacherimg" src="myuploads/` + mainobj.photo + `" alt="art & finance">
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-12">
                                    <h4><b>` + mainobj.full_name + `</b></h4>
                                    <h6>Qualification - ` + mainobj.qualification + `</h6>
                                </div>
                            </div>
                            
                        </div>`;

                }
                output += `</div>`;
                document.getElementById("out").innerHTML = output;

            }
        </script>

    </head>
    <body onload="getexperts()">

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

        <div class="container-fluid wave-container" style="margin-top:75px;background-color: #ECFFFB">
            <div class="row" style="padding:30px">
                <div class="col-sm-4">

                </div>
                <div class="col-sm-4" align="center">

                    <h1 style="color:#233265;margin-top: 40px"><img class="img-fluid logo1" src="images/info.png" alt="category"> About Us</h1>


                </div>
                <div class="col-sm-4">

                </div>
            </div>
        </div>

        <div class="container-fluid">
            <div class="row" style="padding-left:60px;padding-right:60px">
                <div class="col-sm-6">
                    <img class="img-fluid" src="images/5562385_21404.jpg" alt="art & finance">
                </div>
                <div class="col-sm-6">
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <h2 style="color:#2B3056"><b>Why Choose HirePlix</b></h2>
                        </div>
                    </div>
                    <div class="row mt-5">
                        <div class="col-sm-12">
                            <p style="word-spacing:10px;text-align: justify">
                                At HirePlix, we understand the importance of finding the perfect placement opportunity to kick-start your career journey. Whether you're a recent graduate, a student looking for an intership, or a professional seeking new challenges, we are here to guide you every step of the way. we believe in the power of individually. we take the time of understand your unique goals and aspirations, enabling us to curate personalized placement options tailored to your specific needs. Our team of experienced
                                placement advisors work closely with you, offering guidance, support and valuable insights throughout the placement process. Vast network : Over the years, we have built the strong relationships with the diverse range of companies across various industries. Our extensive network allows us to offer a wide array of placement opportunities, ensuring that you have access to the best options available. From startups to multinational corporations, we have placements that cater
                                to different preferences and skill sets.
                            </p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container" style="margin-top:40px">
            <div class="row">
                <div class="col-sm-12" align="center">
                    <h1 style="color:#233265"><b>Our Recruiter's</b></h1>
                </div>
            </div>     
        </div>

        <div style="padding-left:50px;padding-right:50px">
            <hr style="border-top: 1px solid black">
            <div class="row" style="padding:20px">
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/Cisco_logo-1000px.png" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">Cisco</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/Accenture-logo.png" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">Accenture</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/Article-Main-Image-2-6.png" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">TCS</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/Capgemini_201x_logo.svg.png" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">Capgemini</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/download.png" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">Zscaler</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 90px">
                    <div class="card" style="width: 20rem">
                        <div style="background-color:#EAFFFA">
                            <div class="row p-3" >
                                <div class="col-sm-4">
                                    <img class="card-img-top img-fluid" src="images/Nagarro_Logo.jpg" alt="adv java" width="60" height="60">
                                </div>
                                <div class="col-sm-8">
                                    <div class="row" align="left">
                                        <div class="col-sm-12">
                                            <a href="course_detail.html" style="color:black"><h4 class="card-title">Nagarro</h4></a>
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
                                    <a href="#" style="color:#00ADA3">View Site <i class="fa fa-chevron-circle-right" aria-hidden="true"></i></a>
                                </div>
                                <div class="col-sm-2">

                                </div>
                            </div>
                        </div>
                    </div>
                </div>

            </div>
        </div>

        <%@include file="public_footer.jsp"%>

    </body>
</html>

