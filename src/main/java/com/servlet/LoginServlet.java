package com.servlet;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String email=req.getParameter("email");
String password=req.getParameter("password");

try {

Connection conn=DBConnect.getConn();

String sql=
"select * from users where email=? and password=?";

PreparedStatement ps=
conn.prepareStatement(sql);

ps.setString(1,email);
ps.setString(2,password);

ResultSet rs=ps.executeQuery();

if(rs.next()){

	HttpSession session=req.getSession();

	session.setAttribute("email",email);
	session.setAttribute("user",rs.getString("name"));
	session.setAttribute("skills",rs.getString("skills"));
	session.setAttribute("uid",rs.getInt("id"));

	resp.sendRedirect("user/home.jsp");

}else{

	HttpSession session=req.getSession();

	session.setAttribute(
	"errorMsg",
	"Wrong Email or Password"
	);

	resp.sendRedirect("login.jsp");

}

} catch(Exception e){
e.printStackTrace();
}

}
}