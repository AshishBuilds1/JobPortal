<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<!-- Responsive viewport -->
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Admin Dashboard</title>
<link rel="stylesheet" href="../css/style.css">

</head>
<body>

<!-- NAVBAR -->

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

<%
int totalUsers = 0;
int totalCompanies = 0;
int totalJobs = 0;
int totalApplications = 0;

try{

Connection conn =
DBConnect.getConn();

// TOTAL USERS
PreparedStatement ps1 =
conn.prepareStatement(
"select count(*) from users"
);
ResultSet rs1 = ps1.executeQuery();
if(rs1.next()){
    totalUsers = rs1.getInt(1);
}

// TOTAL COMPANIES
PreparedStatement ps2 =
conn.prepareStatement(
"select count(*) from company"
);
ResultSet rs2 = ps2.executeQuery();
if(rs2.next()){
    totalCompanies = rs2.getInt(1);
}

// TOTAL JOBS
PreparedStatement ps3 =
conn.prepareStatement(
"select count(*) from jobs"
);
ResultSet rs3 = ps3.executeQuery();
if(rs3.next()){
    totalJobs = rs3.getInt(1);
}

// TOTAL APPLICATIONS
PreparedStatement ps4 =
conn.prepareStatement(
"select count(*) from applications"
);
ResultSet rs4 = ps4.executeQuery();
if(rs4.next()){
    totalApplications = rs4.getInt(1);
}

}catch(Exception e){
e.printStackTrace();
}
%>

<div class="dashboard">

<h1>Admin Dashboard</h1>

<!-- STATS CARDS -->

<div style="
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:24px;
margin-bottom:50px;
">

<!-- CARD 1 - USERS -->

<div style="
background:linear-gradient(135deg,#0044cc,#0099ff);
border-radius:20px;
padding:30px 40px;
min-width:200px;
text-align:center;
color:white;
box-shadow:0 8px 25px rgba(0,100,255,0.4);
transition:transform 0.3s;
"
onmouseover="this.style.transform='translateY(-6px)'"
onmouseout="this.style.transform='translateY(0)'">

<div style="font-size:46px;margin-bottom:8px;">
&#128100;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalUsers %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Total Users
</div>

<a href="view_users.jsp" style="
display:inline-block;
margin-top:14px;
padding:7px 20px;
background:rgba(255,255,255,0.2);
color:white;
border-radius:8px;
text-decoration:none;
font-size:13px;
font-weight:600;
transition:0.3s;
"
onmouseover="this.style.background='rgba(255,255,255,0.35)'"
onmouseout="this.style.background='rgba(255,255,255,0.2)'">
View All
</a>

</div>

<!-- CARD 2 - COMPANIES -->

<div style="
background:linear-gradient(135deg,#6f00cc,#aa44ff);
border-radius:20px;
padding:30px 40px;
min-width:200px;
text-align:center;
color:white;
box-shadow:0 8px 25px rgba(150,0,255,0.4);
transition:transform 0.3s;
"
onmouseover="this.style.transform='translateY(-6px)'"
onmouseout="this.style.transform='translateY(0)'">

<div style="font-size:46px;margin-bottom:8px;">
&#127970;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalCompanies %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Total Companies
</div>

<a href="view_companies.jsp" style="
display:inline-block;
margin-top:14px;
padding:7px 20px;
background:rgba(255,255,255,0.2);
color:white;
border-radius:8px;
text-decoration:none;
font-size:13px;
font-weight:600;
transition:0.3s;
"
onmouseover="this.style.background='rgba(255,255,255,0.35)'"
onmouseout="this.style.background='rgba(255,255,255,0.2)'">
View All
</a>

</div>

<!-- CARD 3 - JOBS -->

<div style="
background:linear-gradient(135deg,#0f6840,#1db954);
border-radius:20px;
padding:30px 40px;
min-width:200px;
text-align:center;
color:white;
box-shadow:0 8px 25px rgba(0,180,80,0.4);
transition:transform 0.3s;
"
onmouseover="this.style.transform='translateY(-6px)'"
onmouseout="this.style.transform='translateY(0)'">

<div style="font-size:46px;margin-bottom:8px;">
&#128188;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalJobs %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Total Jobs
</div>

<a href="view_all_jobs.jsp" style="
display:inline-block;
margin-top:14px;
padding:7px 20px;
background:rgba(255,255,255,0.2);
color:white;
border-radius:8px;
text-decoration:none;
font-size:13px;
font-weight:600;
transition:0.3s;
"
onmouseover="this.style.background='rgba(255,255,255,0.35)'"
onmouseout="this.style.background='rgba(255,255,255,0.2)'">
View All
</a>

</div>

<!-- CARD 4 - APPLICATIONS -->

<div style="
background:linear-gradient(135deg,#cc6600,#ff9900);
border-radius:20px;
padding:30px 40px;
min-width:200px;
text-align:center;
color:white;
box-shadow:0 8px 25px rgba(255,150,0,0.4);
transition:transform 0.3s;
"
onmouseover="this.style.transform='translateY(-6px)'"
onmouseout="this.style.transform='translateY(0)'">

<div style="font-size:46px;margin-bottom:8px;">
&#128203;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalApplications %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Total Applications
</div>

<a href="#" style="
display:inline-block;
margin-top:14px;
padding:7px 20px;
background:rgba(255,255,255,0.2);
color:white;
border-radius:8px;
text-decoration:none;
font-size:13px;
font-weight:600;
">
View All
</a>

</div>

</div>

<!-- QUICK ACTIONS -->

<h2 style="
color:#00bfff;
text-align:center;
font-size:26px;
margin-bottom:25px;
">
Quick Actions
</h2>

<div style="
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:20px;
">

<div class="card"
style="width:260px;text-align:center;">
<div style="font-size:38px;margin-bottom:12px;">
&#128100;
</div>
<h3>Manage Users</h3>
<p>View and delete registered users.</p>
<a href="view_users.jsp"
class="action-btn">
View Users
</a>
</div>

<div class="card"
style="width:260px;text-align:center;">
<div style="font-size:38px;margin-bottom:12px;">
&#127970;
</div>
<h3>Manage Companies</h3>
<p>View and delete registered companies.</p>
<a href="view_companies.jsp"
class="action-btn">
View Companies
</a>
</div>

<div class="card"
style="width:260px;text-align:center;">
<div style="font-size:38px;margin-bottom:12px;">
&#128188;
</div>
<h3>Manage Jobs</h3>
<p>View all jobs posted by companies.</p>
<a href="view_all_jobs.jsp"
class="action-btn">
View Jobs
</a>
</div>

</div>

</div>

</body>
</html>