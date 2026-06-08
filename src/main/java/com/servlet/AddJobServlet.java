package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/addJob")
public class AddJobServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String title=req.getParameter("title");
String description=req.getParameter("description");
String skills=req.getParameter("skills");
String salary=req.getParameter("salary");
String location=req.getParameter("location");

HttpSession session=req.getSession();

int companyId=
(Integer)session.getAttribute("cid");

try {

Connection conn=DBConnect.getConn();

String sql=
"insert into jobs(title,description,skills,salary,location,company_id) values(?,?,?,?,?,?)";

PreparedStatement ps=
conn.prepareStatement(sql);

ps.setString(1,title);
ps.setString(2,description);
ps.setString(3,skills);
ps.setString(4,salary);
ps.setString(5,location);
ps.setInt(6,companyId);

int i=ps.executeUpdate();

if(i>0){

resp.sendRedirect("company/company_home.jsp");

}

} catch(Exception e){
e.printStackTrace();
}

}
}