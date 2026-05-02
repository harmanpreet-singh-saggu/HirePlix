<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>About Company</title>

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
                String id = request.getParameter("recruiter_id");
            %>
            var id = <%= id %>;

            function go()
            {
                viewrecruiterdetails(id);
            }
            
            
            function viewrecruiterdetails(id)
            {
                console.log(id);

                var url = "./getrecruiterbyid?recruiterid=" + id;

                fetch(url)
                        .then(response => response.text())
                        .then(ans => renderAsHtml4(ans));
            }
            function renderAsHtml4(ans)
            {
                var obj = JSON.parse(ans);
                var arr = obj.ans;
                console.log(arr);

                if (arr.length === 0)
                {
                    var output1 = `
                                <div class="alert alert-danger" align="center" style="margin-top:195px">
                                    No Company Details available
                                </div>`;
                    document.getElementById("outt").innerHTML = output1;
                } else
                {
                    document.getElementById("companyname").innerHTML = arr[0].full_name;
                    document.getElementById("recruiterid").value = id;
                    var output = ``;

                    for (let i = 0; i < arr.length; i++) {
                        let mainobj = arr[i];

                        output += `<div class="col-sm-7">
                                    <h1 align="left" style="color:#233265" id="companyname">` + mainobj.full_name + `</h1>
                                    <p><i class="fa fa-map-marker" aria-hidden="true"></i> ` + mainobj.address + `</p>
                                    <p><i class="fa fa-envelope-o" aria-hidden="true"></i> ` + mainobj.email + `</p>
                                    <h4 class="mt-2" align="left" style="color:#233265">About Company</h4>
                                    <h6 style="color:#233265;padding-top: 5px;text-align: justify" id="companydescription">` + mainobj.company_description + `</h6> 
                                    <div class="row">
                                        <div class="col-sm-12" align="left">
                                            <a href="company_jobs.jsp?recruiter_id=` + mainobj.recruiter_id + `" class="btn btn-outline-danger" style="margin-top:20px;padding:10px"><h6><i class="fa fa-arrow-right" aria-hidden="true"></i> Check Jobs</h6></a>
                                            <a class="btn btn-outline-danger" style="margin-top:20px;padding:10px"><h6><i class="fa fa-phone" aria-hidden="true"></i> ` + mainobj.mobile_no + `</h6></a>
                                            <button data-bs-toggle='modal' data-bs-target='#sendquery' class="btn btn-outline-danger" style="margin-top:20px;padding:10px"><h6><i class="fa fa-envelope-o" aria-hidden="true"></i> Send Inquiry</h6></a>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-sm-5" align="center" style="margin-top:20px">
                                    <img src="myuploads/` + mainobj.photo + `" alt="category photo" class="img-fluid coursephoto" id="categoryimage" style="border-radius:40px"/>
                                </div>`;

                    }
                    output += ``;
                    document.getElementById("out").innerHTML = output;
                }
            }


            function sendquerytocompany()
            {
                var id = document.getElementById("recruiterid").value;
                var name = document.getElementById("name").value;
                var email = document.getElementById("email").value;
                var mobile = document.getElementById("mobile").value;
                var location = document.getElementById("location").value;
                var query = document.getElementById("query").value;

                if (name === "" || email === "" || mobile === "" || location === "" || query === "")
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
                    formdata.append("id", id);
                    formdata.append("name", name);
                    formdata.append("email", email);
                    formdata.append("mobile", mobile);
                    formdata.append("location", location);
                    formdata.append("query", query);


                    var url = "./sendquery";

                    fetch(url, {method: "POST", body: formdata})
                            .then(response => response.text())
                            .then(ans => renderAsHtml(ans));

                }
            }
            function renderAsHtml(ans)
            {
                console.log(ans);

                if (ans.match("Fail"))
                {
                    swal({
                        title: "Error!",
                        text: "Your Query already sent",
                        icon: "warning",
                        button: "OK"
                    });
                } else
                {
                    swal({
                        title: "Success!!",
                        text: "Query Sent Successfully",
                        icon: "success",
                        button: "OK"
                    })
                            .then((value) => {
                                location.reload();
                            });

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

        <div>
            <div class="container-fluid back" style="margin-top:155px;padding-bottom:56px;margin-bottom: 140px">
                <div class="container">
                    <div class="row" >
                        <div class="col-sm-1">

                        </div>
                        <div class="col-sm-10 back1" style="box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;border-radius: 15px;padding:20px">
                            <div class="row" id="out">

                            </div>
                        </div>
                        <div class="col-sm-1">

                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="modal fade" id="sendquery">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-body">
                        <div class="modal-header" align="center">
                            <h1 class="text-center" style="color:#233265" align="center">Your message will be sent to <b id="companyname"></b></h1>
                        </div>
                        <div class="modal-body">
                            <form>
                                <input type="hidden" name="recruiterid" id="recruiterid">

                                <label class="mb-3" style="color:#bb2d3b">Please share your details to connect the Placement Consultant</label>

                                <div class="row">
                                    <div class="col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="name" class="text-center" style="color:#233265"><b>Name:</b></label>
                                            <input  type="text" id="name" name="name" required="" class="form-control" placeholder="Your Name">
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="email" class="text-center" style="color:#233265"><b>Email:</b></label>
                                            <input  type="email" id="email" name="email" required="" class="form-control" placeholder="Your Email">
                                        </div>
                                    </div>
                                </div>

                                <div class="row">
                                    <div class="col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="mobile" class="text-center" style="color:#233265"><b>Mobile-No:</b></label>
                                            <input type="tel" id="mobile" name="mobile" required="" class="form-control" maxlength="10" placeholder="Your Mobile-No">
                                        </div>
                                    </div>
                                    <div class="col-sm-6">
                                        <div class="form-group mb-2">
                                            <label for="location" class="text-center" style="color:#233265"><b>Location:</b></label>
                                            <input type="text" id="location" name="location" required="" class="form-control" placeholder="Your Location">
                                        </div>
                                    </div>
                                </div>

                                <div class="form-group mb-2">
                                    <label for="query" class="text-center" style="color:#233265"><b>Send Query:</b></label>
                                    <textarea required name="query" id="query" rows="4" placeholder="Enter your query in brief" class="form-control" ></textarea>
                                </div>

                                <div class="row">
                                    <div class="col-sm-4">

                                    </div>
                                    <div class="col-sm-4">
                                        <div class="d-grid">
                                            <input type="button" value="Submit" class="btn butt btn-category" name="submit" onclick="sendquerytocompany()">
                                        </div>
                                    </div>
                                    <div class="col-sm-4">

                                    </div>
                                </div>
                            </form>
                        </div>
                        <div class="modal-footer">
                            <button class="btn btn-danger close" data-bs-dismiss="modal">Close</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <%@include file="public_footer.jsp"%>

    </body>
</html>

