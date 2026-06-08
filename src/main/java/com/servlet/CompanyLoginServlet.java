package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/companyLogin")
public class CompanyLoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String email=req.getParameter("email");
String password=req.getParameter("password");

try {

Connection conn=DBConnect.getConn();

String sql=
"select * from company where email=? and password=?";

PreparedStatement ps=
conn.prepareStatement(sql);

ps.setString(1,email);
ps.setString(2,password);

ResultSet rs=ps.executeQuery();

if(rs.next()){

	HttpSession session=req.getSession();

	session.setAttribute("company",
	rs.getString("company_name"));

	session.setAttribute("cid",
	rs.getInt("id"));

	resp.sendRedirect("company/company_home.jsp");

}else{

	HttpSession session=req.getSession();

	session.setAttribute(
	"errorMsg",
	"Wrong Email or Password"
	);

	resp.sendRedirect("company/company_login.jsp");

}

} catch(Exception e){
e.printStackTrace();
}

}
}