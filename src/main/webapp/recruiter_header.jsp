<link rel="icon" type="image/x-icon" href="images/2172913.png">

<link href="bootstrap-5.3.0-alpha1-dist/css/bootstrap.css" rel="stylesheet" type="text/css"/>
<script src="bootstrap-5.3.0-alpha1-dist/js/bootstrap.bundle.js" type="text/javascript"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/4.7.0/css/font-awesome.min.css">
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

    a{
        text-decoration: none;
        color:white;
    }

    a:hover{
        text-decoration: none;
        color:#c82c74;
    }



    .hover-underline-animation:hover{
        color:#00CCC0;

    }
    .hover-underline-animation {
        display: inline-block;
        position: relative;
        color:white;
    }
    .hover-underline-animation:after {
        content: '';
        position: absolute;
        width: 100%;
        transform: scaleX(0);
        height: 1px;
        bottom: 0;
        left: 0;
        background-color:white;
        transform-origin: bottom right;
        transition: transform 0.25s ease-out;

    }
    .hover-underline-animation:hover:after {
        transform: scaleX(1);
        transform-origin: bottom left;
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


    ul{
        list-style-type: none;
    }


    span {
        display: flex;
        flex-direction: row;
    }
    span:before, span:after{
        content: "";
        flex: 1 1;
        border-bottom: 0.5px solid;
        margin: auto;
    }
    span:before {
        margin-right: 10px
    }
    span:after {
        margin-left: 10px
    }

    .course{
        width: 507px;
        height:355px;
    }

    .video{
        width: 307px;
        height:255px;
    }
    
    .logo1{
        width: 80px;
        height: 80px;
    }
</style>
