<%@ page import="java.sql.*" %>

<%
int id = Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/job_portal","root","Tejasri@16");

PreparedStatement ps = con.prepareStatement("SELECT * FROM jobs WHERE id=?");
ps.setInt(1, id);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<html>
<body>

<h2>Edit Job</h2>

<form action="UpdateJobServlet" method="post">
    <input type="hidden" name="id" value="<%= id %>">

    Title: <input type="text" name="title" value="<%= rs.getString("title") %>"><br><br>
    Description: <input type="text" name="description" value="<%= rs.getString("description") %>"><br><br>
    Role: <input type="text" name="role" value="<%= rs.getString("role") %>"><br><br>
    Salary: <input type="text" name="salary" value="<%= rs.getString("salary") %>"><br><br>

    <button type="submit">Update</button>
</form>

</body>
</html>