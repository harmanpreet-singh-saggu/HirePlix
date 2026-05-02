<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Recruiter Homepage</title>
        <%@include file="recruiter_header.jsp"%>

        <script>
            function removesession()
            {
                console.log("Remove session");

                var url = "./recruiterremovesession";

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml(ans));
            }
            function renderAsHtml(ans)
            {
                console.log(ans);
                if (ans.match("true"))
                {
                    window.open("http://localhost:8080/index.jsp", "_top");
                }
            }
        </script>

    </head>
    <body id="body">

        <%
            String recruitername = (String)(session.getAttribute("recruitername"));
            String recruiteremail = (String)(session.getAttribute("recruiteremail"));
            
             if(recruitername==null && recruiteremail==null)
             {
                response.sendRedirect("recruiter_login.jsp");
             }
        %>

        <%@include file="recruiter_navbar.jsp"%>

        <div class="container" style="margin-top:75px">
            <div class="row">
                <div class="col-sm-6" >
                    <img class="img-fluid" src="images/9648964_4197609.jpg" alt="java">
                </div>

                <div class="col-sm-6">
                    <h1 class="display-4" style="text-align:center;padding-top: 230px;color: #373461"><b>Welcome Recruiter</b></h1>
                    <h1  style="text-align:center;color: #EA4C89"><b><%=recruitername%></b></h1>
                </div>
            </div>
        </div>

        <div class="container" style="margin-top:100px;margin-bottom: 20px">
            <div class="row">
                <div class="col-sm-5" style="box-shadow: 5px 4px 14px 4px #888888">
                    <div class="row" >
                        <div class="col-sm-8" align="center">
                            <img class="img-fluid video" src="images/7732736_5363.jpg" alt="java">
                        </div>
                        <div class="col-sm-4 mb-5" align="center" style="padding-top:120px">
                            <a href="recruiter_add_jobs.jsp" class="btn butt" >Add Job <i class="fa fa-plus" aria-hidden="true"></i></a>
                        </div>
                    </div>
                </div>
                <div class="col-sm-2">

                </div>

                <div class="col-sm-5" align="center" style="box-shadow: 5px 4px 14px 4px #888888">
                    <div class="row">
                        <div class="col-sm-8" align="center">
                            <img class="img-fluid video" src="images/25072174_2201_w039_n003_88b_p1_88.jpg" alt="java">
                        </div>

                        <div class="col-sm-4" align="center" style="padding-top:130px" >
                            <a href="recruiter_view_resumes.jsp" class="btn butt mb-2">Review Resume's</a>
                        </div>
                    </div>
                </div>
            </div>

        </div>



        <%@include file="recruiter_footer.jsp"%>

    </body>
</html>

