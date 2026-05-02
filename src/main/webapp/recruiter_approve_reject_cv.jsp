<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Approve / Reject CVs</title>
        <%@include file="recruiter_header.jsp"%>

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

            // Code for View experts
            function view_approve_reject_cvs()
            {
                var url = "./viewallapplyjobsincompany";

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

                var output1 = '<table class="table table-hover table-bordered">';
                var output2 = '<table class="table table-hover table-bordered">';

                output1 += '<thead class="tablehead">';
                output1 += ' <tr>';

                output1 += '<th class="text-center">Name</th>';
                output1 += '<th class="text-center">Email</th>';
                output1 += '<th class="text-center">Job Title</th>';
                output1 += '<th class="text-center">Status</th>';
                output1 += '</tr>';
                output1 += '</thead>';
                output1 += '<tbody>';

                output2 += '<thead class="tablehead">';
                output2 += ' <tr>';
                output2 += '<th class="text-center">Name</th>';
                output2 += '<th class="text-center">Email</th>';
                output2 += '<th class="text-center">Job Title</th>';
                output2 += '<th class="text-center">Status</th>';
                output2 += '</tr>';
                output2 += '</thead>';
                output2 += '<tbody>';

                for (var i = 0; i < arr.length; i++) {
                    var mainobj = arr[i];
                    if (mainobj.status === "Approved") {
                        output1 += '<tr>';
                        output1 += '<td align="center">' + mainobj.first_name + '</td>';
                        output1 += '<td align="center">' + mainobj.email + '</td>';
                        output1 += '<td align="center">' + mainobj.title + '</td>';
                        output1 += '<td align="center">' + mainobj.status + '</td>';
                        output1 += '</tr>';

                    } else if(mainobj.status === "Rejected") {
                        output2 += '<tbody>';
                        output2 += '<tr>';
                        output2 += '<td align="center">' + mainobj.first_name + '</td>';
                        output2 += '<td align="center">' + mainobj.email + '</td>';
                        output2 += '<td align="center">' + mainobj.title + '</td>';
                        output2 += '<td align="center">' + mainobj.status + '</td>';
                        output2 += '</tr>';
                    }
                }
                output1 += '</tbody>';
                output1 += '</table>';

                output2 += '</tbody>';
                output2 += '</table>';
                document.getElementById("Approved").innerHTML = output1;
                document.getElementById("Rejected").innerHTML = output2;
            }


            function approve(id)
            {
                var url = "./approvestatus?id=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml1(ans));
            }
            function renderAsHtml1(ans)
            {
                console.log(ans);
                if (ans.match("success"))
                {
                    location.reload();
                }
            }


            function reject(id)
            {
                var url = "./rejectstatus?id=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml2(ans));
            }
            function renderAsHtml2(ans)
            {
                console.log(ans);
                if (ans.match("success"))
                {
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
    <body onload="view_approve_reject_cvs()">
        <%
           String recruitername = (String)(session.getAttribute("recruitername"));
           String recruiteremail = (String)(session.getAttribute("recruiteremail"));
            
            if(recruitername==null && recruiteremail==null)
            {
               response.sendRedirect("recruiter_login.jsp");
            }
        %>


        <%@include file="recruiter_navbar.jsp"%>

        <div class="container-fluid" style="background-color:white;margin-top: 95px">
            <div class="row">
                <div class="col-sm-6" style="margin-top: 60px; padding-bottom:30px;padding-left:70px;padding-right:70px;padding-top: 30px">
                    <img src="images/9713614_4209186_1.jpg" class="img-fluid" alt="login">
                </div>
                <div class="col-md-6 mcqFixHead">
                    
                    <div class="row mb-4" align="center">

                        <div class="col-sm-12 p-2" align="center">
                            <h1 style="color:#233265"><img src="images/Untitled.png" class="img-fluid logo1" alt="login"> Approved CVs</h1>
                        </div>

                        <div class="col-sm-12" id="Approved">

                        </div>

                        <div class="col-sm-12 p-2" align="center">
                            <h1 style="color:#233265"><img src="images/reject.png" class="img-fluid logo1" alt="login"> Rejected CVs</h1>
                        </div>

                        <div class="col-sm-12 pl-2" id="Rejected">

                        </div>
                    </div>

                </div>
            </div>
        </div>

        <%@include file="recruiter_footer.jsp"%>
    </body>
</html>

