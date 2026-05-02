<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Create Resume</title>

        <%@include file="public_header.jsp"%>


        <style>

            #formback {
                /*                background-image: linear-gradient(to bottom ,#FBF6E0 ,#FFE1ED);*/
                /*                background-color:#FBF6E0;*/
                padding-top: 65px;
                padding-left: 100px;
                padding-right: 100px;
            }

            .or {
                display: flex;
                flex-direction: row;
            }
            .or:before, .or:after{
                content: "";
                flex: 1 1;
                border-bottom: 0.5px solid;
                margin: auto;
            }
            .or:before {
                margin-right: 10px
            }
            .or:after {
                margin-left: 10px
            }



        </style>

        <style>

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            html {
                height: 100%;
            }

            .bodystyle {
                min-height: 100%;
                background: #eee;
                font-family: 'Lato', sans-serif;
                font-weight: 400;
                color: #222;
                font-size: 14px;
                line-height: 23px;
            }

            #container4 {
                max-width: 800px;
                background: #fff;
                margin: 0px auto 0px;
                /*                box-shadow: 1px 1px 2px #DAD7D7;*/
                box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;
                border-radius: 3px;
                padding: 40px;
                margin-top: 50px;
            }

            .details {
                line-height: 20px;

                .section {
                    margin-bottom: 20px;
                }

                .section:last-of-type {
                    margin-bottom: 0px;
                }

                .section__title {
                    letter-spacing: 2px;
                    color: white;
                    font-weight: bold;
                    margin-bottom: 10px;
                    text-transform: uppercase;
                    padding:7px;
                    background-color: #00827A;
                    border-radius: 20px;
                }

                .sectionlistitem {
                    margin-bottom: 20px;
                }

                .section__list-item:last-of-type {
                    margin-bottom: 0;
                }

                .left ,
                .right {
                    vertical-align: top;
                    display: inline-block;
                }

                .left {
                    width: 60%;
                }

                .right {
                    tex-align: right;
                    width: 39%;
                }

                .name {
                    font-weight: bold;
                }

                a {
                    text-decoration: none;
                    color: #000;
                    font-style: italic;
                }

                a:hover {
                    text-decoration: underline;
                    color: #000;
                }

                .skills {

                }

                .skills__item {
                    margin-bottom: 10px;
                }

                .skills__item .right {
                    input {
                        display: none;
                    }

                    label {
                        display: inline-block;
                        width: 20px;
                        height: 20px;
                        background: #C3DEF3;
                        border-radius: 20px;
                        margin-right: 3px;
                    }

                    input:checked + label {
                        background: #79A9CE;
                    }
                }
            }



        </style>

        <script>

            function addNew()
            {
                let newNode = document.createElement("textarea");
                newNode.classList.add("form-control");
                newNode.classList.add("projectField");
                newNode.classList.add("mt-3");
                newNode.setAttribute("rows", 3);
                newNode.setAttribute("placeholder", "Write Project Name , Project Description and Technology Used");

                let Eq = document.getElementById("prname");
                let saddButtonOb = document.getElementById("sAddButton");

                Eq.insertBefore(newNode, saddButtonOb);

                //                let label1 = document.createElement("label");
//                label1.classList.add("mt-2");
//                label1.setAttribute("for", "projectname" + count);
//                label1.innerHTML = `<b>Project Name ` + count + `</b>`;
//                label1.style.color = "#233265";
//
//                let newNode1 = document.createElement("input");
//                newNode1.classList.add("form-control");
//                newNode1.classList.add("mb-2");
//                newNode1.setAttribute("type", "text");
//                newNode1.setAttribute("id", "projectname" + count);
//                newNode1.setAttribute("placeholder", "Project Name");
//
//
//                let label2 = document.createElement("label");
//                label2.setAttribute("for", "projectbrief" + count);
//                label2.innerHTML = `<b>Project Brief ` + count + `</b>`;
//                label2.style.color = "#233265";
//
//                let newNode2 = document.createElement("input");
//                newNode2.classList.add("form-control");
//                newNode2.classList.add("mb-2");
//                newNode2.setAttribute("type", "text");
//                newNode2.setAttribute("id", "projectbrief" + count);
//                newNode2.setAttribute("placeholder", "Project Brief");
//
//
//                let label3 = document.createElement("label");
//                label3.setAttribute("for", "technology" + count);
//                label3.innerHTML = `<b>Technology Used ` + count + `</b>`;
//                label3.style.color = "#233265";
//
//                let newNode3 = document.createElement("input");
//                newNode3.classList.add("form-control");
//                newNode3.classList.add("mb-2");
//                newNode3.setAttribute("type", "text");
//                newNode3.setAttribute("id", "technology" + count);
//                newNode3.setAttribute("placeholder", "Technology used in Project");
//
//                let Eq = document.getElementById("prname");
//                let saddButtonOb = document.getElementById("sAddButton");
//
//                Eq.insertBefore(label1, saddButtonOb);
//                Eq.insertBefore(newNode1, saddButtonOb);
//
//                Eq.insertBefore(label2, saddButtonOb);
//                Eq.insertBefore(newNode2, saddButtonOb);
//
//                Eq.insertBefore(label3, saddButtonOb);
//                Eq.insertBefore(newNode3, saddButtonOb);
            }

            function generateCV()
            {
                var name = document.getElementById("name").value;
                var course = document.getElementById("course").value;
                var contact = document.getElementById("contact").value;
                var photo = document.getElementById("photo").files[0];

                var emailField = document.getElementById("emailField").value;
                var fbField = document.getElementById("fbField").value;
                var instaField = document.getElementById("instaField").value;
                var linkedField = document.getElementById("linkedField").value;

                var objective = document.getElementById("objective").value;

                var languages = document.getElementById("languages").value;
                var web = document.getElementById("web").value;
                var framework = document.getElementById("framework").value;
                var interest = document.getElementById("interest").value;

                var skills = document.getElementById("personalskills").value;

                var collegename = document.getElementById("collegename").value;
                var coursename = document.getElementById("coursename").value;
                var cgpa = document.getElementById("cgpa").value;
                var year = document.getElementById("year").value;

                var collegename2 = document.getElementById("collegename2").value;
                var coursename2 = document.getElementById("coursename2").value;
                var cgpa2 = document.getElementById("cgpa2").value;
                var year2 = document.getElementById("year2").value;

                var collegename3 = document.getElementById("collegename3").value;
                var boardname = document.getElementById("boardname").value;
                var percentage = document.getElementById("percentage").value;

                var collegename4 = document.getElementById("collegename4").value;
                var boardname2 = document.getElementById("boardname2").value;
                var percentage2 = document.getElementById("percentage2").value;

                var achiements = document.getElementById("achiements").value;

                var activities = document.getElementById("activities").value;

                if (name === "" || course === "" || contact === "" || emailField === "" || objective === "" || languages === ""
                        || web === "" || framework === "" || interest === "" || skills === "" || collegename === ""
                        || coursename === "" || cgpa === "" || year === "" || collegename2 === ""
                        || coursename2 === "" || cgpa2 === "" || year2 === "" || collegename3 === ""
                        || boardname === "" || percentage === "" || collegename4 === "" || boardname2 === ""
                        || percentage2 === "")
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
                    formdata.append("photo", photo);

                    var url = "./saveresumephoto";

                    fetch(url, {method: "POST", body: formdata})
                            .then(response => response.text())
                            .then(ans => renderAsHtml(ans));

                    document.getElementById("container1").style.display = "none";
                    document.getElementById("container2").style.display = "none";
                    document.getElementById("container3").style.display = "none";
                    document.getElementById("container5").style.display = "none";
                    document.getElementById("body").className = "bodystyle";

                    document.getElementById("studentname").innerHTML = "<b>" + name + "</b>";
                    document.getElementById("studentclass").innerHTML = course;
                    document.getElementById("studentphone").innerHTML = "<b>Ph: </b>+91-" + contact;
                    document.getElementById("studentemail").innerHTML = "<b>Email: </b>" + emailField;
//                    document.getElementById("studentphoto").src = "images/" + photo.name;

                    document.getElementById("studentobjective").innerHTML = objective;

                    document.getElementById("studentlanguages").innerHTML = "<b>Languages : </b>" + languages;
                    document.getElementById("studentweb").innerHTML = "<b>Web Technologies : </b>" + web;
                    document.getElementById("studentframework").innerHTML = "<b>Framework : </b>" + framework;
                    document.getElementById("studentarea").innerHTML = "<b>Areas of Interest : </b>" + interest;

                    document.getElementById("studentskills").innerHTML = skills;

                    document.getElementById("cn1").innerHTML = collegename;
                    document.getElementById("studentdetails1").innerHTML = coursename + " | CGPA : " + cgpa + " | Year : " + year;

                    document.getElementById("cn2").innerHTML = collegename2;
                    document.getElementById("studentdetails2").innerHTML = coursename2 + " | CGPA : " + cgpa2 + " | Year : " + year2;

                    document.getElementById("sn1").innerHTML = collegename3;
                    document.getElementById("studentdetails3").innerHTML = "12th | " + boardname + " | Percentage : " + percentage + "%";

                    document.getElementById("sn2").innerHTML = collegename4;
                    document.getElementById("studentdetails4").innerHTML = "10th | " + boardname2 + " | Percentage : " + percentage2 + "%";

                    document.getElementById("studentachievements").innerHTML = achiements;

                    document.getElementById("studentinterests").innerHTML = activities;



                    let projects = document.getElementsByClassName("projectField");
                    console.log(projects.length);

                    let str = "";
                    var count = 1;

                    for (var e of projects)
                    {
                        str = str + `<div class="sectionlistitem">
                            <div class="text">` + count + `. ` + e.value + `</div> 
                        </div>`;
                        count++;
                    }
                    document.getElementById("out").innerHTML = str;



                    document.getElementById("container4").style.display = "block";
                    document.getElementById("container6").style.display = "block";

                    document.body.scrollTop = 0;
                    document.documentElement.scrollTop = 0;
                }
            }
            
            function renderAsHtml(ans)
            {
                console.log(ans);
                document.getElementById("studentphoto").src = "myuploads/"+ans;
            }

            function previewFile() {

                const preview = document.getElementById('img8');
                const file = document.querySelector('input[type=file]').files[0];
                const reader = new FileReader();

                reader.addEventListener("load", function () {
                    // convert image file to base64 string
                    preview.src = reader.result;
                }, false);

                if (file) {
                    reader.readAsDataURL(file);
                }

                document.getElementById("img8").style.display = "block";

            }

            function downloadresume()
            {
                document.getElementById("download").style.display = "none";
                window.print();
            }

        </script>

    </head>
    <body id="body">

        <div id="container1">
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
        </div>


        <div class="container" style="margin-top:130px" id="container2">
            <div class="row">
                <div class="col-sm-12" align="center">
                    <h1 style="color:#233265"><img src="images/cv.png" alt="cv" width="60" height="60"> Resume Generator</h1>
                </div>
            </div>
        </div>


        <div class="container" id="container3" style="margin-top:30px;margin-bottom: 50px;box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;">
            <div class="row">
                <div class="col md-6" style="padding:30px">

                    <h2 class="mb-4" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Personal Information</h2>
                    <hr style="border-top: 1px solid black">
                    <div class="form-group">
                        <label for="name" style="color:#233265"><b>Name <span style="color:red">*</span></b></label>
                        <input type="text" id="name" placeholder=" Full Name" class=" form-control">
                    </div>

                    <div class="form-group mt-2">
                        <label for="course" style="color:#233265"><b>Course Name <span style="color:red">*</span></b></label>
                        <input type="text" id="course" placeholder=" Course Name" class=" form-control">
                    </div>

                    <div class="form-group mt-2">
                        <label for="contact" style="color:#233265"><b>Contact No <span style="color:red">*</span></b></label>
                        <input type="tel" id="contact" placeholder=" Contact No" class=" form-control" maxlength="10">
                    </div>

                    <div class="form-group mt-3">
                        <label for="photo" style="color:#233265"><b>Photo <span style="color:red">*</span></b></label>
                        <input type="file" onchange="previewFile()" class="form-control" id="photo">
                        <img id="img8" src="images/harman.jpeg" height="170" width="150" alt="" style="display:none" class="mt-2">
                    </div>

                    <h4 class="mt-5 mb-4" style="color:#D64A63">Important Links</h4>
                    <div class="form-group mt-2">

                        <label for="emailfield" style="color:#233265"><i class="fa fa-envelope-o" aria-hidden="true"></i> <b>Email <span style="color:red">*</span></b></label>
                        <input type="text" id="emailField" placeholder=" Email" class=" form-control">

                    </div>
                    <div class="form-group mt-2">

                        <label for="fbfield" style="color:#233265"><i class="fa fa-facebook" aria-hidden="true"></i> <b>Facebook</b></label>
                        <input type="text" id="fbField" placeholder=" Facebook" class=" form-control">

                    </div>
                    <div class="form-group mt-2">

                        <label for="instafield" style="color:#233265"><i class="fa fa-instagram" aria-hidden="true"></i> <b>Instagram</b></label>
                        <input type="text" id="instaField" placeholder=" Instagram" class=" form-control">

                    </div>
                    <div class="form-group mt-2">

                        <label for="linkedField" style="color:#233265"><i class="fa fa-linkedin" aria-hidden="true"></i> <b>Linkedin</b></label>
                        <input type="text" id="linkedField" placeholder=" LinkedIn" class=" form-control">

                    </div>
                </div>

                <div class="col md-6" style="padding:30px">
                    <h2 class="mb-4" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Professional Information</h2>
                    <hr style="border-top: 1px solid black">
                    <div class="form-group">
                        <label for="objective" style="color:#233265"><b>Objective <span style="color:red">*</span></b></label>
                        <input type="text" id="objective" placeholder="Brief Objective" class=" form-control">
                    </div>

                    <h5 class="mt-5 mb-4" style="color:#D64A63">Technical Skills</h5>
                    <div class="form-group mt-2">
                        <label for="languages" style="color:#233265"><b>Languages <span style="color:red">*</span></b></label>
                        <input type="text" id="languages" placeholder="Languages" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="web" style="color:#233265"><b>Web Technologies <span style="color:red">*</span></b></label>
                        <input type="text" id="web" placeholder="Web Technologies" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="framework" style="color:#233265"><b>Framework <span style="color:red">*</span></b></label>
                        <input type="text" id="framework" placeholder="Frameworks" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="interest" style="color:#233265"><b>Areas of Interest <span style="color:red">*</span></b></label>
                        <input type="text" id="interest" placeholder="Areas of Interest" class="form-control">
                    </div>


                    <h5 class="mt-5 mb-4" style="color:#D64A63">Personal Skills</h5>
                    <div class="form-group mt-2">
                        <label for="personalskills" style="color:#233265"><b>Personal Skills <span style="color:red">*</span></b></label>
                        <input type="text" id="personalskills" placeholder="Personal skills" class="form-control">
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-sm-12" style="padding:30px">
                    <h2 class="mb-4" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Academics Details</h2>
                    <hr style="border-top: 1px solid black">
                </div>
            </div>

            <div class="row">
                <div class="col md-6" style="padding:30px">

                    <h5 class="mb-4" style="color:#D64A63">Post Graduation Details</h5>
                    <div class="form-group mt-2">
                        <label for="collegename" style="color:#233265"><b>Institute Name <span style="color:red">*</span></b></label>
                        <input type="text" id="collegename" placeholder="Institute Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="coursename" style="color:#233265"><b>Course Name <span style="color:red">*</span></b></label>
                        <input type="text" id="coursename" placeholder="Course Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="cgpa" style="color:#233265"><b>CGPA <span style="color:red">*</span></b></label>
                        <input type="number" id="cgpa" placeholder="CGPA" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="year" style="color:#233265"><b>Year <span style="color:red">*</span></b></label>
                        <input type="text" id="year" placeholder="Post Graduation Year" class="form-control">
                    </div>


                    <h5 class="mt-5 mb-4" style="color:#D64A63">Graduation Details</h5>
                    <div class="form-group mt-2">
                        <label for="collegename2" style="color:#233265"><b>Institute Name <span style="color:red">*</span></b></label>
                        <input type="text" id="collegename2" placeholder="Institute Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="coursename2" style="color:#233265"><b>Course Name <span style="color:red">*</span></b></label>
                        <input type="text" id="coursename2" placeholder="Course Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="cgpa2" style="color:#233265"><b>CGPA <span style="color:red">*</span></b></label>
                        <input type="number" id="cgpa2" placeholder="CGPA" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="year2" style="color:#233265"><b>Year <span style="color:red">*</span></b></label>
                        <input type="text" id="year2" placeholder="Post Graduation Year" class="form-control">
                    </div>
                </div>

                <div class="col md-6">
                    <h5 class="mt-5 mb-4" style="color:#B03C53">12th Details</h5>
                    <div class="form-group mt-2">
                        <label for="collegename3" style="color:#233265"><b>Institute Name <span style="color:red">*</span></b></label>
                        <input type="text" id="collegename3" placeholder="Institute Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="boardname" style="color:#233265"><b>Board Name <span style="color:red">*</span></b></label>
                        <input type="text" id="boardname" placeholder="Board Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="percentage" style="color:#233265"><b>Percentage <span style="color:red">*</span></b></label>
                        <input type="number" id="percentage" placeholder="Percentage" class="form-control">
                    </div>


                    <h5 class="mt-5 mb-4" style="color:#B03C53">10th Details</h5>
                    <div class="form-group mt-2">
                        <label for="collegename4" style="color:#233265"><b>Institute Name <span style="color:red">*</span></b></label>
                        <input type="text" id="collegename4" placeholder="Institute Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="boardname2" style="color:#233265"><b>Board Name <span style="color:red">*</span></b></label>
                        <input type="text" id="boardname2" placeholder="Board Name" class="form-control">
                    </div>
                    <div class="form-group mt-2">
                        <label for="percentage2" style="color:#233265"><b>Percentage <span style="color:red">*</span></b></label>
                        <input type="number" id="percentage2" placeholder="Percentage" class="form-control">
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col md-6" style="padding:30px">

                    <h2 class="mb-4" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Projects</h2>
                    <hr style="border-top: 1px solid black">

                    <div class="form-group" id="prname">
                        <label for="projectname1" style="color:#233265"><b>Projects</b></label>
                        <textarea type="text" placeholder="Write Project Name , Project Description and Technology Used" rows="3" class=" form-control projectField"></textarea>

                        <div class="container mt-2 text-center " id="sAddButton">
                            <input type="button" onclick="addNew()" class="btn butt" value="Add More +">
                        </div>
                    </div>

                    <!--                    <div class="form-group mt-2">
                                            <label for="projectbrief1" style="color:#233265"><b>Project Brief 1</b></label>
                                            <input type="text" id="projectbrief1" placeholder="Project Brief" class=" form-control">
                                        </div>
                    
                                        <div class="form-group mt-2">
                                            <label for="technology1" style="color:#233265"><b>Technology Used 1</b></label>
                                            <input type="text" id="technology1" placeholder="Technologies used in project" class=" form-control">
                                        </div>-->


                </div>
                <div class="col md-6" style="padding:30px">
                    <h2 class="mb-4" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Achievements</h2>
                    <hr style="border-top: 1px solid black">
                    <div class="form-group">
                        <label for="achiements" style="color:#233265"><b>Achievements</b></label>
                        <input type="text" id="achiements" placeholder="Achievements" class=" form-control">
                    </div> 


                    <h2 class="mt-2" style="color:#B03C53"><i class="fa fa-pencil-square-o" aria-hidden="true"></i> Extra Curriculum Activities</h2>
                    <hr style="border-top: 1px solid black">
                    <div class="form-group mt-2">
                        <label for="activities" style="color:#233265"><b>Activities</b></label>
                        <input type="text" id="activities" placeholder="Activities" class="form-control">
                    </div>
                </div>
            </div>

            <div class="row">
                <div class="col-sm-4">

                </div>
                <div class="col-sm-4 mb-3 mt-5" align="center">
                    <input type="button" onclick="generateCV()" class=" btn butt" value="Generate CV">
                </div>
                <div class="col-sm-4">

                </div>
            </div>
        </div>


        <div class="container" id="container4" style="display: none">
            <div class="row">
                <div class="col-sm-2" align="left">
                    <img src="images/Guru_Nanak_Dev_University_Logo.png" class="img-fluid" alt="login" width="90" height="90">
                </div>
                <div class="col-sm-8" align="right">
                    <h4 id="studentname"><b>Harmanpreet Singh</b></h4>
                    <h6 id="studentclass">M.C.A - Computer Applications</h6>
                    <h6 id="studentphone"><b>Ph: </b>+91-7888944342</h6>
                    <h6 id="studentemail"><b>Email: </b>sagguh06@gmail.com</h6>
                </div>
                <div class="col-sm-2" align="left">
                    <img src="images/harman.jpeg" class="img-fluid" alt="login" width="120" height="120" id="studentphoto">
                </div>
            </div>
            <div class="details">
                <div class="section">
                    <div class="section__title">Brief Overview / Career Objective / Summary</div>
                    <div class="section__list">
                        <div class="section__list-item">
                            <div class="text" id="studentobjective">To gain and share knowledge as much as I could and serve people and organization with all possible efforts.</div>
                        </div>
                    </div>
                </div>
                <div class="section">
                    <div class="section__title">Key Expertise / Skills</div>
                    <div class="section__list">
                        <div class="section__list-item">
                            <div class="row">
                                <div class="col-sm-3">
                                    <div class="name">Technical Skills - </div>
                                </div>
                                <div class="col-sm-9">
                                    <div class="text">
                                        <ol>
                                            <li>
                                                <p id="studentlanguages"><b>Languages :</b> C++ , OOPS, SQL</p>
                                            </li>
                                            <li>
                                                <p id="studentweb"><b>Web Technologies :</b> HTML , CSS , JAVASCRIPT , PHP </p>
                                            </li>
                                            <li>
                                                <p id="studentframework"><b>Framework :</b> ANGULAR, SPRING BOOT , BOOTSTRAP</p>
                                            </li>
                                            <li>
                                                <p id="studentarea"><b>Areas of Interest :</b> DATA STRUCTURES , DBMS</p>
                                            </li>
                                        </ol>
                                    </div>
                                </div>
                            </div>


                        </div>
                        <div class="section__list-item">
                            <div class="row">
                                <div class="col-sm-3">
                                    <div class="name">Personal Skills - </div>
                                </div>
                                <div class="col-sm-9">
                                    <div class="row">
                                        <div class="col-sm-12" align="left">
                                            <p id="studentskills">Leadership , Communication , Adaptable, Self Motivation</p>
                                        </div>
                                    </div>
                                </div>
                            </div>


                        </div>
                    </div>
                </div>
                <div class="section">
                    <div class="section__title">Education</div>
                    <div class="section__list">
                        <div class="section__list-item">
                            <div>
                                <div class="name" id="cn1">Guru Nanak Dev University, Amritsar</div>
                                <div class="addr" id="studentdetails1">M.C.A. - Computer Applications |  CGPA : 8.67 | YEAR : 2021-2023</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name" id="cn2">Guru Nanak Dev University, Amritsar</div>
                                <div class="addr" id="studentdetails2">B.C.A. - Computer Applications |  CGPA : 8.60</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name" id="sn1">Sidana International School, Amritsar</div>
                                <div class="addr" id="studentdetails3">12th |  CBSE | Percentage : 65%</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name" id="sn2">Sri Guru Harkrishan Public School, Golden Avenue, Amritsar</div>
                                <div class="addr" id="studentdetails4">10th |  CBSE | Percentage : 89%</div>
                            </div>
                        </div>
                    </div>

                </div>
                <div class="section">
                    <div class="section__title">Projects</div> 
                    <div class="section__list" id="out">
                        <!--                        <div class="section__list-item">
                                                    <div class="name">Music on click</div>
                                                    <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow.</div>
                                                    <p class="tech">Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                                                </div>
                        
                                                <div class="section__list-item">
                                                    <div class="name">Study Zone</div>
                                                    <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow. <a href="/login">link</a>
                                                    </div>
                                                    <p class="tech">Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                                                </div>
                        
                                                <div class="section__list-item">
                                                    <div class="name">HirePlex</div>
                                                    <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow. <a href="/login">link</a>
                                                    </div>
                                                    <p class="tech">Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                                                </div>-->
                    </div>
                </div>
                <div class="section">
                    <div class="section__title">Achievements</div>
                    <div class="section__list">
                        <div class="section__list-item" id="studentachievements">
                            National Defense Academy, Khadakwasla
                        </div>
                    </div>

                </div>
                <div class="section">
                    <div class="section__title">
                        Interests
                    </div>
                    <div class="section__list">
                        <div class="section__list-item" id="studentinterests">
                            Football, programming.
                        </div>
                    </div>
                </div>
            </div>
        </div>


        <div class="container" id="container6" style="display: none">
            <div class="row">
                <div class="col-sm-12 mt-3 mb-3" align="center">
                    <span class="btn butt" onclick="downloadresume()" id="download">Download <i class="fa fa-download" aria-hidden="true"></i></span>
                </div>
            </div>
        </div>


        <div id="container5">
            <%@include file="public_footer.jsp"%>
        </div>

    </body>
</html>

