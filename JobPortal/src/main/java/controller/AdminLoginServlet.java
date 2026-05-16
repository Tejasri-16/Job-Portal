package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.AdminDAO;

@WebServlet("/AdminLoginServlet")
public class AdminLoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = req.getParameter("email");
        String password = req.getParameter("password");

        AdminDAO dao = new AdminDAO();

        if (dao.login(email, password)) {

            HttpSession session = req.getSession();

            // ✅ FIX: store admin role + email
            session.setAttribute("adminEmail", email);
            session.setAttribute("role", "admin");

            res.sendRedirect("admindashboard.jsp?msg=login_success");

        } else {
            res.sendRedirect("adminlogin.jsp?msg=invalid");
        }
    }
}