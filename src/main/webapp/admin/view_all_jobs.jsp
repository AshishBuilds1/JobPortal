<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>All Jobs</title>
<link rel="stylesheet" href="../css/style.css">

</head>
<body>

<div class="navbar">
<div class="logo">Admin Panel</div>
<div class="nav-links">
<a href="admin_home.jsp">Dashboard</a>
<a href="view_users.jsp">Users</a>
<a href="view_companies.jsp">Companies</a>
<a href="view_all_jobs.jsp">Jobs</a>
<a href="../logout">Logout</a>
</div>
</div>

<div class="dashboard">

<h1>All Jobs</h1>

<table>

<tr>
<th>#</th>
<th>Title</th>
<th>Company</th>
<th>Skills</th>
<th>Location</th>
<th>Salary</th>
<th>Action</th>
</tr>

<%
try{

Connection conn =
DBConnect.getConn();

PreparedStatement ps =
conn.prepareStatement(
"select jobs.*, company.company_name " +
"from jobs " +
"inner join company " +
"on jobs.company_id = company.id"
);

ResultSet rs = ps.executeQuery();

int count = 1;

while(rs.next()){
%>

<tr>

<td><%= count++ %></td>

<td><%= rs.getString("title") %></td>

<td><%= rs.getString("company_name") %></td>

<td><%= rs.getString("skills") %></td>

<td><%= rs.getString("location") %></td>

<td>&#8377; <%= rs.getString("salary") %></td>

<td>
<a href="../deleteJob?id=<%= rs.getInt("id") %>"
class="action-btn"
style="
background:linear-gradient(
45deg,#dc3545,#a71d2a);
font-size:13px;
padding:7px 18px;
"
onclick="return confirm(
'Are you sure you want to delete this job?'
)">
Delete
</a>
</td>

</tr>

<%
}

}catch(Exception e){
e.printStackTrace();
}
%>

</table>

</div>

</body>
</html>