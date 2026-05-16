package controller;

import java.io.File;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import util.EmailUtil;

@MultipartConfig
@WebServlet("/ApplyJobServlet")   // ✅ ONLY mapping (no web.xml)
public class ApplyJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // ✅ Get logged-in email
        String email = (String) request.getSession().getAttribute("userEmail");

        String jobTitle = request.getParameter("jobTitle");

        Part filePart = request.getPart("resume");
        String fileName = filePart.getSubmittedFileName();

        // ✅ Save file
        String uploadPath = getServletContext().getRealPath("") + File.separator + "resumes";

        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            uploadDir.mkdir();
        }

        filePart.write(uploadPath + File.separator + fileName);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/job_portal", "root", "Tejasri@16");

            PreparedStatement ps = con.prepareStatement(
                    "INSERT INTO applications(email, job_title, resume) VALUES(?,?,?)");

            ps.setString(1, email);
            ps.setString(2, jobTitle);
            ps.setString(3, fileName);

            int i = ps.executeUpdate();

            if (i > 0) {

                // ✅ SEND EMAIL
                EmailUtil.sendEmail(email);

                // ✅ Redirect with message
                response.sendRedirect("applyjob.jsp?msg=applied");

            } else {
                response.getWriter().println("Insert failed");
            }

            con.close();

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}