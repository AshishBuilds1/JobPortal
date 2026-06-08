<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>View Users</title>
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

<h1>All Users</h1>

<%
String msg =
(String)session.getAttribute("msg");
if(msg != null){
%>
<p style="
color:white;
background:#198754;
padding:10px;
border-radius:8px;
text-align:center;
width:40%;
margin:0 auto 20px auto;
">
<%= msg %>
</p>
<%
session.removeAttribute("msg");
}
%>

<table>

<tr>
<th>#</th>
<th>Name</th>
<th>Email</th>
<th>Qualification</th>
<th>Skills</th>
<th>Action</th>
</tr>

<%
try{

Connection con =
DBConnect.getConn();

PreparedStatement ps =
con.prepareStatement(
"select * from users"
);

ResultSet rs = ps.executeQuery();

int count = 1;

while(rs.next()){
%>

<tr>

<td><%= count++ %></td>

<td><%= rs.getString("name") %></td>

<td><%= rs.getString("email") %></td>

<td><%= rs.getString("qualification") %></td>

<td><%= rs.getString("skills") %></td>

<td>
<a href="../deleteUser?id=<%= rs.getInt("id") %>"
class="action-btn"
style="
background:linear-gradient(
45deg,#dc3545,#a71d2a);
font-size:13px;
padding:7px 18px;
"
onclick="return confirm(
'Are you sure you want to delete this user?'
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