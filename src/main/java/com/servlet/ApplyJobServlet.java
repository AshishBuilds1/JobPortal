package com.servlet;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import com.db.DBConnect;

@WebServlet("/apply")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,
    maxFileSize = 1024 * 1024 * 5,
    maxRequestSize = 1024 * 1024 * 10
)
public class ApplyJobServlet extends HttpServlet {

protected void doPost(HttpServletRequest req,
HttpServletResponse resp)
throws ServletException, IOException {

    String jobId =
    req.getParameter("jobId");

    HttpSession session =
    req.getSession();

    String email =
    (String)session.getAttribute("email");

    try {

        Connection conn =
        DBConnect.getConn();

        // DUPLICATE CHECK
        PreparedStatement psCheck =
        conn.prepareStatement(
        "select * from applications " +
        "where job_id=? and user_email=?"
        );

        psCheck.setInt(1,
        Integer.parseInt(jobId));

        psCheck.setString(2, email);

        ResultSet rsCheck =
        psCheck.executeQuery();

        if(rsCheck.next()){

            // ALREADY APPLIED
            session.setAttribute(
            "msg",
            "Already Applied"
            );

            resp.sendRedirect(
            "user/home.jsp"
            );

            return;

        }

        // RESUME FILE
        Part resumePart =
        req.getPart("resume");

        String fileName =
        email + "_" + jobId + "_" +
        resumePart.getSubmittedFileName();

        String uploadDir =
        getServletContext()
        .getRealPath("/resumes");

        File dir = new File(uploadDir);

        if(!dir.exists()){
            dir.mkdirs();
        }

        resumePart.write(
        uploadDir + File.separator + fileName
        );

        // INSERT APPLICATION
        String sql =
        "insert into applications" +
        "(job_id,user_email,status,resume)" +
        " values(?,?,?,?)";

        PreparedStatement ps =
        conn.prepareStatement(sql);

        ps.setString(1, jobId);
        ps.setString(2, email);
        ps.setString(3, "Pending");
        ps.setString(4, fileName);

        int i = ps.executeUpdate();

        if(i > 0){

            session.setAttribute(
            "msg",
            "Applied Successfully"
            );

        }else{

            session.setAttribute(
            "msg",
            "Something Went Wrong"
            );

        }

        resp.sendRedirect(
        "user/home.jsp"
        );

    }catch(Exception e){

        e.printStackTrace();

        session.setAttribute(
        "msg",
        "Something Went Wrong"
        );

        resp.sendRedirect(
        "user/home.jsp"
        );

    }

}

}