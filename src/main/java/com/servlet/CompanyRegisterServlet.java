package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/companyRegister")
public class CompanyRegisterServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

System.out.println("Company Register Running");

String companyName=
req.getParameter("companyName");

String email=
req.getParameter("email");

String password=
req.getParameter("password");

String location=
req.getParameter("location");

try {

Connection conn=
DBConnect.getConn();

String sql=
"insert into company(company_name,email,password,location) values(?,?,?,?)";

PreparedStatement ps=
conn.prepareStatement(sql);

ps.setString(1, companyName);
ps.setString(2, email);
ps.setString(3, password);
ps.setString(4, location);

int i=
ps.executeUpdate();

System.out.println(i);

if(i>0){

System.out.println("Company Registered");

resp.sendRedirect(
req.getContextPath()
+"/company/company_login.jsp"
);

}else{

System.out.println("Failed");

}

} catch(Exception e){

e.printStackTrace();

}

}
}