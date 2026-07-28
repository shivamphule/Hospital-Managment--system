<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Delete Patient</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;

    background:
    linear-gradient(135deg,#ffebee,#ffffff);

    font-family:'Segoe UI',sans-serif;

    display:flex;

    justify-content:center;

    align-items:center;

}




/* Container */

.container{

    max-width:600px;

}





/* Heading */


h2{

    font-size:45px;

    font-weight:900;

    text-transform:uppercase;

    letter-spacing:4px;

    color:#dc3545;

    text-align:center;

    margin-bottom:40px;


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


    animation:show 0.8s ease;


}





/* Label */


label{


    font-size:18px;

    font-weight:700;

    color:#333;

    margin-bottom:10px;


}





/* Input */


.form-control{


    height:60px;

    border-radius:15px;

    border:2px solid #ddd;

    font-size:18px;

    padding-left:20px;


    transition:0.3s;


}





.form-control:focus{


    border-color:#dc3545;


    box-shadow:

    0 0 15px rgba(220,53,69,0.35);


}





/* Delete Button */


.btn-danger{


    width:100%;

    height:60px;


    border:none;

    border-radius:35px;


    background:

    linear-gradient(45deg,#dc3545,#ff6b6b);


    font-size:20px;

    font-weight:800;


    transition:0.3s;


}





.btn-danger:hover{


    transform:scale(1.06);


    box-shadow:

    0 12px 25px rgba(220,53,69,0.45);


}






/* Warning Effect */


form:before{


    content:"⚠️ Delete Action";


    display:block;

    text-align:center;

    font-size:22px;

    font-weight:bold;

    color:#dc3545;

    margin-bottom:25px;


}





/* Animation */


@keyframes show{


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

🗑️ Delete Patient

</h2>





<form action="deletePatient" method="post">



<div class="mb-4">


<label>
Enter Patient ID
</label>



<input type="number"
name="id"
class="form-control"
placeholder="Enter Patient ID">


</div>




<input type="submit"
value="Delete Patient"
class="btn btn-danger">





</form>



</div>



</body>
</html>