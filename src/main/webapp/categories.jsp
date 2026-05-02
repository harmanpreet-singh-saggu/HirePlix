<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Categories</title>

        <%@include file="public_header.jsp"%>

        <style>

            body {
                overflow-x: hidden;
                margin: 0;
                padding: 0;
            }
            
            .categoryimg{
                width: 307px;
                height:250px;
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
            function getcategories()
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

                var output = `<div class="row" style="padding:20px">`;

                for (let i = 0; i < arr.length; i++) {
                    let mainobj = arr[i];

                    output += `<div class="col-xl-3 col-lg-4 col-md-6 col-sm-12" align="center" style="margin-bottom: 20px">
                    <div class="category" style="width: 18rem;background-color:#e1eaec">
                        <div class="row" style="padding:20px">
                            <div class="col-md-4" style="text-align:center">
                                <img class="img-fluid logo1" src="myuploads/`+mainobj.category_photo+`" alt="art & finance">
                            </div>
                            <div class="col-md-8" style="text-align:left">
                                <h5>`+mainobj.category_name+`</h5>
                                <a href="jobs.jsp?category_id=` + mainobj.category_id + `" class="btn butt" >View Jobs</a>
                            </div>
                        </div>
                    </div>
                </div>`;

                }
                output += `</div>`;
                document.getElementById("out").innerHTML = output;

            }
        </script>

    </head>
    <body onload="getcategories()">

        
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

                    <h1 style="color:#233265;margin-top: 40px"><img class="img-fluid logo1" src="images/category.png" alt="category"> Job Categories</h1>


                </div>
                <div class="col-sm-4">

                </div>
            </div>
        </div>

         <div class="container" id="out">

        </div>

        <%@include file="public_footer.jsp"%>
</body>
</html>

