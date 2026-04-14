<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<title>Student Enrollment Form</title>

<style>

body{
	font-family: Arial, sans-serif;
	background-color:#f2f2f2;
	margin:0;
}

/* Navbar */

.navbar{
	display:flex;
	justify-content:space-between;
	align-items:center;
	background:linear-gradient(90deg,#007BFF,#00c6ff);
	padding:14px 40px;
	box-shadow:0 4px 10px rgba(0,0,0,0.2);
}

.logo{
	color:white;
	font-size:22px;
	font-weight:bold;
}

.nav-links{
	list-style:none;
	display:flex;
	gap:25px;
	margin:0;
	padding:0;
}

.nav-links li{
	display:inline;
}

.nav-links a{
	text-decoration:none;
	color:white;
	font-size:16px;
	font-weight:500;
	padding:6px 12px;
	border-radius:5px;
	transition:0.3s;
}

.nav-links a:hover{
	background:white;
	color:#007BFF;
}

/* Form Container */

.container{
	width:420px;
	margin:50px auto;
	background:white;
	padding:25px;
	border-radius:10px;
	box-shadow:0px 10px 10px rgba(0,0,0,0.3);
}

h2{
	text-align:center;
	margin-bottom:20px;
	color:#333;
}

table{
	width:100%;
}

td{
	padding:8px;
}

input[type=text],
select{
	width:100%;
	padding:7px;
	border:1px solid #ccc;
	border-radius:5px;
}

input[type=submit]{
	width:100%;
	padding:10px;
	background-color:#007BFF;
	color:white;
	border:none;
	border-radius:5px;
	font-size:16px;
	cursor:pointer;
}

input[type=submit]:hover{
	background-color:#0056b3;
}

.radio-group,
.checkbox-group{
	display:flex;
	gap:10px;
}

</style>

</head>

<body>

<!-- Navbar -->

<nav class="navbar">
	<div class="logo">Student Portal</div>

	<ul class="nav-links">
		<li><a href="/home">Home</a></li>
		<li><a href="/enrollment-form">Student Enroll</a></li>
		<li><a href="/student-list">Student List</a></li>
		<li><a href="/about">About</a></li>
	</ul>
</nav>


<div class="container">

<h3 style="color:green; font-weight: bold; text-align:center"> ${msg}</h3>

<h2> Edit Student Form</h2>

<form:form action="update" modelAttribute="student" method="post">
<table>

<tr>
<td>ID :</td>
<td><form:input path="id"/></td>
</tr>
 
<tr>
<td>Name :</td>
<td><form:input path="name"/></td>
</tr>

<tr>
<td>Email :</td>
<td><form:input path="email"/></td>
</tr>

<tr>
<td>Qualification :</td>
<td>
<form:select path="qualification">
<form:option value="BCA">BCA</form:option>
<form:option value="BCS">BCS</form:option>
<form:option value="MCA">MCA</form:option>
<form:option value="MCS">MCS</form:option>
<form:option value="BTECH">BTECH</form:option>
<form:option value="BSC">BSC</form:option>
<form:option value="BE">BE</form:option>
<form:option value="CS">CS</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Gender :</td>
<td class="radio-group">
<form:radiobutton path="gender" value="Male"/> Male
<form:radiobutton path="gender" value="Female"/> Female
</td>
</tr>

<tr>
<td>Course :</td>
<td>
<form:select path="course">
<form:option value="Full stack java">Full stack java</form:option>
<form:option value="Full stack python">Full stack python</form:option>
<form:option value="Core Java">Core Java</form:option>
<form:option value="Spring and Springboot">Spring and Springboot</form:option>
<form:option value="Core python">Core python</form:option>
<form:option value="Data Analyst">Data Analyst</form:option>
<form:option value="Web Development">Web Development</form:option>
<form:option value="Data Science">Data Science</form:option>
</form:select>
</td>
</tr>

<tr>
<td>Timing :</td>
<td class="checkbox-group">
<form:checkbox path="timings" value="Morning"/> Morning
<form:checkbox path="timings" value="Afternoon"/> Afternoon
<form:checkbox path="timings" value="Evening"/> Evening
</td>
</tr>

<tr>
<td>Address :</td>
<td><form:input path="address"/></td>
</tr>

<tr>
<td>Mobile No :</td>
<td><form:input path="mobileNO"/></td>
</tr>

<tr>
<td colspan="2">
<input type="submit" value="Update Student">
</td>
</tr>

</table>

</form:form>

</div>

</body>
</html>