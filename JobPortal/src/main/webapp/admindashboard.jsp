<%@ page import="java.util.*, model.Job, dao.JobDAO, dao.UserDAO, dao.ApplicationDAO" %>

<%
String role = (String) session.getAttribute("role");

// ✅ SECURITY CHECK
if (role == null || !role.equals("admin")) {
    response.sendRedirect("adminlogin.jsp");
    return;
}

// ✅ MESSAGE
String msg = request.getParameter("msg");

// ✅ COUNTS
UserDAO userDao = new UserDAO();
JobDAO jobDao = new JobDAO();
ApplicationDAO appDao = new ApplicationDAO();

int userCount = userDao.getUserCount();
int jobCount = jobDao.getJobCount();
int appCount = appDao.getApplicationCount();

// ✅ JOB LIST
List<Job> jobs = jobDao.getAllJobs();
%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>

<style>
body {
    font-family: Arial;
    text-align: center;
    background: #f4f6f9;
}

.card-container {
    display: flex;
    justify-content: center;
    gap: 30px;
    margin: 30px;
}

.card {
    padding: 20px;
    border-radius: 10px;
    color: white;
    width: 200px;
}

.blue { background: #3498db; }
.green { background: #2ecc71; }
.orange { background: #e67e22; }

table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
}

th, td {
    padding: 10px;
    border: 1px solid #ccc;
}

th {
    background: #34495e;
    color: white;
}

.btn {
    padding: 5px 10px;
    text-decoration: none;
    color: white;
    border-radius: 5px;
}

.delete { background: red; }
.edit { background: green; }
</style>

</head>

<body>

<h2>Admin Dashboard</h2>

<!-- ✅ MESSAGES -->
<% if ("login_success".equals(msg)) { %>
    <p style="color:green;">Login Successful</p>
<% } %>

<% if ("job_added".equals(msg)) { %>
    <p style="color:green;">Job Added Successfully</p>
<% } %>

<% if ("deleted".equals(msg)) { %>
    <p style="color:red;">Job Deleted</p>
<% } %>

<% if ("updated".equals(msg)) { %>
    <p style="color:blue;">Job Updated</p>
<% } %>

<!-- ✅ DASHBOARD CARDS -->
<div class="card-container">

    <div class="card blue">
        <h3>Total Users</h3>
        <h2><%= userCount %></h2>
    </div>

    <div class="card green">
        <h3>Total Jobs</h3>
        <h2><%= jobCount %></h2>
    </div>

    <div class="card orange">
        <h3>Total Applications</h3>
        <h2><%= appCount %></h2>
    </div>

</div>

<!-- ✅ ACTION LINKS -->
<div style="margin-bottom:20px;">
    <a href="addjob.jsp">➕ Add Job</a> |
    <a href="viewapplications.jsp">📄 View Applications</a> |
    <a href="logout">🚪 Logout</a>
</div>

<!-- ✅ JOB TABLE -->
<table>

<tr>
    <th>ID</th>
    <th>Title</th>
    <th>Description</th>
    <th>Role</th>
    <th>Salary</th>
    <th>Actions</th>
</tr>

<%
for (Job j : jobs) {
%>

<tr>
    <td><%= j.getId() %></td>
    <td><%= j.getTitle() %></td>
    <td><%= j.getDescription() %></td>
    <td><%= j.getRole() %></td>
    <td><%= j.getSalary() %></td>

    <td>
        <a class="btn edit" href="editjob.jsp?id=<%= j.getId() %>">Edit</a>
        <a class="btn delete" href="DeleteJobServlet?id=<%= j.getId() %>">Delete</a>
    </td>
</tr>

<%
}
%>

</table>

</body>
</html>