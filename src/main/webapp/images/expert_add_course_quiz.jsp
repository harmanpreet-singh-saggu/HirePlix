<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Add Course Quiz</title>
        <link rel="icon" type="image/x-icon" href="images/2172913.png">

        <link href="bootstrap-5.3.0-alpha1-dist/css/bootstrap.css" rel="stylesheet" type="text/css"/>
        <script src="bootstrap-5.3.0-alpha1-dist/js/bootstrap.bundle.js" type="text/javascript"></script>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">

        <style>

            /* width */
            ::-webkit-scrollbar {
                width: 5px;
            }

            /* Track */
            ::-webkit-scrollbar-track {
                background: #f1f1f1;
            }

            /* Handle */
            ::-webkit-scrollbar-thumb {
                background: #888;
            }

            /* Handle on hover */
            ::-webkit-scrollbar-thumb:hover {
                background: #555;
            }

            .admin {
                vertical-align: middle;
                width: 45px;
                height: 45px;
                border-radius: 50%;
            }

            a{
                text-decoration: none;
                color:white;
            }

            a:hover{
                text-decoration: none;
                color:#c82c74;
            }


            .btn{
                background-color:  #233265;
                color:white;
            }

            .btn:hover {
                /*                background-color:  #ecb2dc;*/
                background-color: #EE7096;
                color:white;
            }

            .contact{
                background-color:  #EE7096;
                color:white;
            }

            .contact:hover{
                background-color: #EE7096;
                color:white;
            }

            #back1{
                background-color: #e3f2fd;
                height: 580px;
            }

            #back2{
                background-image: url('images/Hero BG1 - Copy.png');
                background-color: #233265;
                background-repeat: no-repeat;
                background-size: cover;
                height: 580px;
            }

            .butt {
                /*                background-image: linear-gradient(to right,#b04774 , #1F86C0);*/
                background-color: #EA4C89;
                color:white;
            }

            .butt:hover {
                background-image: linear-gradient(to left,#d56393 , #1F86C0);
                color:white;
            }

            .card {
                box-shadow: 1px 1px 12px #233265;
            }

            .category{
                box-shadow: 1px 1px 4px #233265;
            }

            .course{
                width: 287px;
                height:175px;
            }

            .logo{
                width: 130px;
                height: 130px;
            }

            .logo1{
                width: 70px;
                height: 70px;
            }

            .checked {
                color: orange;
            }

            ul{
                list-style-type: none;
            }


            .hover-underline-animation:hover{
                color:#EE7096;

            }
            .hover-underline-animation {
                display: inline-block;
                position: relative;
                color:#233265;
            }
            .hover-underline-animation:after {
                content: '';
                position: absolute;
                width: 100%;
                transform: scaleX(0);
                height: 1px;
                bottom: 0;
                left: 0;
                background-color:#233265;
                transform-origin: bottom right;
                transition: transform 0.25s ease-out;

            }
            .hover-underline-animation:hover:after {
                transform: scaleX(1);
                transform-origin: bottom left;
            }

            .dropdown-item{
                /*                background-color: #233265;*/
                color:#233265;
            }
            .dropdown-item:hover{
                /*                background-color: #233265;*/
                color:#EE7096;
            }
        </style>
    </head>
    <body>

        <div>
            <nav class="navbar navbar-expand-lg navbar-light fixed-top" style="background-color: #e3f2fd">

                <a href="demo_navbar.html" class="navbar-brand text-yellow"><img src="images/2172913.png" width="50" height="50" alt="logo"><img src="images/logo2.png" width="170" height="30" alt="logo"></a>

                <button class="navbar-toggler" data-bs-toggle="collapse" data-bs-target="#menu1">
                    <span class="navbar-toggler-icon"></span></button>
                <div class="collapse navbar-collapse" id="menu1">

                    <ul class="navbar-nav nav me-auto">
                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="expert_homepage.html" style="color:#233265"><b class="hover-underline-animation">Home</b></a></li>
                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Courses</b></a></li>

                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Lessons</b></a></li>

                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Videos</b></a></li>

                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Tests</b></a></li>

                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Evaluate Tests</b></a></li>

                        <li class="nav-item" style="padding-left:5px"><a class="nav-link" href="#" style="color:#233265"><b class="hover-underline-animation">Queries</b></a></li>

                    </ul>
                    <form class="d-flex mt-3" style="padding-left:5px">
                        <a href="demo_login3.html" class="btn butt" style="margin-right:10px"> Account <i class="fa fa-cog" aria-hidden="true"></i></a>
                        <a href="demo_signup.html" class="btn butt" style="margin-right:10px"> Log Out <i class="fa fa-sign-out" aria-hidden="true"></i></a>
                    </form>
                </div>

            </nav>
        </div>

        <div class="container-fluid" style="background-color:white;margin-top: 100px">
            <div class="row"> 
                <div class="col-sm-6 pt-5" >
                    <img src="images/7416535_4772.jpg" class="img-fluid" alt="login" style="padding:40px">
                </div>

                <div class="col-sm-6 mt-3" align="center" style="padding-left:100px;padding-right: 100px">
                    <form>
                        <img class="img-fluid logo1" src="images/video_1.png" alt="video">
                        <h1 class="text-center mb-4 " style="color:#233265;text-shadow: 2px 2px 8px white;">Add Course Quiz</h1>

                        <div class="mb-5"  align="left">
                            <label class=' text-center' style="color:#233265"><b>Select Course <label style="color:red"> *</label></b></label>
                            <select class="form-select" style="border-radius: 30px;border-color:#233265">
                                <option>1</option>
                                <option>2</option>
                                <option>3</option>
                                <option>4</option>
                            </select>
                        </div>

                        <div class="mb-5"  align="left">
                            <label for="name" class=' text-center' style="color:#233265"><b>Quiz Name <label style="color:red"> *</label></b></label>
                            <input type="text" required name="name" id="name" placeholder="Video Name" class="form-control" style="border-radius: 30px;border-color:#233265">
                        </div>
                        
                        <div class="row">
                            <div class="col-sm-3">
                                
                            </div>
                            <div class="col-md-6 d-grid">
                                <button type="button" value="Add Course" class="btn mt-2" style="margin:3px">Add Quiz</button>
                            </div>
                            <div class="col-sm-3">
                                
                            </div>
                        </div>

                    </form>
                </div>


            </div>
        </div>
    </body>
</html>

