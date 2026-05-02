<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Resume</title>
        <%@include file="public_header.jsp"%>

        <style>
            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
            }
            html {
                height: 100%;
            }

            body {
                min-height: 100%;
                background: #eee;
                font-family: 'Lato', sans-serif;
                font-weight: 400;
                color: #222;
                font-size: 14px;
                line-height: 23px;
                padding-bottom: 50px;
            }

            .container {
                max-width: 800px;
                background: #fff;
                margin: 0px auto 0px;
                /*                box-shadow: 1px 1px 2px #DAD7D7;*/
                box-shadow: rgba(0, 0, 0, 0.25) 0px 54px 55px, rgba(0, 0, 0, 0.12) 0px -12px 30px, rgba(0, 0, 0, 0.12) 0px 4px 6px, rgba(0, 0, 0, 0.17) 0px 12px 13px, rgba(0, 0, 0, 0.09) 0px -3px 5px;
                border-radius: 3px;
                padding: 40px;
                margin-top: 50px;
            }

            .header {
                margin-bottom: 30px;

                .full-name {
                    font-size: 40px;
                    text-transform: uppercase;
                    margin-bottom: 5px;
                }

                .first-name {
                    font-weight: 700;
                }

                .last-name {
                    font-weight: 300;
                }

                .contact-info {
                    margin-bottom: 20px;
                }

                .email ,
                .phone {
                    color: #999;
                    font-weight: 300;
                }

                .separator {
                    height: 10px;
                    display: inline-block;
                    border-left: 2px solid #999;
                    margin: 0px 10px;
                }

                .position {
                    font-weight: bold;
                    display: inline-block;
                    margin-right: 10px;
                    text-decoration: underline;
                }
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

                .section__list-item {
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
            function downloadresume()
            {
                document.getElementById("download").style.display = "none";
                window.print();
            }
        </script>
    </head>
    <body >
        <div class="container">
            <div class="row">
                <div class="col-sm-2" align="left">
                    <img src="images/Guru_Nanak_Dev_University_Logo.png" class="img-fluid" alt="login" width="90" height="90">
                </div>
                <div class="col-sm-8" align="right">
                    <h4><b>Harmanpreet Singh</b></h4>
                    <h6>M.C.A - Computer Applications</h6>
                    <h6><b>Ph: </b>+91-7888944342</h6>
                    <h6><b>Email: </b>sagguh06@gmail.com</h6>
                </div>
                <div class="col-sm-2" align="left">
                    <img src="images/harman.jpeg" class="img-fluid" alt="login" width="120" height="120">
                </div>
            </div>
            <div class="details">
                <div class="section">
                    <div class="section__title">Brief Overview / Career Objective / Summary</div>
                    <div class="section__list">
                        <div class="section__list-item">
                            <div class="text">To gain and share knowledge as much as I could and serve people and organization with all possible efforts.</div>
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
                                                <p><b>Languages :</b> C++ , OOPS, SQL</p>
                                            </li>
                                            <li>
                                                <p><b>Web Technologies :</b> HTML , CSS , JAVASCRIPT , PHP </p>
                                            </li>
                                            <li>
                                                <p><b>Framework :</b> ANGULAR, SPRING BOOT , BOOTSTRAP</p>
                                            </li>
                                            <li>
                                                <p><b>Areas of Interest :</b> DATA STRUCTURES , DBMS</p>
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
                                            <p>Leadership , Communication , Adaptable , Self Motivation</p>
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
                                <div class="name">Guru Nanak Dev University, Amritsar</div>
                                <div class="addr">M.C.A. - Computer Applications |  CGPA : 8.67 | Year : 2021 - 2023</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name">Guru Nanak Dev University, Amritsar</div>
                                <div class="addr">B.C.A. - Computer Applications |  CGPA : 8.60 | Year : 2018 - 2021</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name">Sidana International School, Amritsar</div>
                                <div class="addr">12th |  CBSE | Percentage : 65%</div>
                                <hr style="border-top: 2px solid #233265">

                                <div class="name">Sri Guru Harkrishan Public School, Golden Avenue, Amritsar</div>
                                <div class="addr">10th |  CBSE | Percentage : 89%</div>
                            </div>
                        </div>
                    </div>

                </div>
                <div class="section">
                    <div class="section__title">Projects</div> 
                    <div class="section__list">
                        <div class="section__list-item">
                            <div class="name">Music on click</div>
                            <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow.</div>
                            <p>Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                        </div>

                        <div class="section__list-item">
                            <div class="name">Study Zone</div>
                            <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow. <a href="/login">link</a>
                            </div>
                            <p>Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                        </div>

                        <div class="section__list-item">
                            <div class="name">HirePlex</div>
                            <div class="text">I am a front-end developer with more than 3 years of experience writing html, css, and js. I'm motivated, result-focused and seeking a successful team-oriented company with opportunity to grow. <a href="/login">link</a>
                            </div>
                            <p>Technologies Used : Java , Spring Boot , HTML , CSS , Javascript</p>
                        </div>
                    </div>
                </div>
                <div class="section">
                    <div class="section__title">Achievements</div>
                    <div class="section__list-item">
                        Football, programming.
                    </div>

                </div>
                <div class="section">
                    <div class="section__title">
                        Interests
                    </div>
                    <div class="section__list">
                        <div class="section__list-item">
                            Football, programming.
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <span class="btn btn-danger" onclick="downloadresume()" id="download">Download <i class="fa fa-download" aria-hidden="true"></i></span>
          
    </body>
</html>

