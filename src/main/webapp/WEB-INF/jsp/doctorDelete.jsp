<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Delete Doctor</title>

<link rel="stylesheet"
href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

</head>

<body>

<div class="container mt-5">

<h2 class="text-center">Delete Doctor</h2>


<form action="deleteDoctor" method="post">


<div class="mb-3">

<label>Enter Doctor ID</label>

<input type="number" 
name="id" 
class="form-control">

</div>


<input type="submit" 
value="Delete Doctor" 
class="btn btn-danger">


</form>


</div>

</body>
</html>