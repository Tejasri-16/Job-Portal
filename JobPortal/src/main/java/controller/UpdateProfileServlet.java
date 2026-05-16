package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.UserDAO;
import model.User;


public class UpdateProfileServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse res)
            throws ServletException, IOException {

        String email = (String) req.getSession().getAttribute("userEmail");

        String name = req.getParameter("name");
        String phone = req.getParameter("phone");
        String skills = req.getParameter("skills");

        User user = new User();
        user.setEmail(email);
        user.setName(name);
        user.setPhone(phone);
        user.setSkills(skills);

        UserDAO dao = new UserDAO();
        dao.updateProfile(user);

        res.sendRedirect("dashboard.jsp?msg=profile_updated");
    }
}