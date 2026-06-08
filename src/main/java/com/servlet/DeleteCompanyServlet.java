package com.servlet;

import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/deleteCompany")
public class DeleteCompanyServlet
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

    // DELETE COMPANY KI JOBS KI
    // APPLICATIONS PEHLE
    PreparedStatement ps1 =
    conn.prepareStatement(
    "delete from applications " +
    "where job_id in " +
    "(select id from jobs " +
    "where company_id=?)"
    );
    ps1.setInt(1, id);
    ps1.executeUpdate();

    // DELETE COMPANY KI JOBS
    PreparedStatement ps2 =
    conn.prepareStatement(
    "delete from jobs " +
    "where company_id=?"
    );
    ps2.setInt(1, id);
    ps2.executeUpdate();

    // DELETE COMPANY
    PreparedStatement ps3 =
    conn.prepareStatement(
    "delete from company where id=?"
    );
    ps3.setInt(1, id);
    int i = ps3.executeUpdate();

    if(i > 0){
        resp.sendRedirect(
        "admin/view_companies.jsp"
        );
    }

}catch(Exception e){
    e.printStackTrace();
}

}
}