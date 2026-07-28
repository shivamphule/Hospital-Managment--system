<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Doctor Update</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;
    background:linear-gradient(135deg,#e3f2fd,#ffffff);
    font-family:'Segoe UI',sans-serif;
    display:flex;
    align-items:center;
    justify-content:center;

}




/* Main Container */

.container{

    max-width:600px;

}





/* Heading */


h2{

    color:#0062E6;
    font-weight:800;
    text-transform:uppercase;
    letter-spacing:3px;
    margin-bottom:35px;

}




/* Form Card */


form{

    background:rgba(255,255,255,0.95);
    padding:40px;
    border-radius:25px;
    box-shadow:
    0 15px 35px rgba(0,0,0,0.18);

    animation:fade 0.7s ease;

}




/* Label */


label{

    font-size:17px;
    font-weight:700;
    color:#333;
    margin-bottom:10px;

}





/* Input */


.form-control{

    height:55px;
    border-radius:15px;
    border:2px solid #ddd;
    font-size:17px;
    padding-left:20px;
    transition:0.3s;

}



.form-control:focus{

    border-color:#0062E6;
    box-shadow:0 0 15px rgba(0,98,230,0.3);

}




/* Search Button */


.btn-primary{

    width:100%;
    height:55px;
    border-radius:30px;
    border:none;

    background:
    linear-gradient(45deg,#0062E6,#33AEFF);

    font-size:18px;
    font-weight:700;

    transition:0.3s;

}




.btn-primary:hover{

    transform:scale(1.05);

    box-shadow:
    0 8px 20px rgba(0,98,230,0.4);

}





/* Animation */


@keyframes fade{


from{

    opacity:0;
    transform:translateY(40px);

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

✏️ Doctor Update

</h2>



<form action="searchDoctor" method="post">



<div class="mb-4">


<label>
Enter Doctor ID
</label>


<input type="number"
name="id"
class="form-control"
placeholder="Enter Doctor ID">


</div>



<input type="submit"
value="Search Doctor"
class="btn btn-primary">



</form>



</div>



</body>
</html>