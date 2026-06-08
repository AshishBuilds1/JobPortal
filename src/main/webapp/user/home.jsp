<%@page import="java.sql.*"%>
<%@page import="com.db.DBConnect"%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<title>User Home</title>
<link rel="stylesheet" href="../css/style.css">

</head>
<body>

<!-- NAVBAR -->

<div class="navbar">
<div class="logo">Job Portal</div>
<div class="nav-links">
<a href="../index.jsp">Home</a>
<a href="#">Welcome <%= session.getAttribute("user") %></a>
<a href="my_applications.jsp">My Applications</a>
<a href="../logout">Logout</a>
</div>
</div>

<!-- APPLY MESSAGE -->

<%
String msg =
(String)session.getAttribute("msg");

if(msg != null){

String msgColor;

if(msg.equals("Applied Successfully")){
    msgColor = "#198754";
}else if(msg.equals("Already Applied")){
    msgColor = "#ff9900";
}else{
    msgColor = "#dc3545";
}

%>

<h2 style="
color:white;
text-align:center;
margin-top:20px;
background:<%= msgColor %>;
width:40%;
margin-left:auto;
margin-right:auto;
padding:12px;
border-radius:8px;
">
<%= msg %>
</h2>

<%
session.removeAttribute("msg");
}
%>

<!-- INTERVIEW NOTIFICATIONS -->

<%
String userEmail =
(String)session.getAttribute("email");

if(userEmail != null){

try{

Connection connN =
DBConnect.getConn();

PreparedStatement psN =
connN.prepareStatement(
"select applications.*, " +
"jobs.title as job_title " +
"from applications " +
"inner join jobs " +
"on applications.job_id = jobs.id " +
"where applications.user_email=? " +
"and applications.status='Shortlisted'"
);

psN.setString(1, userEmail);
ResultSet rsN = psN.executeQuery();

while(rsN.next()){
%>

<div style="
background:linear-gradient(
45deg,#198754,#0f6840);
color:white;
width:50%;
margin:15px auto;
padding:16px 20px;
border-radius:12px;
text-align:center;
box-shadow:0 4px 15px rgba(0,0,0,0.3);
">
<h3 style="margin-bottom:8px;">
&#127881; Interview Call Received!
</h3>
<p style="font-size:16px;margin-bottom:6px;">
<b>Job :</b>
<%= rsN.getString("job_title") %>
</p>
<p style="font-size:16px;">
<b>Message :</b>
<%= rsN.getString("interview_msg") %>
</p>
</div>

<%
}

}catch(Exception e){
e.printStackTrace();
}
}
%>

<!-- SEARCH & FILTER -->

<div style="
width:85%;
margin:30px auto 10px auto;
background:rgba(255,255,255,0.07);
border:1px solid rgba(255,255,255,0.12);
border-radius:18px;
padding:25px 30px;
backdrop-filter:blur(15px);
">

<h3 style="
color:#00bfff;
margin-bottom:18px;
font-size:20px;
">
&#128269; Search & Filter Jobs
</h3>

<form method="get" action="home.jsp">

<div style="
display:flex;
flex-wrap:wrap;
gap:14px;
align-items:flex-end;
">

<div style="flex:2;min-width:180px;">
<label style="
color:#aaaaaa;
font-size:13px;
display:block;
margin-bottom:6px;
">Job Title</label>
<input type="text"
name="search"
value="<%= request.getParameter("search") != null ? request.getParameter("search") : "" %>"
placeholder="e.g. Java Developer"
style="
width:100%;
padding:11px 15px;
border-radius:10px;
border:1px solid rgba(255,255,255,0.15);
background:rgba(255,255,255,0.08);
color:white;
font-size:15px;
outline:none;
">
</div>

<div style="flex:2;min-width:160px;">
<label style="
color:#aaaaaa;
font-size:13px;
display:block;
margin-bottom:6px;
">Location</label>
<input type="text"
name="location"
value="<%= request.getParameter("location") != null ? request.getParameter("location") : "" %>"
placeholder="e.g. Indore"
style="
width:100%;
padding:11px 15px;
border-radius:10px;
border:1px solid rgba(255,255,255,0.15);
background:rgba(255,255,255,0.08);
color:white;
font-size:15px;
outline:none;
">
</div>

<div style="flex:1;min-width:130px;">
<label style="
color:#aaaaaa;
font-size:13px;
display:block;
margin-bottom:6px;
">Min Salary (LPA)</label>
<input type="number"
name="minSalary"
value="<%= request.getParameter("minSalary") != null ? request.getParameter("minSalary") : "" %>"
placeholder="e.g. 3"
min="0"
style="
width:100%;
padding:11px 15px;
border-radius:10px;
border:1px solid rgba(255,255,255,0.15);
background:rgba(255,255,255,0.08);
color:white;
font-size:15px;
outline:none;
">
</div>

<div style="flex:1;min-width:130px;">
<label style="
color:#aaaaaa;
font-size:13px;
display:block;
margin-bottom:6px;
">Max Salary (LPA)</label>
<input type="number"
name="maxSalary"
value="<%= request.getParameter("maxSalary") != null ? request.getParameter("maxSalary") : "" %>"
placeholder="e.g. 10"
min="0"
style="
width:100%;
padding:11px 15px;
border-radius:10px;
border:1px solid rgba(255,255,255,0.15);
background:rgba(255,255,255,0.08);
color:white;
font-size:15px;
outline:none;
">
</div>

<div style="
display:flex;
gap:10px;
align-items:center;
padding-top:4px;
">
<button type="submit"
class="action-btn"
style="
border:none;
cursor:pointer;
padding:11px 24px;
font-size:15px;
">
Search
</button>

<a href="home.jsp"
class="action-btn"
style="
background:linear-gradient(
45deg,#6c757d,#495057);
padding:11px 20px;
font-size:15px;
">
Reset
</a>
</div>

</div>

</form>

</div>

<!-- AVAILABLE JOBS -->

<div class="dashboard">

<h1>Available Jobs</h1>

<%

String searchTitle =
request.getParameter("search");

String searchLocation =
request.getParameter("location");

String minSalaryStr =
request.getParameter("minSalary");

String maxSalaryStr =
request.getParameter("maxSalary");

if(searchTitle == null) searchTitle = "";
if(searchLocation == null) searchLocation = "";
if(minSalaryStr == null) minSalaryStr = "";
if(maxSalaryStr == null) maxSalaryStr = "";

searchTitle = searchTitle.trim();
searchLocation = searchLocation.trim();

// PAGINATION
int jobsPerPage = 4;

int currentPage = 1;

String pageParam =
request.getParameter("page");

if(pageParam != null){
    try{
        currentPage =
        Integer.parseInt(pageParam);
    }catch(Exception ex){
        currentPage = 1;
    }
}

int offset =
(currentPage - 1) * jobsPerPage;

try{

Connection conn =
DBConnect.getConn();

String userSkills =
(String)session.getAttribute("skills");

if(userSkills == null){
    userSkills = "";
}

userSkills = userSkills.toLowerCase();
String[] skillArray =
userSkills.split(",");

// FETCH ALL MATCHING JOBS FIRST
// (for pagination count)

String sql =
"select jobs.*, company.company_name " +
"from jobs " +
"inner join company " +
"on jobs.company_id = company.id " +
"where 1=1";

if(!searchTitle.equals("")){
    sql += " and jobs.title like '%" +
    searchTitle + "%'";
}

if(!searchLocation.equals("")){
    sql += " and jobs.location like '%" +
    searchLocation + "%'";
}

PreparedStatement ps =
conn.prepareStatement(sql);

ResultSet rs = ps.executeQuery();

// COLLECT MATCHING JOBS IN LIST

java.util.List<java.util.Map<String,String>>
matchedJobs =
new java.util.ArrayList<>();

while(rs.next()){

    String jobSkills =
    rs.getString("skills");

    if(jobSkills == null) jobSkills = "";

    jobSkills = jobSkills.toLowerCase();

    boolean match = false;

    for(String s : skillArray){
        s = s.trim();
        if(!s.equals("") &&
        jobSkills.contains(s)){
            match = true;
            break;
        }
    }

    if(!match) continue;

    // SALARY FILTER
    String salaryStr =
    rs.getString("salary");

    if(!minSalaryStr.equals("") ||
    !maxSalaryStr.equals("")){
        try{
            String numOnly =
            salaryStr.replaceAll(
            "[^0-9.]","");
            double salary =
            Double.parseDouble(numOnly);
            if(!minSalaryStr.equals("")){
                double min =
                Double.parseDouble(minSalaryStr);
                if(salary < min) continue;
            }
            if(!maxSalaryStr.equals("")){
                double max =
                Double.parseDouble(maxSalaryStr);
                if(salary > max) continue;
            }
        }catch(Exception ex){}
    }

    java.util.Map<String,String> job =
    new java.util.HashMap<>();

    job.put("id",
    String.valueOf(rs.getInt("id")));

    job.put("title",
    rs.getString("title"));

    job.put("company_name",
    rs.getString("company_name"));

    job.put("location",
    rs.getString("location"));

    job.put("skills",
    rs.getString("skills"));

    job.put("salary",
    rs.getString("salary"));

    matchedJobs.add(job);

}

// TOTAL PAGES
int totalJobs = matchedJobs.size();

int totalPages =
(int)Math.ceil(
(double)totalJobs / jobsPerPage
);

// JOBS FOR CURRENT PAGE
int start = offset;
int end = Math.min(
offset + jobsPerPage,
totalJobs
);

// GET APPLIED JOBS OF THIS USER
java.util.Set<String> appliedJobIds =
new java.util.HashSet<>();

if(userEmail != null){
    PreparedStatement psApplied =
    conn.prepareStatement(
    "select job_id from applications " +
    "where user_email=?"
    );
    psApplied.setString(1, userEmail);
    ResultSet rsApplied =
    psApplied.executeQuery();
    while(rsApplied.next()){
        appliedJobIds.add(
        String.valueOf(
        rsApplied.getInt("job_id"))
        );
    }
}

if(totalJobs == 0){
%>

<h2 style="
color:white;
text-align:center;
margin-top:30px;
font-size:22px;
opacity:0.7;
">
No Jobs Found Matching Your Criteria
</h2>

<%
}else{

for(int i = start; i < end; i++){

java.util.Map<String,String> job =
matchedJobs.get(i);

String jobId =
job.get("id");

boolean alreadyApplied =
appliedJobIds.contains(jobId);

%>

<div class="card">

<h3><%= job.get("title") %></h3>

<p>
<b>Company :</b>
<%= job.get("company_name") %>
</p>

<p>
<b>Location :</b>
<%= job.get("location") %>
</p>

<p>
<b>Skills :</b>
<%= job.get("skills") %>
</p>

<p>
<b>Salary :</b>
&#8377; <%= job.get("salary") %>
</p>

<%
if(alreadyApplied){
%>

<div style="
display:inline-block;
margin-top:12px;
padding:10px 26px;
background:linear-gradient(
45deg,#ff9900,#cc6600);
color:white;
border-radius:10px;
font-weight:700;
font-size:14px;
">
&#10003; Already Applied
</div>

<%
}else{
%>

<form action="../apply"
method="post"
enctype="multipart/form-data"
style="margin-top:15px;">

<input type="hidden"
name="jobId"
value="<%= jobId %>">

<label style="
color:white;
font-size:15px;
margin-bottom:6px;
display:block;
">
Upload Resume (PDF/DOC)
</label>

<input type="file"
name="resume"
accept=".pdf,.doc,.docx"
required
style="
color:white;
margin-bottom:10px;
display:block;
">

<button type="submit"
class="action-btn"
style="border:none;cursor:pointer;">
Apply
</button>

</form>

<%
}
%>

</div>

<%
}

}

}catch(Exception e){
e.printStackTrace();
}
%>

</div>

<!-- PAGINATION -->

<%
// RECALCULATE FOR PAGINATION DISPLAY

String sqlCount =
"select jobs.id, jobs.skills " +
"from jobs " +
"inner join company " +
"on jobs.company_id = company.id " +
"where 1=1";

if(!searchTitle.equals("")){
    sqlCount +=
    " and jobs.title like '%" +
    searchTitle + "%'";
}

if(!searchLocation.equals("")){
    sqlCount +=
    " and jobs.location like '%" +
    searchLocation + "%'";
}

try{

Connection conn2 =
DBConnect.getConn();

PreparedStatement psCount =
conn2.prepareStatement(sqlCount);

ResultSet rsCount =
psCount.executeQuery();

String userSkills2 =
(String)session.getAttribute("skills");

if(userSkills2 == null) userSkills2 = "";

userSkills2 =
userSkills2.toLowerCase();

String[] skillArr2 =
userSkills2.split(",");

int matchCount = 0;

while(rsCount.next()){

    String js =
    rsCount.getString("skills");

    if(js == null) js = "";
    js = js.toLowerCase();

    for(String s : skillArr2){
        s = s.trim();
        if(!s.equals("") &&
        js.contains(s)){
            matchCount++;
            break;
        }
    }

}

int totalPagesNav =
(int)Math.ceil(
(double)matchCount / jobsPerPage
);

if(totalPagesNav > 1){

// BUILD QUERY PARAMS
String queryParams = "";

if(!searchTitle.equals("")){
    queryParams +=
    "&search=" + searchTitle;
}

if(!searchLocation.equals("")){
    queryParams +=
    "&location=" + searchLocation;
}

if(!minSalaryStr.equals("")){
    queryParams +=
    "&minSalary=" + minSalaryStr;
}

if(!maxSalaryStr.equals("")){
    queryParams +=
    "&maxSalary=" + maxSalaryStr;
}

%>

<div style="
display:flex;
justify-content:center;
align-items:center;
gap:10px;
padding:20px 0 40px 0;
flex-wrap:wrap;
">

<%

for(int p = 1;
p <= totalPagesNav; p++){

String btnBg =
(p == currentPage)
? "linear-gradient(45deg,#0099ff,#005eff)"
: "rgba(255,255,255,0.1)";

String btnBorder =
(p == currentPage)
? "none"
: "1px solid rgba(255,255,255,0.2)";

%>

<a href="home.jsp?page=<%= p %><%= queryParams %>"
style="
display:inline-block;
padding:10px 20px;
background:<%= btnBg %>;
color:white;
border-radius:10px;
text-decoration:none;
font-weight:700;
font-size:15px;
border:<%= btnBorder %>;
box-shadow:0 4px 12px rgba(0,0,0,0.3);
transition:0.3s;
"
onmouseover="this.style.transform='translateY(-2px)'"
onmouseout="this.style.transform='translateY(0)'">
<%= p %>
</a>

<%
}
%>

</div>

<%
}

}catch(Exception e){
e.printStackTrace();
}
%>

</body>
</html>