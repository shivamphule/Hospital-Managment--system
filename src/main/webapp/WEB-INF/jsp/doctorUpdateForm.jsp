<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Update Doctor</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;

    background:
    linear-gradient(135deg,#e3f2fd,#ffffff);

    font-family:'Segoe UI',sans-serif;

    display:flex;

    justify-content:center;

    align-items:center;

}



/* Container */

.container{

    max-width:750px;

}





/* Heading */


h2{

    font-size:42px;

    font-weight:900;

    color:#0062E6;

    text-transform:uppercase;

    letter-spacing:3px;

    text-align:center;

    margin-bottom:35px;


    text-shadow:

    0 5px 12px rgba(0,0,0,0.2);

}





/* Form Card */


form{

    background:rgba(255,255,255,0.96);

    padding:40px;

    border-radius:25px;


    box-shadow:

    0 20px 45px rgba(0,0,0,0.25);


    animation:showForm 0.8s ease;


}





/* Labels */


label{

    font-size:17px;

    font-weight:700;

    color:#333;

    margin-bottom:8px;

}





/* Input Fields */


.form-control{


    height:55px;

    border-radius:15px;

    border:2px solid #ddd;

    padding-left:18px;

    font-size:16px;

    transition:0.3s;


}




.form-control:focus{


    border-color:#0062E6;


    box-shadow:

    0 0 15px rgba(0,98,230,0.35);


}





/* Readonly ID */


input[readonly]{


    background:#e3f2fd;

    color:#0062E6;

    font-weight:bold;


}





/* Update Button */


.btn-warning{


    width:100%;

    height:55px;


    border:none;

    border-radius:30px;


    background:

    linear-gradient(45deg,#ff9800,#ffc107);


    color:white;


    font-size:19px;

    font-weight:800;


    transition:0.3s;


}





.btn-warning:hover{


    transform:scale(1.05);


    box-shadow:

    0 12px 25px rgba(255,193,7,0.45);


}





/* Doctor Icon Effect */


h2::before{


    content:"👨‍⚕️ ";

}





/* Animation */


@keyframes showForm{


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
Update Doctor Details
</h2>





<form action="updateDoctor" method="post">



<div class="mb-3">

<label>ID</label>

<input type="number" 
name="id" 
value="${doctor.id}" 
class="form-control" 
readonly>

</div>





<div class="mb-3">

<label>Name</label>

<input type="text" 
name="name" 
value="${doctor.name}" 
class="form-control">

</div>





<div class="mb-3">

<label>Degree</label>

<input type="text" 
name="degree" 
value="${doctor.degree}" 
class="form-control">

</div>





<div class="mb-3">

<label>Specialisation</label>

<input type="text" 
name="specialisation" 
value="${doctor.specialisation}" 
class="form-control">

</div>





<div class="mb-3">

<label>Experience</label>

<input type="text" 
name="experience" 
value="${doctor.experience}" 
class="form-control">

</div>





<div class="mb-3">

<label>Contact</label>

<input type="text" 
name="contact" 
value="${doctor.contact}" 
class="form-control">

</div>





<div class="mb-3">

<label>Time</label>

<input type="text" 
name="time" 
value="${doctor.time}" 
class="form-control">

</div>





<input type="submit" 
value="Update Doctor" 
class="btn btn-warning">





</form>



</div>



</body>
</html>