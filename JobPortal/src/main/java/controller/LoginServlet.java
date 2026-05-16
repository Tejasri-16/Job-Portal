package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.UserDAO;
import model.User;


public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.login(email, password);

        if (user != null) {

        	HttpSession session = request.getSession();
        	session.setAttribute("userEmail", user.getEmail());
            // ✅ optional (if you use user object anywhere)
            session.setAttribute("user", user);

            response.sendRedirect("dashboard.jsp?msg=login_success");

        } else {
            response.sendRedirect("login.jsp?msg=invalid");
        }
    }
}