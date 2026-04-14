<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<title>Student List</title>

<script type="text/javascript">
    function deleteConfirm()
    {
    	    return confirm("Are you sure !! You want to delete it ?")
    }

</script>
<style>

body{
    font-family: Arial, sans-serif;
    margin:0;
    background:#f4f6f9;
}

/* Navbar */

.navbar{
    background:#2c3e50;
    padding:15px;
    display:flex;
    justify-content:center;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin:0 25px;
    font-size:18px;
    font-weight:bold;
}

.navbar a:hover{
    color:#00d9ff;
}

/* Heading */

h2{
    text-align:center;
    margin-top:30px;
    color:#333;
}

/* Table Scroll Container */

.table-container{
    width:95%;
    margin:30px auto;
    overflow-x:auto;
}

/* Table */

table{
    width:150px;   /* fixed width so scroll appears */
    border-collapse:collapse;
    background:white;
    box-shadow:0px 0px 10px rgba(0,0,0,0.1);
}

th{
    background:#34495e;
    color:white;
    padding:10px;
}

td{
    padding:10px;
    text-align:center;
}

tr:nth-child(even){
    background:#f2f2f2;
}

tr:hover{
    background:#e6f7ff;
}

/* Action Buttons */

.action-buttons{
    display:flex;
    justify-content:center;
    gap:10px;
}

.update{
    color:white;
    text-decoration:none;
    background-color:green;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
}

.delete{
    color:white;
    text-decoration:none;
    background-color:red;
    padding:8px 15px;
    border-radius:5px;
    font-weight:bold;
}

</style>

</head>

<body>

<!-- Navbar -->

<div class="navbar">
    <a href="/home">Home</a>
    <a href="/enrollment-form">Student Enroll</a>
    <a href="/student-list">Student List</a>
    <a href="/about">About</a>
</div>

<h2>Student List</h2>

<div class="table-container">

<table border="1">

<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Email</th>
    <th>Qualification</th>
    <th>Course</th>
    <th>Gender</th>
    <th>Timings</th>
    <th>Address</th>
    <th>CourseDuration</th>
    <th>MobileNO</th>
    <th>Action</th>
</tr>

<c:forEach var="student" items="${students}">

<tr>

<td>${student.id}</td>
<td>${student.name}</td>
<td>${student.email}</td>
<td>${student.qualification}</td>
<td>${student.course}</td>
<td>${student.gender}</td>
<td>${student.timings}</td>
<td>${student.address}</td>
<td>${student.courseDuration}</td>
<td>${student.mobileNO}</td>

<td class="action-buttons">
<a href="edit?id=${student.id}" class="update">Update</a>
<a href="delete?id=${student.id}" class="delete" onclick="return deleteConfirm()">Delete</a>
</td>

</tr>

</c:forEach>

<tr>
<c:if test="${students==null or students.isEmpty()}">
<td style ="text-align:center" colspan="11"> No student Found </td>
</c:if>
</tr>

</table>

</div>

</body>
</html>