<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Contact Messages</title>
        <%@include file="admin_header.jsp"%>

        <style>
            .logo1{
                width: 50px;
                height: 50px;
            }

            .logo
            {
                width:100px;
                height:100px;
            }

            .table td{
                background-color: #ECF6FD;
                border:solid 1px black;
            }
            .tablehead th{
                background-color: #233265;
                color:white;
                border:solid 1px black;
            }

            div.content {
                margin-left: 260px;
                padding: 1px 16px;

            }

        </style>

<!--        <script>

            // Code for View contact messages
            function getmessages()
            {
                var url = "./getmessages";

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
                                  <caption>Contact us Table</caption>
                                    <thead class="tablehead">
                                        <tr>
                                            <th class="text-center">Sr.No</th>
                                            <th class="text-center">Name</th>
                                            <th class="text-center">Email</th>
                                            <th class="text-center">Mobile-No</th>
                                            <th class="text-center">Subject</th>
                                            <th class="text-center">Message</th>
                                        </tr>
                                    </thead>
                                 <tbody>`;
                for (var i = 0; i < arr.length; i++)
                {
                    let mainobj = arr[i];
                    output += `
                                        <tr>
                                            <td align="center">` + count + `</td>
                                            <td align="center">` + mainobj.name + `</td>
                                            <td align="center">` + mainobj.email + `</td>
                                            <td align="center">` + mainobj.phone_no + `</td>
                                            <td align="center">` + mainobj.subject + `</td>
                                            <td align="center">` + mainobj.message + `</td>
                                        </tr>`;
                                    count++;
                }

                output += `</tbody></table>`;

                document.getElementById("out").innerHTML = output;
            }

        </script>-->

    </head>
    <body onload="getmessages()">
        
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
                    <h1 class="text-center p-3" style="color:white"><img class="img-fluid logo1" src="images/contact-mail.png" alt="students"> Contact Messages</h1>
                </div>
            </div>
        </div>


        <!--            Dynamic Table shown here-->
        <div class="content" style="margin-bottom: 47px">
            <div class="container">                 
                <div class="table-responsive mt-5">
                    <div>

                    </div>
                </div>
            </div>
        </div>

    </body>
</html>

