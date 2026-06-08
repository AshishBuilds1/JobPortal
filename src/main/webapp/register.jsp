<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<!-- Responsive viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">

<title>User Register</title>

<link rel="stylesheet"
href="css/style.css">

</head>

<body>

<div class="navbar">

<div class="logo">
Job Portal
</div>

<div class="nav-links">

<a href="index.jsp">Home</a>

<a href="login.jsp">Login</a>

</div>

</div>

<div class="form-container">

<h2>User Registration</h2>

<form action="register"
method="post">

<input type="text"
name="name"
placeholder="Enter Name"
class="input-box">

<input type="email"
name="email"
placeholder="Enter Email"
class="input-box">

<input type="password"
name="password"
placeholder="Enter Password"
class="input-box">

<input type="text"
name="qualification"
placeholder="Qualification"
class="input-box">

<input type="text"
name="skills"
placeholder="Skills"
class="input-box">

<button type="submit"
class="submit-btn">

Register

</button>

</form>

</div>

</body>
</html>