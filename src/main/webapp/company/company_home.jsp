<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>Company Dashboard</title>
<link rel="stylesheet" href="../css/style.css">

</head>
<body>

<!-- NAVBAR -->

<div class="navbar">
<div class="logo">Company Panel</div>
<div class="nav-links">
<a href="company_home.jsp">Home</a>
<a href="add_job.jsp">Add Job</a>
<a href="view_jobs.jsp">View Jobs</a>
<a href="view_applications.jsp">Applications</a>
<a href="../logout">Logout</a>
</div>
</div>

<%
int companyId = 0;
Object cidObj = session.getAttribute("cid");
if(cidObj != null){
    companyId = (Integer)cidObj;
}

String companyName =
(String)session.getAttribute("company");

// STATS VARIABLES
int totalJobs = 0;
int totalApplications = 0;
int totalShortlisted = 0;
int totalPending = 0;

try{

Connection conn =
DBConnect.getConn();

// TOTAL JOBS
PreparedStatement ps1 =
conn.prepareStatement(
"select count(*) from jobs " +
"where company_id=?"
);
ps1.setInt(1, companyId);
ResultSet rs1 = ps1.executeQuery();
if(rs1.next()){
    totalJobs = rs1.getInt(1);
}

// TOTAL APPLICATIONS
PreparedStatement ps2 =
conn.prepareStatement(
"select count(*) from applications " +
"inner join jobs on applications.job_id = jobs.id " +
"where jobs.company_id=?"
);
ps2.setInt(1, companyId);
ResultSet rs2 = ps2.executeQuery();
if(rs2.next()){
    totalApplications = rs2.getInt(1);
}

// TOTAL SHORTLISTED
PreparedStatement ps3 =
conn.prepareStatement(
"select count(*) from applications " +
"inner join jobs on applications.job_id = jobs.id " +
"where jobs.company_id=? " +
"and applications.status='Shortlisted'"
);
ps3.setInt(1, companyId);
ResultSet rs3 = ps3.executeQuery();
if(rs3.next()){
    totalShortlisted = rs3.getInt(1);
}

// TOTAL PENDING
PreparedStatement ps4 =
conn.prepareStatement(
"select count(*) from applications " +
"inner join jobs on applications.job_id = jobs.id " +
"where jobs.company_id=? " +
"and applications.status='Pending'"
);
ps4.setInt(1, companyId);
ResultSet rs4 = ps4.executeQuery();
if(rs4.next()){
    totalPending = rs4.getInt(1);
}

}catch(Exception e){
e.printStackTrace();
}
%>

<!-- WELCOME -->

<div class="dashboard">

<h1>
Welcome, <%= companyName %>
</h1>

<!-- STATS CARDS ROW -->

<div style="
display:flex;
flex-wrap:wrap;
justify-content:center;
gap:24px;
margin-bottom:40px;
">

<!-- CARD 1 - TOTAL JOBS -->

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
Total Jobs Posted
</div>

</div>

<!-- CARD 2 - TOTAL APPLICATIONS -->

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

</div>

<!-- CARD 3 - SHORTLISTED -->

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
&#9989;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalShortlisted %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Shortlisted
</div>

</div>

<!-- CARD 4 - PENDING -->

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
&#9203;
</div>

<div style="
font-size:52px;
font-weight:800;
line-height:1;
margin-bottom:8px;
">
<%= totalPending %>
</div>

<div style="
font-size:16px;
font-weight:600;
opacity:0.9;
letter-spacing:1px;
text-transform:uppercase;
">
Pending
</div>

</div>

</div>

<!-- QUICK LINKS -->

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

<div class="card" style="width:280px;text-align:center;">
<div style="font-size:40px;margin-bottom:12px;">&#43;</div>
<h3>Post New Job</h3>
<p>Add a new job opening for candidates.</p>
<a href="add_job.jsp" class="action-btn">
Add Job
</a>
</div>

<div class="card" style="width:280px;text-align:center;">
<div style="font-size:40px;margin-bottom:12px;">&#128203;</div>
<h3>View Applications</h3>
<p>Review resumes and shortlist candidates.</p>
<a href="view_applications.jsp" class="action-btn">
View Applications
</a>
</div>

<div class="card" style="width:280px;text-align:center;">
<div style="font-size:40px;margin-bottom:12px;">&#128188;</div>
<h3>Manage Jobs</h3>
<p>Edit or delete your posted jobs.</p>
<a href="view_jobs.jsp" class="action-btn">
View Jobs
</a>
</div>

</div>

</div>

</body>
</html>