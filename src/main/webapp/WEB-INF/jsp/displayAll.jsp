<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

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
    linear-gradient(135deg,#dff6ff,#ffffff);

    font-family:'Segoe UI',sans-serif;

}




/* Main Container */

.container{

    margin-top:70px;

}





/* Page Heading */

h2{

    font-size:45px;
    font-weight:900;

    text-align:center;

    text-transform:uppercase;

    letter-spacing:4px;

    color:#0062E6;

    margin-bottom:45px;

    text-shadow:
    0px 5px 10px rgba(0,0,0,0.2);

}







/* Table Design */


.table{

    background:white;

    border-radius:25px;

    overflow:hidden;

    border:none;

    box-shadow:

    0px 15px 40px rgba(0,0,0,0.25);

    animation:slide 0.8s ease;

}






/* Table Header */


.table th{

    background:

    linear-gradient(45deg,#0062E6,#00c6ff);

    color:white;

    font-size:18px;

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







/* Row Hover Effect */


.table tbody tr{

    transition:0.4s;

}



.table tbody tr:hover{


    background:#e3f2fd;

    transform:scale(1.02);

    box-shadow:

    0 8px 20px rgba(0,0,0,0.15);


}







/* Rounded Table */


.table-bordered>:not(caption)>*>*{

    border-color:#dee2e6;

}






/* Animation */


@keyframes slide{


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

👨‍⚕️ Doctor Details

</h2>





<table class="table table-bordered">



<tr>

<th>ID</th>

<th>Name</th>

<th>Specialization</th>

<th>Contact</th>

</tr>





<c:forEach var="d" items="${doctorList}">


<tr>


<td>${d.id}</td>

<td>${d.name}</td>

<td>${d.specialization}</td>

<td>${d.contact}</td>


</tr>


</c:forEach>



</table>



</div>



</body>
</html>