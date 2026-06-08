<%@ page import="java.sql.*" %>
<%@ page import="com.db.DBConnect" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Applications</title>
<link rel="stylesheet" href="../css/style.css">
</head>
<body>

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

<div class="dashboard">

<h1>Applications</h1>

<%
String successMsg =
(String)session.getAttribute("companyMsg");

if(successMsg != null){
%>
<p style="
color:white;
background:#198754;
padding:10px;
border-radius:8px;
text-align:center;
font-size:16px;
width:50%;
margin:15px auto;
">
<%= successMsg %>
</p>
<%
session.removeAttribute("companyMsg");
}
%>

<table>

<tr>
<th>ID</th>
<th>Email</th>
<th>Job Title</th>
<th>Resume</th>
<th>Status</th>
<th>Send Interview Call</th>
</tr>

<%
try{

Connection con = DBConnect.getConn();

PreparedStatement ps =
con.prepareStatement(
"select applications.*, jobs.title as job_title " +
"from applications " +
"inner join jobs on applications.job_id = jobs.id"
);

ResultSet rs = ps.executeQuery();

while(rs.next()){

String status = rs.getString("status");
String statusColor =
"Shortlisted".equals(status)
? "#198754" : "#6c757d";

%>

<tr>

<td><%= rs.getInt("id") %></td>

<td><%= rs.getString("user_email") %></td>

<td><%= rs.getString("job_title") %></td>

<td>
<%
String resume = rs.getString("resume");
if(resume != null && !resume.equals("")){
%>
<a href="../resumes/<%= resume %>"
target="_blank"
class="action-btn"
style="padding:6px 14px;font-size:13px;">
View Resume
</a>
<%
}else{
out.println("Not Uploaded");
}
%>
</td>

<td>
<span style="
color:white;
background:<%= statusColor %>;
padding:5px 12px;
border-radius:6px;
font-size:14px;
">
<%= status %>
</span>
</td>

<td>
<form action="../sendInterview" method="post">

<input type="hidden"
name="appId"
value="<%= rs.getInt("id") %>">

<input type="hidden"
name="userEmail"
value="<%= rs.getString("user_email") %>">

<input type="text"
name="interviewMsg"
placeholder="e.g. Interview on 5 June at 10AM"
style="
padding:8px;
border-radius:6px;
border:none;
font-size:14px;
width:260px;
margin-right:8px;
">

<button type="submit"
class="action-btn"
style="
border:none;
cursor:pointer;
padding:8px 16px;
font-size:13px;
background:linear-gradient(45deg,#198754,#0f6840);
">
Send
</button>

</form>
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