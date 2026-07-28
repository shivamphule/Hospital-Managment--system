<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Patient Details All </title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;

    background:
    linear-gradient(135deg,#e8f5e9,#ffffff);

    font-family:'Segoe UI',sans-serif;

}




/* Container */


.container{

    margin-top:70px;

}





/* Heading */


h2{

    font-size:45px;

    font-weight:900;

    text-transform:uppercase;

    letter-spacing:4px;

    color:#11998e;

    text-align:center;

    margin-bottom:45px;


    text-shadow:
    0px 5px 12px rgba(0,0,0,0.2);

}





/* Table Main Card */


.table{


    background:white;

    border-radius:25px;

    overflow:hidden;

    border:none;


    box-shadow:

    0 20px 45px rgba(0,0,0,0.25);


    animation:showTable 0.8s ease;

}







/* Table Header */


.table th{


    background:

    linear-gradient(45deg,#11998e,#38ef7d);


    color:white;


    font-size:18px;

    font-weight:700;


    padding:20px;


    text-align:center;


    border:none;

}






/* Table Data */


.table td{


    padding:18px;

    text-align:center;


    font-size:17px;


    font-weight:500;


    color:#333;


    vertical-align:middle;


}







/* Row Animation */


.table tbody tr{


    transition:0.4s;


}





.table tbody tr:hover{


    background:#e8f5e9;


    transform:scale(1.02);


    box-shadow:

    0 8px 20px rgba(0,0,0,0.18);


}






/* Border Style */


.table-bordered>:not(caption)>*>*{

    border-color:#d8e8dd;

}







/* Patient Highlight */


td:nth-child(1){

    font-weight:bold;

    color:#11998e;

}





/* Animation */


@keyframes showTable{


from{

    opacity:0;

    transform:translateY(60px);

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

🧑‍⚕️ Patient Details

</h2>





<table class="table table-bordered">



<tr>

<th>ID</th>

<th>Name</th>

<th>Age</th>

<th>Contact</th>

<th>Weight</th>

<th>Gender</th>

</tr>





<c:forEach var="p" items="${patientList}">



<tr>


<td>${p.id}</td>

<td>${p.name}</td>

<td>${p.age}</td>

<td>${p.contact}</td>

<td>${p.weight}</td>

<td>${p.gender}</td>



</tr>



</c:forEach>




</table>




</div>




</body>
</html>