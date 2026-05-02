<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>My Applied Jobs</title>
        <%@include file="student_header.jsp"%>
        
        <style>

            /* width */
            ::-webkit-scrollbar {
                width: 5px;
            }

            /* Track */
            ::-webkit-scrollbar-track {
                background: white;
            }

            /* Handle */
            ::-webkit-scrollbar-thumb {
                background: white;
            }

            /* Handle on hover */
            ::-webkit-scrollbar-thumb:hover {
                background: white;
            }

            .progress-bar{
                background-color:#EE7096;
            }

            .tablebody td{
                background-color: #F0F6FD;
                border:solid 1px #233265;
                color:#233265;
            }
            .tablehead th{
                color: white;
                background-color:#233265;
                border:solid 1px white;
            }

            .mcqFixHead {
                overflow-y: auto;
                height:650px;
            }
        </style>
        
        <script>
            
            function callfunctions()
            {
                viewappliedjobs();
            }
            
            // Code for View purchased courses
            function viewappliedjobs()
            {
                var url = "./viewappliedjobs";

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
                
                if (arr.length === 0)
                {
                    var output1 = `
                                    <div class="container">
                                        <div class="alert alert-danger" align="center">
                                            You are not apply any job yet !!
                                        </div>
                                    </div>`;
                    document.getElementById("out").innerHTML = output1;
                }
                
                else{
                    var output = `<table class="table table-hover table-bordered">
                                  <caption>Apply Jobs Table</caption>
                                    <thead class="tablehead">
                                        <tr>
                                            <th class="text-center">Sr.No</th>
                                            <th class="text-center">Drive Name</th>
                                            <th class="text-center">Apply Date</th>
                                            <th class="text-center">Status</th>
                                        </tr>
                                    </thead>
                                 <tbody>`;
                for (var i = 0; i < arr.length; i++)
                {
                    let mainobj = arr[i];
                    output += `
                                        <tr>
                                            <td align="center">`+count+`</td>
                                            <td align="center">` + mainobj.title + `</td>
                                            <td align="center">` + mainobj.apply_date+ `</td>
                                            <td align="center">` + mainobj.status + `</td>
                                        </tr>`;
                                        count++;
                }

                output += `</tbody></table>`;

                document.getElementById("out").innerHTML = output;
                }

                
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

        <div class="container-fluid" style="background-color:white;margin-top: 95px">
            <div class="row">
                <div class="col-md-6 mcqFixHead">
                    <div class="row" style="color:#233265;text-shadow: 2px 2px 8px white;margin-top: 20px">
                        <div class="col-sm-12" align="center">
                            <h1><img src="images/send.png" class="img-fluid logo1" alt="login"> My Applied Jobs</h1>
                        </div>
                    </div>
                    <div class="row mt-2" style="margin-left:20px;margin-right: 20px">
                        <div id="out">
                            
                        </div>
                    </div>
                </div>
                <div class="col-sm-6" style="padding-bottom:30px;padding-left:70px;padding-right:70px;padding-top: 30px">
                    <img src="images/10819567_4574122.jpg" class="img-fluid" alt="login">
                </div>
            </div>
        </div>

        <%@include file="student_footer.jsp"%>
    </body>
</html>

