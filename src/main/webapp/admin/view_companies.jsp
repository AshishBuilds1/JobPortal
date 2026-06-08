<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<!-- Responsive viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>View Companies</title>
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

<h1>All Companies</h1>

<table>

<tr>
<th>#</th>
<th>Company Name</th>
<th>Email</th>
<th>Location</th>
<th>Action</th>
</tr>

<%
try{

Connection con =
DBConnect.getConn();

PreparedStatement ps =
con.prepareStatement(
"select * from company"
);

ResultSet rs = ps.executeQuery();

int count = 1;

while(rs.next()){
%>

<tr>

<td><%= count++ %></td>

<td><%= rs.getString("company_name") %></td>

<td><%= rs.getString("email") %></td>

<td><%= rs.getString("location") %></td>

<td>
<a href="../deleteCompany?id=<%= rs.getInt("id") %>"
class="action-btn"
style="
background:linear-gradient(
45deg,#dc3545,#a71d2a);
font-size:13px;
padding:7px 18px;
"
onclick="return confirm(
'Are you sure? Company ki saari jobs bhi delete ho jayengi!'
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