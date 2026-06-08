<%@page import="java.sql.*"%>
<%@page import="com.db.DBConnect"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>My Applications</title>
<link rel="stylesheet" href="../css/style.css">

</head>
<body>

<!-- NAVBAR -->

<div class="navbar">
<div class="logo">Job Portal</div>
<div class="nav-links">
<a href="../index.jsp">Home</a>
<a href="#">Welcome <%= session.getAttribute("user") %></a>
<a href="home.jsp">Available Jobs</a>
<a href="../logout">Logout</a>
</div>
</div>

<!-- DASHBOARD -->

<div class="dashboard">

<h1>My Applications</h1>

<%
String userEmail =
(String)session.getAttribute("email");

if(userEmail != null){

try{

Connection conn =
DBConnect.getConn();

PreparedStatement ps =
conn.prepareStatement(
"select applications.*, jobs.title as job_title, " +
"company.company_name " +
"from applications " +
"inner join jobs on applications.job_id = jobs.id " +
"inner join company on jobs.company_id = company.id " +
"where applications.user_email=?"
);

ps.setString(1, userEmail);

ResultSet rs = ps.executeQuery();

boolean hasApp = false;

%>

<table>

<tr>
<th>#</th>
<th>Job Title</th>
<th>Company</th>
<th>Status</th>
<th>Interview Message</th>
</tr>

<%

int count = 1;

while(rs.next()){

hasApp = true;

String status =
rs.getString("status");

String statusBg;

if(status.equals("Shortlisted")){
    statusBg = "#198754";
}else if(status.equals("Rejected")){
    statusBg = "#dc3545";
}else{
    statusBg = "#ffc107";
}

String intMsg =
rs.getString("interview_msg");

%>

<tr>

<td><%= count++ %></td>

<td><%= rs.getString("job_title") %></td>

<td><%= rs.getString("company_name") %></td>

<td>
<span style="
background:<%= statusBg %>;
color:white;
padding:5px 14px;
border-radius:6px;
font-size:14px;
font-weight:600;
">
<%= status %>
</span>
</td>

<td>
<%
if(intMsg != null && !intMsg.equals("")){
%>
<span style="
color:#198754;
font-weight:700;
font-size:15px;
">
&#127881; <%= intMsg %>
</span>
<%
}else{
%>
<span style="color:#888;">
Awaiting Response
</span>
<%
}
%>
</td>

</tr>

<%
}

if(!hasApp){
%>

<tr>
<td colspan="5"
style="
text-align:center;
color:#888;
padding:25px;
font-size:16px;
">
You have not applied to any job yet.
</td>
</tr>

<%
}

}catch(Exception e){
e.printStackTrace();
}

}
%>

</table>

</div>

</body>
</html>