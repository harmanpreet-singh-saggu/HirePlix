<div class="container-fluid" Style="background-color:#2B3056;margin-top: 2px" >
    <div class="row">
        <div class="col-sm-3 col-md-6 col-lg-3" align="center" style="margin-bottom: 20px">
            <a href="index.html"><img src="images/loupe (1).png" width="50" height="60" alt="logo" style="padding-top:20px"><img src="images/Screenshot_15-removebg-preview (1).png" style="padding-top:10px" width="170" height="60" alt="logo"></a>
            <h6 align='center' style="margin-top:45px;color: white">To choose your trending <label style="color:#00CCC0">job dream</label> and to make future bright</h6>
            <h4 style="color:white;padding-top:25px"><i class="fa fa-phone" aria-hidden="true" style="color:red"></i> +7888944342</h4>
            <h6 style="color:white"><i class="fa fa-envelope" aria-hidden="true" style="color:red"></i> hirePlix@gmail.com</h6>
        </div>
        <div class="col-sm-3 col-md-6 col-lg-3" align="center" style="margin-bottom: 20px">
            <h2 style="color:white;padding-top: 20px">About Company</h2>
            <ul style="padding-top:19px">
                <li style="color:white;padding: 8px"><a href="about_us.jsp">About Us</a></li>
                <li style="color:white;padding: 8px"><a href="contact_us.jsp">Contact Us</a></li>
                <li style="color:white;padding: 8px"><a href="admin_login.jsp">Admin Login</a></li>
                <li style="color:white;padding: 8px"><a href="expert_login.jsp">Terms & Condition</a></li>
            </ul>
        </div>
        <div class="col-sm-3 col-md-6 col-lg-3" align="center" style="margin-bottom: 20px">
            <h2 style="color:white;padding-top: 20px">For Candidate's</h2>
            <ul style="padding-top:19px">
                <li style="color:white;padding: 8px"><a href="student_create_resume.jsp">Create Resume</a></li>
                <li style="color:white;padding: 8px"><a href="categories.jsp">Categories</a></li>
                <li style="color:white;padding: 8px"><a href="categories.jsp">Jobs</a></li>
                <li style="color:white;padding: 8px"><a href="consultants.jsp">Recruiter's</a></li>
            </ul>
        </div>
        <div class="col-sm-3 col-md-6 col-lg-3" align="center" style="margin-bottom: 20px">
            <h2 style="color:white;padding-top: 20px" >For Employer's</h2>
            <ul style="padding-top:19px">
                <li style="color:white;padding: 8px"><a href="index.jsp">Post A Job</a></li>
                <li style="color:white;padding: 8px"><a href="about_us.jsp">Jobs Featured</a></li>
                <li style="color:white;padding: 8px"><a href="about_us.jsp">Terms</a></li>
                <li style="color:white;padding: 8px"><a href="about_us.jsp">Community</a></li>
            </ul>
        </div>
    </div>

    <div class="row">
        <div class="col-sm-12">
            <hr style="border-top: 1px solid white">
        </div>
    </div>

    <div class="row" style="margin-top:25px">
        <div class="col-sm-4">

        </div>
        <div class="col-sm-4" align="center">
            <a href="https://www.facebook.com/login/?privacy_mutation_token=eyJ0eXBlIjowLCJjcmVhdGlvbl90aW1lIjoxNjc4MTcyMTgxLCJjYWxsc2l0ZV9pZCI6MjY5NTQ4NDUzMDcyMDk1MX0%3D"><img src="images/facebook_1.png" alt="facebook" width="30" height="30" style="margin-right:15px"></a>
            <a href="https://www.instagram.com/accounts/login/?__coig_restricted=1"><img src="images/instagram.png" alt="instagram" width="30" height="30" style="margin-right:15px"></a>
            <a href="https://twitter.com/i/flow/login?input_flow_data=%7B%22requested_variant%22%3A%22eyJsYW5nIjoiZW4ifQ%3D%3D%22%7D"><img src="images/twitter.png" alt="twitter" width="30" height="30" style="margin-right:15px"></a>
            <a href="https://www.google.com/"><img src="images/google.png" alt="google" width="30" height="30"></a>
        </div>
        <div class="col-sm-4">

        </div>
    </div>

    <div class="row" style="margin-top:25px;padding-bottom: 25px">
        <div class="col-sm-2">

        </div>
        <div class="col-sm-8" align="center">
            <h6 style="color:white"> &copy; Copyright 2023 All Rights Reserved. </h6>
        </div>
        <div class="col-sm-2">

        </div>
    </div>
</div>

<div class="modal fade" id="openprofile" tabindex="-1"
     role="dialog" aria-labelledby="exampleModalLabel"
     aria-hidden="true">
    <div class="modal-dialog modal-sm" style="margin-top:70px;margin-left:1200px" role="document">
        <div class="modal-content">
            <!-- Modal heading -->
            <div class="modal-header" style="background-color:#DEF2F9;color:white">
                <div class="container">
                    <div class="row">

                        <div class="col-sm-12">
                            <div class="row">
                                <div class="col-sm-12">
                                    <h5 class="modal-title" style="color:#233265">Hi,<%=name%></h5>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-sm-12">
                                    <h6 class="modal-title" style="color:#233265"><%=email%></h6>
                                </div>
                            </div>

                        </div>

                    </div>
                </div>

            </div>


            <!-- Modal body with image -->
            <div class="modal-body">

                <table class="table table-bordered table-hover">
                    <tr>
                        <td> <a href="student_profile.jsp" class="detail" style="color:#233265"> <i class="fa fa-user" aria-hidden="true"></i> My Profile</a></td>
                    </tr>
                    <tr>
                        <td> <a href="student_applied_jobs.jsp" class="detail" style="color:#233265"><i class="fa fa-hand-pointer-o" aria-hidden="true"></i> My Applied Jobs</a></td>
                    </tr>
                    <tr>
                        <td> <a href="student_wishlist.jsp" class="detail" style="color:#233265"> <i class="fa fa-check-circle" aria-hidden="true"></i> Check Job Status</a></td>
                    </tr>
                    <tr>
                        <td> <a href="categories.jsp" class="detail" style="color:#233265"> <i class="fa fa-suitcase" aria-hidden="true"></i> Jobs</a></td>
                    </tr>
                    <tr>
                        <td> <a href="student_create_resume.jsp" class="detail" style="color:#233265"> <i class="fa fa-file-text" aria-hidden="true"></i> Create Resume</a></td>
                    </tr>
                    <tr>
                        <td style="color:#233265" id="cursor"> <a  onclick="removesession()"> <i class="fa fa-sign-out" aria-hidden="true"></i> Log Out</a></td>
                    </tr>
                </table>


            </div>
        </div>
    </div>
</div>
