<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Patient Registration</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;

    background:
    linear-gradient(135deg,#e8f5e9,#ffffff);

    font-family:'Segoe UI',sans-serif;

    display:flex;

    align-items:center;

    justify-content:center;

}




/* Main Container */


.container{

    max-width:700px;

}





/* Heading */


h2{

    font-size:42px;

    font-weight:900;

    color:#11998e;

    text-transform:uppercase;

    letter-spacing:3px;

    text-align:center;

    margin-bottom:35px;


    text-shadow:

    0 5px 12px rgba(0,0,0,0.2);

}






/* Form Card */


form{


    background:rgba(255,255,255,0.95);

    padding:40px;

    border-radius:25px;


    box-shadow:

    0 20px 45px rgba(0,0,0,0.25);


    animation:openForm 0.8s ease;


}






/* Labels */


label{

    font-size:17px;

    font-weight:700;

    color:#333;

    margin-bottom:8px;

}





/* Inputs */


.form-control{


    height:55px;

    border-radius:15px;

    border:2px solid #ddd;

    padding-left:18px;

    font-size:16px;


    transition:0.3s;


}





.form-control:focus{


    border-color:#11998e;


    box-shadow:

    0 0 15px rgba(17,153,142,0.35);


}






/* Save Button */


.btn-primary{


    width:100%;

    height:55px;

    border:none;

    border-radius:30px;


    background:

    linear-gradient(45deg,#11998e,#38ef7d);


    font-size:18px;

    font-weight:800;


    transition:0.3s;


}






.btn-primary:hover{


    transform:scale(1.05);


    box-shadow:

    0 10px 25px rgba(17,153,142,0.4);


}






/* Animation */


@keyframes openForm{


from{

    opacity:0;

    transform:translateY(50px);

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



<h2>

🧑‍⚕️ Patient Registration Form

</h2>





<form action="insertPatient" method="post">



<div class="mb-3">

<label>ID</label>

<input type="number" name="id" class="form-control">

</div>





<div class="mb-3">

<label>Name</label>

<input type="text" name="name" class="form-control">

</div>





<div class="mb-3">

<label>Age</label>

<input type="number" name="age" class="form-control">

</div>





<div class="mb-3">

<label>Contact</label>

<input type="text" name="contact" class="form-control">

</div>





<div class="mb-3">

<label>Weight</label>

<input type="text" name="weight" class="form-control">

</div>





<div class="mb-3">

<label>Gender</label>

<input type="text" name="gender" class="form-control">

</div>





<input type="submit" 
value="Save Patient" 
class="btn btn-primary">





</form>



</div>



</body>
</html>