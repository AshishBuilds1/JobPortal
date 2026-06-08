package com.servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/adminLogin")
public class AdminLoginServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String username=
req.getParameter("username");

String password=
req.getParameter("password");

if(username.equals("admin")
&& password.equals("admin123")){

HttpSession session=
req.getSession();

session.setAttribute("admin", "admin");

resp.sendRedirect("admin/admin_home.jsp");

}else{

resp.sendRedirect("admin/admin_login.jsp");

}

}
}