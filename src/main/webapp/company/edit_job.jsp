```jsp
<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>Edit Job</title>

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

<%

int id =
Integer.parseInt(request.getParameter("id"));

Connection con = DBConnect.getConn();

PreparedStatement ps =
con.prepareStatement(
"select * from jobs where id=?");

ps.setInt(1,id);

ResultSet rs = ps.executeQuery();

if(rs.next()){

%>

<div class="form-container">

<h2>Edit Job</h2>

<form action="../updateJob" method="post">

<input type="hidden"
name="id"
value="<%=rs.getInt("id")%>">

<input type="text"
name="title"
class="input-box"
value="<%=rs.getString("title")%>"
required>

<textarea
name="description"
class="input-box"
required><%=rs.getString("description")%></textarea>

<input type="text"
name="location"
class="input-box"
value="<%=rs.getString("location")%>"
required>

<input type="text"
name="salary"
class="input-box"
value="<%=rs.getString("salary")%>"
required>

<input type="text"
name="skills"
class="input-box"
value="<%=rs.getString("skills")%>"
required>

<button type="submit"
class="submit-btn">
Update Job
</button>

</form>

</div>

<%
}
%>

</body>
</html>
```
