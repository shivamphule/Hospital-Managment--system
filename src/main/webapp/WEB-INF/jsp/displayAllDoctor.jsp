<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Doctor Details</title>


<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">



<style>


body{

    min-height:100vh;
    background:
    linear-gradient(135deg,#e3f2fd,#ffffff);

    font-family:'Segoe UI',sans-serif;

}



/* Main Container */


.container{

    margin-top:60px;

}





/* Heading */


h2{

    text-align:center;
    font-size:42px;
    font-weight:900;

    text-transform:uppercase;
    letter-spacing:4px;

    color:#0062E6;

    margin-bottom:40px;

    text-shadow:
    2px 3px 8px rgba(0,0,0,0.2);

}






/* Table Card */


.table{

    background:white;

    border-radius:20px;

    overflow:hidden;

    box-shadow:
    0 15px 40px rgba(0,0,0,0.20);

    animation:show 0.8s ease;

}





/* Table Header */


.table th{


    background:
    linear-gradient(45deg,#0062E6,#33AEFF);

    color:white;

    font-size:16px;

    text-align:center;

    padding:18px;

    border:none;

}






/* Table Data */


.table td{


    text-align:center;

    padding:16px;

    font-size:15px;

    font-weight:500;

    vertical-align:middle;

}





/* Row Hover */


.table tbody tr{


    transition:0.3s;

}



.table tbody tr:hover{


    background:#e3f2fd;

    transform:scale(1.01);

    box-shadow:
    0 5px 15px rgba(0,0,0,0.15);

}







/* Border Remove */


.table-bordered>:not(caption)>*>*{

    border-color:#dee2e6;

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

👨‍⚕️ Doctor Details

</h2>





<table class="table table-bordered">



<tr>

<th>ID</th>

<th>Name</th>

<th>Degree</th>

<th>Specialisation</th>

<th>Experience</th>

<th>Contact</th>

<th>Time</th>

</tr>





<c:forEach var="d" items="${doctorList}">


<tr>


<td>${d.id}</td>

<td>${d.name}</td>

<td>${d.degree}</td>

<td>${d.specialisation}</td>

<td>${d.experience}</td>

<td>${d.contact}</td>

<td>${d.time}</td>



</tr>



</c:forEach>



</table>



</div>



</body>
</html>