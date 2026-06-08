package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.db.DBConnect;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

	protected void doPost(HttpServletRequest req,
	HttpServletResponse resp)
	throws ServletException, IOException {

		System.out.println("Servlet Running");

		String name=req.getParameter("name");

		String email=req.getParameter("email");

		String password=req.getParameter("password");

		String qualification=
		req.getParameter("qualification");

		String skills=
		req.getParameter("skills");

		try {

			Connection conn=
			DBConnect.getConn();

			System.out.println("DB Connected");

			String sql=
			"insert into users(name,email,password,qualification,skills) values(?,?,?,?,?)";

			PreparedStatement ps=
			conn.prepareStatement(sql);

			ps.setString(1,name);
			ps.setString(2,email);
			ps.setString(3,password);
			ps.setString(4,qualification);
			ps.setString(5,skills);

			int i=
			ps.executeUpdate();

			System.out.println(i);

			if(i>0){

				System.out.println("Success");

				resp.sendRedirect(
				req.getContextPath()
				+"/login.jsp"
				);

			}else{

				System.out.println("Failed");

			}

		} catch(Exception e){

			e.printStackTrace();

		}

	}
}