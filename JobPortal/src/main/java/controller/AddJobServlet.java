package controller;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.http.*;

public class AddJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String role = request.getParameter("role");
        String salary = request.getParameter("salary");

        System.out.println("Title: " + title);
        System.out.println("Description: " + description);
        System.out.println("Role: " + role);
        System.out.println("Salary: " + salary);

        response.sendRedirect("dashboard.jsp");
    }
}