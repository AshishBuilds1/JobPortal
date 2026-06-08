<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<!-- Responsive viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Login</title>
<link rel="stylesheet" href="../css/style.css">
</head>
<body>

<div class="navbar">

<div class="logo">
Job Portal
</div>

<div class="nav-links">
<a href="../index.jsp">Home</a>
<a href="admin_login.jsp">Admin</a>
<a href="../company/company_login.jsp">Company</a>
<a href="../login.jsp">User</a>
</div>

</div>

<div class="form-container">

<h2>Admin Login</h2>

<%
String errorMsg =
(String)session.getAttribute("errorMsg");

if(errorMsg != null){
%>
<p style="
color:white;
background:#dc3545;
padding:10px;
border-radius:8px;
text-align:center;
font-size:16px;
margin-bottom:15px;
">
<%= errorMsg %>
</p>
<%
session.removeAttribute("errorMsg");
}
%>

<form action="../adminLogin" method="post">

<input type="text"
name="username"
class="input-box"
placeholder="Enter Username"
required>

<input type="password"
name="password"
class="input-box"
placeholder="Enter Password"
required>

<button type="submit"
class="submit-btn">
Login
</button>

</form>

</div>

</body>
</html>