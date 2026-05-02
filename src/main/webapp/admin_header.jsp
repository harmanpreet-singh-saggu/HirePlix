<link rel="icon" type="image/x-icon" href="images/2172913.png">

<link href="bootstrap-5.3.0-alpha1-dist/css/bootstrap.css" rel="stylesheet" type="text/css"/>
<script src="bootstrap-5.3.0-alpha1-dist/js/bootstrap.bundle.js" type="text/javascript"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
<link rel="stylesheet" href="https://www.w3schools.com/w3css/4/w3.css">
<script src="https://unpkg.com/sweetalert/dist/sweetalert.min.js"></script>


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
        width: 35px;
        height: 35px;
        border-radius: 50%;
    }

    .logo1{
        width: 50px;
        height: 50px;
    }

    .btn-info{
        background-color:  #233265;
        color:white;
    }

    .btn-info:hover {
        /*                background-color:  #ecb2dc;*/
        background-color: #EE7096;
        color:white;
    }


    .butt {
        /*                background-image: linear-gradient(to right,#b04774 , #1F86C0);*/
        background-color:#00ADA3;
        color:white;
    }

    .butt:hover {
        background-color: #D44960;
        color:white;
    }

    body {
        margin: 0;
        font-family: "Lato", sans-serif;
    }

    .sidebar {
        margin: 0;
        padding: 0;
        width: 250px;
        background-color: #003B37;
        position: fixed;
        height: 100%;
        overflow: auto;
    }

    .sidebar a {
        display: block;
        color: white;
        padding: 14px;
        text-decoration: none;
    }

    .sidebar a.active {
        background-color: #003B37;
        color: white;

    }

    .sidebar a:hover:not(.active) {
        background-color: white;
        color: #003B37;
    }

    div.content {
        margin-left: 330px;
        padding: 1px 16px;

    }

    .left-pan{
        padding-left: 7px;
    }

    .left-pan i{

        padding-left: 10px;
    }

    .form-input{

        height: 55px;
        text-indent: 33px;
        border-radius: 10px;
    }

    .form-input:focus{

        box-shadow: none;
        border:none;
    }

    @media screen and (max-width: 700px) {
        .sidebar {
            width: 100%;
            height: auto;
            position: relative;
        }
        .sidebar a {
            float: left;
        }
        div.content {
            margin-left: 0;
        }
    }
    @media screen and (max-width: 400px) {
        .sidebar a {
            text-align: center;
            float: none;
        }
    }

    
</style>
