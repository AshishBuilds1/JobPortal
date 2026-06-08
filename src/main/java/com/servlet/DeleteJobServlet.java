package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/deleteJob")
public class DeleteJobServlet
extends HttpServlet {

protected void doGet(
HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

int id =
Integer.parseInt(
req.getParameter("id")
);

try {

    Connection conn =
    DBConnect.getConn();

    // DELETE APPLICATIONS FIRST
    PreparedStatement ps1 =
    conn.prepareStatement(
    "delete from applications " +
    "where job_id=?"
    );
    ps1.setInt(1, id);
    ps1.executeUpdate();

    // DELETE JOB
    PreparedStatement ps2 =
    conn.prepareStatement(
    "delete from jobs where id=?"
    );
    ps2.setInt(1, id);
    int i = ps2.executeUpdate();

    if(i > 0){
        resp.sendRedirect(
        "admin/view_all_jobs.jsp"
        );
    }

}catch(Exception e){
    e.printStackTrace();
}

}
}