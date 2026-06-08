<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<!-- Responsive viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>User Login</title>

<link rel="stylesheet" href="css/style.css">

</head>
<body>

<div class="navbar">
<div class="logo">Job Portal</div>
<div class="nav-links">
<a href="index.jsp">Home</a>
<a href="login.jsp">Login</a>
<a href="register.jsp">Register</a>
</div>
</div>

<div class="form-container">

<h2>User Login</h2>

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

<form action="login" method="post">

<input type="email"
name="email"
class="input-box"
placeholder="Email"
required>

<input type="password"
name="password"
class="input-box"
placeholder="Password"
required>

<button type="submit"
class="submit-btn">
Login
</button>

</form>

<p style="
color:white;
text-align:center;
margin-top:15px;
">
Don't have account?
<a href="register.jsp"
style="color:#00bfff;">
Register
</a>
</p>

</div>

</body>
</html>