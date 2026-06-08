package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/updateJob")
public class UpdateJobServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

int id=
Integer.parseInt(req.getParameter("id"));

String title=req.getParameter("title");
String description=req.getParameter("description");
String skills=req.getParameter("skills");
String salary=req.getParameter("salary");
String location=req.getParameter("location");

try {

Connection conn=
DBConnect.getConn();

String sql=
"update jobs set title=?,description=?,skills=?,salary=?,location=? where id=?";

PreparedStatement ps=
conn.prepareStatement(sql);

ps.setString(1,title);
ps.setString(2,description);
ps.setString(3,skills);
ps.setString(4,salary);
ps.setString(5,location);
ps.setInt(6,id);

int i=
ps.executeUpdate();

if(i>0){

resp.sendRedirect("company/view_jobs.jsp");

}

} catch(Exception e){
e.printStackTrace();
}

}
}