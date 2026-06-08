```jsp
<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">

<title>View Jobs</title>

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

<div class="dashboard">

<h1>All Jobs</h1>

<table>

<tr>

<th>ID</th>
<th>Title</th>
<th>Description</th>
<th>Location</th>
<th>Salary</th>
<th>Skills</th>
<th>Action</th>

</tr>

<%

try{

Connection con =
DBConnect.getConn();

PreparedStatement ps =
con.prepareStatement(
"select * from jobs");

ResultSet rs =
ps.executeQuery();

while(rs.next()){

%>

<tr>

<td><%=rs.getInt("id")%></td>

<td><%=rs.getString("title")%></td>

<td><%=rs.getString("description")%></td>

<td><%=rs.getString("location")%></td>

<td><%=rs.getString("salary")%></td>

<td><%=rs.getString("skills")%></td>

<td>

<a href="edit_job.jsp?id=<%=rs.getInt("id")%>"
class="action-btn">
Edit
</a>

<a href="../deleteJob?id=<%=rs.getInt("id")%>"
class="action-btn">
Delete
</a>

</td>

</tr>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</table>

</div>

</body>
</html>
```
