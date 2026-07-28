<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Update Patient</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;

    background:
    linear-gradient(135deg,#e8f5e9,#ffffff);

    font-family:'Segoe UI',sans-serif;

    display:flex;

    justify-content:center;

    align-items:center;

}



/* Container */

.container{

    max-width:700px;

}



/* Heading */


h2{

    font-size:42px;

    font-weight:900;

    text-transform:uppercase;

    letter-spacing:3px;

    color:#11998e;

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


    animation:open 0.8s ease;


}





/* Labels */


label{

    font-size:17px;

    font-weight:700;

    color:#333;

    margin-bottom:8px;

}





/* Input Box */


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




/* Readonly ID */

input[readonly]{

    background:#e8f5e9;

    font-weight:bold;

    color:#11998e;

}





/* Update Button */


.btn-warning{


    width:100%;

    height:55px;

    border:none;

    border-radius:30px;


    background:

    linear-gradient(45deg,#ffb300,#ffca28);


    color:white;

    font-size:19px;

    font-weight:800;


    transition:0.3s;


}





.btn-warning:hover{


    transform:scale(1.05);


    box-shadow:

    0 10px 25px rgba(255,179,0,0.4);


}






/* Animation */


@keyframes open{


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

✏️ Update Patient Details

</h2>





<form action="updatePatient" method="post">



<div class="mb-3">

<label>ID</label>

<input type="number" 
name="id"
value="${patient.id}"
class="form-control"
readonly>

</div>




<div class="mb-3">

<label>Name</label>

<input type="text"
name="name"
value="${patient.name}"
class="form-control">

</div>




<div class="mb-3">

<label>Age</label>

<input type="number"
name="age"
value="${patient.age}"
class="form-control">

</div>




<div class="mb-3">

<label>Contact</label>

<input type="text"
name="contact"
value="${patient.contact}"
class="form-control">

</div>




<div class="mb-3">

<label>Weight</label>

<input type="text"
name="weight"
value="${patient.weight}"
class="form-control">

</div>




<div class="mb-3">

<label>Gender</label>

<input type="text"
name="gender"
value="${patient.gender}"
class="form-control">

</div>




<input type="submit"
value="Update Patient"
class="btn btn-warning">



</form>



</div>



</body>
</html>