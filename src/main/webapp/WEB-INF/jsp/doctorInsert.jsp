<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Doctor Registration</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">


<style>


body{

    background:linear-gradient(135deg,#e3f2fd,#ffffff);
    font-family:'Segoe UI',sans-serif;

}



/* Main Container */


.container{

    max-width:700px;
    margin-top:50px;

}



/* Heading */


h2{

    color:#0062E6;
    font-weight:800;
    text-transform:uppercase;
    letter-spacing:2px;
    margin-bottom:35px;

}





/* Form Card */


form{

    background:white;
    padding:35px;
    border-radius:20px;
    box-shadow:0 10px 30px rgba(0,0,0,0.18);

}





/* Labels */


label{

    font-weight:600;
    color:#333;
    margin-bottom:8px;

}




/* Input Fields */


.form-control{

    border-radius:12px;
    padding:12px;
    border:1px solid #ccc;
    transition:0.3s;

}



.form-control:focus{

    border-color:#0062E6;
    box-shadow:0 0 8px rgba(0,98,230,0.3);

}





/* Submit Button */


.btn-primary{

    width:100%;
    padding:13px;
    border-radius:30px;
    background:linear-gradient(45deg,#0062E6,#33AEFF);
    border:none;
    font-size:18px;
    font-weight:bold;
    transition:0.3s;

}



.btn-primary:hover{

    transform:scale(1.05);
    background:linear-gradient(45deg,#0050c8,#008cff);

}





/* Form Animation */


form{

    animation:slide 0.6s ease;

}


@keyframes slide{

from{

    opacity:0;
    transform:translateY(30px);

}

to{

    opacity:1;
    transform:translateY(0);

}

}



</style>


</head>



<body>


<div class="container">


<h2 class="text-center">

👨‍⚕️ Doctor Registration Form

</h2>




<form action="insertDoctor" method="post">


<div class="mb-3">

<label>ID</label>

<input type="number" name="id" class="form-control">

</div>



<div class="mb-3">

<label>Name</label>

<input type="text" name="name" class="form-control">

</div>



<div class="mb-3">

<label>Degree</label>

<input type="text" name="degree" class="form-control">

</div>



<div class="mb-3">

<label>Specialisation</label>

<input type="text" name="specialisation" class="form-control">

</div>



<div class="mb-3">

<label>Experience</label>

<input type="text" name="experience" class="form-control">

</div>



<div class="mb-3">

<label>Contact</label>

<input type="text" name="contact" class="form-control">

</div>



<div class="mb-3">

<label>Time</label>

<input type="text" name="time" class="form-control">

</div>



<input type="submit" value="Save Doctor" class="btn btn-primary">



</form>


</div>



</body>
</html>