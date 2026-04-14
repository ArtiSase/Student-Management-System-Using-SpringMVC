<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>

body{
    margin:0;
    font-family: Arial, Helvetica, sans-serif;
    background-color:#f4f6f9;
}

/* Navbar */
.navbar{
    background:#2c3e50;
    padding:15px;
}

.navbar a{
    color:white;
    text-decoration:none;
    margin:15px;
    font-size:18px;
    font-weight:bold;
}

.navbar a:hover{
    color:#f1c40f;
}

/* Home section */

.container{
    text-align:center;
    margin-top:100px;
}

.container h1{
    font-size:40px;
    color:#2c3e50;
}

.container p{
    font-size:18px;
    color:#555;
}

.btn{
    display:inline-block;
    margin:15px;
    padding:12px 25px;
    background:#3498db;
    color:white;
    text-decoration:none;
    border-radius:5px;
    font-size:16px;
}

.btn:hover{
    background:#2980b9;
}

.footer{
    position:fixed;
    bottom:0;
    width:100%;
    background:#2c3e50;
    color:white;
    text-align:center;
    padding:10px;
}

</style>

</head>
<body>

<!-- Navbar -->
<div class="navbar">
    <a href="/home">Home</a>
    <a href="/enrollment-form">Student Enroll</a>
    <a href="/student-list">Student List</a>
    <a href="about">About</a>
</div>

<!-- Home Content -->
<div class="container">

<h1>Welcome to Student Management System</h1>

<p>Manage student enrollment, records and details easily.</p>

<a href="/enrollment-form" class="btn">Enroll Student</a>
<a href="/student-list" class="btn">View Students</a>

</div>

<!-- Footer -->
<div class="footer">
© 2026 Student Management System
</div>

</body>
</html>