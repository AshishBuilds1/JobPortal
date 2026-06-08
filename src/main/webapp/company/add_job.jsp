```jsp
<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Add Job</title>

<link rel="stylesheet" href="../css/style.css">

</head>

<body>

<div class="navbar">

<div class="logo">
Company Panel
</div>

<div class="nav-links">

<a href="company_home.jsp">Home</a>

<a href="add_job.jsp">Add Job</a>

<a href="view_jobs.jsp">View Jobs</a>

<a href="view_applications.jsp">Applications</a>

<a href="../logout">Logout</a>

</div>

</div>

<div class="form-container">

<h2>Add Job</h2>

<form action="../addJob" method="post">

<input type="text"
name="title"
class="input-box"
placeholder="Job Title"
required>

<textarea
name="description"
class="input-box"
placeholder="Job Description"
required></textarea>

<input type="text"
name="location"
class="input-box"
placeholder="Location"
required>

<input type="text"
name="salary"
class="input-box"
placeholder="Salary"
required>

<input type="text"
name="skills"
class="input-box"
placeholder="Required Skills"
required>

<button type="submit"
class="submit-btn">
Add Job
</button>

</form>

</div>

</body>
</html>
```
