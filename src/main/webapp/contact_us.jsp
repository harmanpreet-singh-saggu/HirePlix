<%@page contentType="text/html" pageEncoding="UTF-8"%>

<html>
    <head>
        <title>Contact us</title>

        <%@include file="public_header.jsp"%>

        <style>

            .map-container{
                overflow:hidden;
                position:relative;
                height:0;
                margin:40px;
                padding:20px;
            }
            .map-container iframe{
                left:0;
                top:0;
                height:100%;
                width:100%;
                position:absolute;
            }

        </style>

        <!--
                <script>
                    function contactus()
                    {
                        var name = document.getElementById("name").value;
                        var email = document.getElementById("email").value;
                        var mobileno = document.getElementById("phone").value;
                        var subject = document.getElementById("subject").value;
                        var message = document.getElementById("message").value;
        
                        var mailFormat = /\S+@\S+\.\S+/;
        
                        if (name === "" || email === "" || mobileno === "" || subject === "" || message === "")
                        {
                            swal({
                                title: "Error!",
                                text: "Please Fill All Required Details",
                                icon: "warning",
                                button: "OK"
                            });
                        } else
                        {
        
                            if (!email.match(mailFormat))
                            {
                                swal({
                                    title: "Error!",
                                    text: "Invalid Email Address",
                                    icon: "warning",
                                    button: "OK"
                                });
                            } else
                            {
                                var formdata = new FormData();
                                formdata.append("name", name);
                                formdata.append("email", email);
                                formdata.append("mobileno", mobileno);
                                formdata.append("subject", subject);
                                formdata.append("message", message);
        
        
        
                                var url = "./contactusdetails";
        
                                fetch(url, {method: "POST", body: formdata})
                                        .then(response => response.text())
                                        .then(ans => renderAsHtml(ans));
                            }
                        }
                    }
                    function renderAsHtml(ans)
                    {
                        console.log(ans);
        
                        if (ans.match("Fail"))
                        {
                            swal({
                                title: "Error!",
                                text: "Not send",
                                icon: "warning",
                                button: "OK"
                            });
                        } else
                        {
                            
                            swal({
                                title: "Success!!",
                                text: "Message send successfully",
                                icon: "success",
                                button: "OK"
                            })
                                    .then((value) => {
                                        location.reload();
                                    });
        
                        }
                    }
                </script>-->
    </head>
    <body>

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

        <div class="container-fluid" style="background-color:white;margin-top: 75px">
            <div class="row"> 

                <div class="col-sm-6" style="padding-top:85px">
                    <img src="images/5155601_2692118.jpg" class="img-fluid" alt="login">
                </div>

                <div class="col-sm-6" align="center" style="padding-top: 65px; padding-left: 65px; padding-right:65px">
                    <form>
                        <img src="images/phone.png" class="img-fluid" alt="login logo" width="50" height="50">
                        <h1 class="text-center mb-4 " style="color:#233265;text-shadow: 2px 2px 8px white;">Contact Us</h1>
                        <h6 class="text-center mb-2 " style="color:#233265;text-shadow: 2px 2px 8px white;">We'd Love To Here From You</h6>
                        <label class="text-center mb-5 " style="color:#233265;text-shadow: 2px 2px 8px white;">Send a message and we'll respond as soon as possible</label>

                        <div class="row" style="padding-left:50px;padding-right: 30px">
                            <div class="col-sm-6">
                                <div class="form-group mb-4"  align="left">
                                    <label for="name" class=' text-center' style="color:#233265"><b>Name <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="name" id="name" placeholder="Your Name" class="form-control" >
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="form-group mb-4"  align="left">
                                    <label for="email" class=' text-center' style="color:#233265"><b>Email <label style="color:red"> *</label></b></label>
                                    <input type="email" required name="email" id="email" placeholder="Your Email" class="form-control" >
                                </div>
                            </div>
                        </div>

                        <div class="row" style="padding-left:50px;padding-right: 30px">
                            <div class="col-sm-6">
                                <div class="form-group mb-4"  align="left">
                                    <label for="phone" class=' text-center' style="color:#233265"><b>Phone <label style="color:red"> *</label></b></label>
                                    <input type="number" required name="phone" id="phone" placeholder="Phone-No" class="form-control">
                                </div>
                            </div>
                            <div class="col-sm-6">
                                <div class="form-group mb-4"  align="left">
                                    <label for="subject" class=' text-center' style="color:#233265"><b>Subject <label style="color:red"> *</label></b></label>
                                    <input type="text" required name="subject" id="subject" placeholder="Subject" class="form-control">
                                </div>
                            </div>
                        </div>

                        <div class="row">
                            <div class="col-sm-2">

                            </div>
                            <div class="col-sm-8">
                                <div class="form-group mb-4"  align="left">
                                    <label for="message" class=' text-center' style="color:#233265"><b>Message <label style="color:red"> *</label></b></label>
                                    <textarea required name="message" id="message" placeholder="Message" class="form-control" ></textarea>

                                </div>
                            </div>
                            <div class="col-sm-2">

                            </div>
                        </div>

                        <div class="row mt-3 mb-5 ">
                            <div class="col-sm-4">

                            </div>
                            <div class="col-md-4 d-grid">
                                <a class="btn" onclick="contactus()">Send Message</a>
                            </div>
                            <div class="col-sm-4">

                            </div>
                        </div>
                    </form>
                </div>


            </div>
        </div>

        <div class="container">
            <div class="row">
                <div class="col-sm-4">
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <h2 style="color:#2B3056">Main Office</h2>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <div style="width: 20rem; border: solid 1px #2B3056">
                                <div>
                                    <div class="row p-3">
                                        <h4>Guru Nanak Dev University, Amritsar</h4>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-phone" aria-hidden="true"></i> +880-187 346 8987</h6>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-map-marker" aria-hidden="true"></i> Opposite Kabir Park, Amritsar</h6>
                                    </div>
                                </div>
                                
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-4">
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <h2 style="color:#2B3056">Office - 1</h2>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <div style="width: 20rem; border: solid 1px #2B3056">
                                <div>
                                    <div class="row p-3">
                                        <h4>Guru Nanak Dev University, Sathiala</h4>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-phone" aria-hidden="true"></i> +981-187 346 8987</h6>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-map-marker" aria-hidden="true"></i> Sathiala</h6>
                                    </div>
                                </div>
                                
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-sm-4">
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <h2  style="color:#2B3056">Office - 2</h2>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-sm-12" align="center">
                            <div style="width: 20rem ; border: solid 1px #2B3056">
                                <div>
                                    <div class="row p-3">
                                        <h4>Guru Nanak Dev Uni, Regional Campus</h4>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-phone" aria-hidden="true"></i> +998-187 346 8987</h6>
                                    </div>
                                    <div class="row p-3">
                                        <h6><i class="fa fa-map-marker" aria-hidden="true"></i> Amritsar</h6>
                                    </div>
                                </div>
                                
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="container-fluid">
            <div class="row" align="center">
                <div class="col-sm-1">

                </div>
                <div class="col-sm-5" style="margin-top:180px">
                    <div class="row mb-5">
                        <div class="col-sm-12" >
                            <div class="row">
                                <div class="col-sm-1 mt-2" align="center">
                                    <i class="fa fa-home fa-lg" aria-hidden="true" style="color:#233265; background-color:#C7DCF1;padding: 15px;border-radius: 30px"></i>

                                </div>
                                <div class="col-sm-3" align="center">
                                    <h4 style="color:#233265">Reach Us</h4>
                                    <label style="color:#EE4B7F">Amritsar,Punjab</label>
                                </div>
                                <div class="col-sm-4">

                                </div>
                                <div class="col-sm-4">

                                </div>
                            </div>
                        </div>

                    </div>
                    <div class="row mb-5">
                        <div class="col-sm-12">
                            <div class="row" >
                                <div class="col-sm-1 mt-2" align="center">
                                    <i class="fa fa-envelope fa-lg" aria-hidden="true" style="color:#233265; background-color:#C7DCF1;padding: 15px;border-radius: 30px"></i>

                                </div>
                                <div class="col-sm-3" align="center">
                                    <h4 style="color:#233265">Drop A Mail</h4>
                                    <label style="color:#EE4B7F">hirePlex@gmail.com</label>
                                </div>
                                <div class="col-sm-4">

                                </div>
                                <div class="col-sm-4">

                                </div>

                            </div>
                        </div>

                    </div>
                    <div class="row mb-5">
                        <div class="col-sm-12">
                            <div class="row">
                                <div class="col-sm-1 mt-2" align="center">
                                    <i class="fa fa-phone fa-lg" aria-hidden="true" style="color:#233265; background-color:#C7DCF1;padding: 15px;border-radius: 30px"></i>
                                </div>
                                <div class="col-sm-3" align="center">
                                    <h4 style="color:#233265">Make A Call</h4>
                                    <label style="color:#EE4B7F">+917888944342</label>
                                </div>
                                <div class="col-sm-4">

                                </div>
                                <div class="col-sm-4">

                                </div>
                            </div>
                        </div>

                    </div>
                </div>
                <div class="col-sm-6"> 
                    <div id="map-container-google-1" class="z-depth-1-half map-container" style="height: 500px;width: 500px">
                        <iframe src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d108704.38024381117!2d74.80008003658462!3d31.63352503301348!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x391964aa569e7355%3A0xeea2605bee84ef7d!2sAmritsar%2C%20Punjab!5e0!3m2!1sen!2sin!4v1680073483674!5m2!1sen!2sin"  frameborder="0"
                                style="border:0" allowfullscreen></iframe>
                    </div>
                </div>
            </div>
        </div>

        <%@include file="public_footer.jsp"%>
    </body>
</html>

