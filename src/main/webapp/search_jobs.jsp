<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Search Jobs</title>

        <%@include file="public_header.jsp"%>

        <style>
            .back{
                /*                background-image: url("images/image (2).jpg");*/
                background-position: center;
                background-repeat: no-repeat;
                background-size: cover;
                position: relative;
                border-radius: 54px;
            }
            .back1{
                padding: 22px;
                margin-top: 50px;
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

        </style>

        <script>
            <%   

              String searchname = request.getParameter("search");

            %>
            var searchname = "<%= searchname %>";
            console.log(searchname);

            function go()
            {
                searchjobs(searchname);
            }
            function searchjobs(searchname)
            {
                var url = "./getsearchjobs?search=" + searchname;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml6(ans));
            }
            function renderAsHtml6(ans)
            {
                console.log(ans);
                var obj = JSON.parse(ans);
                console.log(obj);

                var arr = obj.ans;
                console.log(arr);

                if (arr.length === 0)
                {
                    var output1 = `
                        <div class="alert alert-danger" align="center" style="margin-top:195px">
                            Not Found !!!
                        </div>`;
                    document.getElementById("outt").innerHTML = output1;
                } else
                {
                    var output = `<hr style="border-top: 1px solid black">
                                    <div class="row">`;

                    for (let i = 0; i < arr.length; i++) {
                        let mainobj = arr[i];

                        output += `<div class="col-sm-6 mb-5">
                        <div class="card">
                            <div class="card-body">
                                <div class="row">
                                    <div class="col-sm-9">
                                        <h4 class="card-title" style="color:#233265">` + mainobj.title + `</h4>
                                        <p class="card-text" style="color:#233265">` + mainobj.full_name + `</p>
                                    </div>
                                    <div class="col-sm-3" align="center">
                                        <img class="img-fluid" src="myuploads/` + mainobj.photo + `" alt="adv java" width="80" height="80" style="border-radius:10px">
                                    </div>
                                </div>
                                
                                <div class="row">
                                    <div class="col-sm-3" align="left">
                                        <h6  style="color:#233265"><i class="fa fa-clock-o" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> ` + mainobj.experience + `</h6>
                                    </div>
                                    <div class="col-sm-3" align="left">
                                        <h6 style="color:#233265"><i class="fa fa-briefcase" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> Rs. ` + mainobj.salary + `</h6>
                                    </div>
                                    <div class="col-sm-3" align="left">
                                        <h6  style="color:#233265"><i class="fa fa-map-marker" aria-hidden="true" style="border-radius: 50px;padding:8px"></i> ` + mainobj.location + `</h6>
                                    </div>
                                    <div class="col-sm-3" align="left">
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-9">
                                        <div class="row">
                                            <div class="col-sm-12" align="left">
                                                <span><h6 style="padding:10px;color:#233265;font-size: 14px"><b>Key Skills -</b> ` + mainobj.key_skills + `</h6></span>
                                            </div>
                                        </div>
                                    </div>
                                    <div class="col-sm-3" align="center">
                                        <a href="student_apply_job.jsp?job_id=` + mainobj.job_id + `" class="btn butt" style="padding:10px"><h6>Apply Job</h6></a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>`;

                    }
                    output += `</div>`;
                    document.getElementById("out").innerHTML = output;

                }
            }
        </script>

    </head>
    <body onload="go()">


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

        <div id="outt">

            <div style="margin-top:105px">
                <h1 class="display-7" style="text-align: center;color:#233265 "><b>Latest Featured <span style="color:#009990">Jobs</span></b></h1>
                <h6 align='center' style="margin-top:35px;color: #756c70">To choose your trending <label style="color:#009990">job dream</label> and to make future bright</h6>
            </div>

            <div class="container" style="padding-left:40px;padding-right:40px" id="out">
                <hr style="border-top: 1px solid black">
                <div class="row">

                </div>
            </div>

            <%@include file="public_footer.jsp"%>
        </div>

    </body>
</html>

