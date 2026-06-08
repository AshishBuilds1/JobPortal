package com.servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/sendInterview")
public class SendInterviewServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

String appId =
req.getParameter("appId");

String userEmail =
req.getParameter("userEmail");

String interviewMsg =
req.getParameter("interviewMsg");

HttpSession session =
req.getSession();

try {

    Connection conn =
    DBConnect.getConn();

    String sql =
    "update applications set " +
    "status='Shortlisted', " +
    "interview_msg=? " +
    "where id=?";

    PreparedStatement ps =
    conn.prepareStatement(sql);

    ps.setString(1, interviewMsg);
    ps.setInt(2, Integer.parseInt(appId));

    int i = ps.executeUpdate();

    if(i > 0){

        session.setAttribute(
        "companyMsg",
        "Interview Call Sent to " + userEmail
        );

    }else{

        session.setAttribute(
        "companyMsg",
        "Something Went Wrong"
        );

    }

    resp.sendRedirect(
    "company/view_applications.jsp"
    );

}catch(Exception e){

    e.printStackTrace();

    session.setAttribute(
    "companyMsg",
    "Something Went Wrong"
    );

    resp.sendRedirect(
    "company/view_applications.jsp"
    );

}

}
}