<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Hospital Management System</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">


<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<style>


body{

    background: linear-gradient(135deg,#e3f2fd,#ffffff);
    font-family:'Segoe UI',sans-serif;

}



/* Navbar */

.navbar{

    background:linear-gradient(90deg,#0062E6,#33AEFF);
    box-shadow:0 5px 15px rgba(0,0,0,0.2);

}


.navbar-brand{

    color:white!important;
    font-size:25px;
    font-weight:bold;

}




/* Main Container */

.container{

    max-width:1100px;

}




/* Heading */

.main-title{

    margin-top:50px;
    color:#0062E6;
    font-size:40px;
    font-weight:800;
    text-transform:uppercase;
    letter-spacing:3px;

}



/* Cards */


.card{

    border:none;
    border-radius:20px;
    overflow:hidden;
    background:rgba(255,255,255,0.9);
    box-shadow:0 10px 30px rgba(0,0,0,0.15);
    transition:0.4s;

}



.card:hover{

    transform:translateY(-8px);
    box-shadow:0 15px 35px rgba(0,0,0,0.25);

}




.card-header{

    padding:25px;

}



.card-header h3{

    font-weight:700;
    margin:0;

}



/* Doctor Header */


.doctor-header{

    background:linear-gradient(45deg,#0062E6,#33AEFF);

}




/* Patient Header */


.patient-header{

    background:linear-gradient(45deg,#11998e,#38ef7d);

}




/* Buttons */


.btn{

    padding:12px 25px;
    border-radius:30px;
    font-weight:600;
    margin:5px;
    transition:0.3s;

}



.btn:hover{

    transform:scale(1.08);

}




/* Icon */


.icon{

    font-size:35px;
    margin-right:10px;

}



/* Footer */


.footer{

    margin-top:60px;
    padding:20px;
    text-align:center;
    color:#555;

}



</style>


</head>


<body>



<!-- Navbar -->


<nav class="navbar navbar-expand-lg">

<div class="container">

<a class="navbar-brand">

<i class="fa-solid fa-hospital"></i>
Hospital Management System

</a>


</div>

</nav>





<div class="container">



<h1 class="text-center main-title">

<i class="fa-solid fa-user-doctor"></i>

 Dashboard

</h1>





<!-- Doctor Management -->


<div class="card mt-5 mb-4">



<div class="card-header doctor-header text-white">


<h3>

<i class="fa-solid fa-user-doctor icon"></i>

Doctor Management

</h3>


</div>




<div class="card-body text-center">



<a href="doctorInsert" class="btn btn-primary">

<i class="fa fa-plus"></i>
Doctor Insert

</a>




<a href="doctorUpdate" class="btn btn-warning">

<i class="fa fa-pen"></i>
Doctor Update

</a>




<a href="doctorDelete" class="btn btn-danger">

<i class="fa fa-trash"></i>
Doctor Delete

</a>




<a href="viewDoctors" class="btn btn-success">

<i class="fa fa-eye"></i>
View Doctors

</a>



</div>


</div>







<!-- Patient Management -->


<div class="card mb-4">



<div class="card-header patient-header text-white">


<h3>

<i class="fa-solid fa-bed icon"></i>

Patient Management

</h3>


</div>





<div class="card-body text-center">


<a href="patientInsert" class="btn btn-primary">

<i class="fa fa-plus"></i>
Patient Insert

</a>




<a href="patientUpdate" class="btn btn-warning">

<i class="fa fa-pen"></i>
Patient Update

</a>




<a href="patientDelete" class="btn btn-danger">

<i class="fa fa-trash"></i>
Patient Delete

</a>




<a href="viewPatients" class="btn btn-success">

<i class="fa fa-eye"></i>
View Patients

</a>




</div>


</div>




</div>





<div class="footer">

© 2026 Hospital Management System | Admin Panel

</div>



</body>
</html>