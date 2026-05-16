package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import dao.JobDAO;
import model.Job;


public class UpdateJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String role = request.getParameter("role");
        String salary = request.getParameter("salary");

        Job job = new Job();
        job.setId(id);
        job.setTitle(title);
        job.setDescription(description);
        job.setRole(role);
        job.setSalary(salary);

        JobDAO dao = new JobDAO();
        dao.updateJob(job);

        response.sendRedirect("admindashboard.jsp?msg=updated");
    }
}