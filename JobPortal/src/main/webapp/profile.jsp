<%@ page import="java.sql.*" %>

<%
String email = (String) session.getAttribute("userEmail");

Class.forName("com.mysql.cj.jdbc.Driver");
Connection con = DriverManager.getConnection(
"jdbc:mysql://localhost:3306/job_portal","root","Tejasri@16");

PreparedStatement ps = con.prepareStatement("SELECT * FROM users WHERE email=?");
ps.setString(1, email);

ResultSet rs = ps.executeQuery();
rs.next();
%>

<!DOCTYPE html>
<html>
<head>
<title>Profile</title>
</head>

<body style="text-align:center; margin-top:50px;">

<h2>My Profile</h2>

<form action="UpdateProfileServlet" method="post">

Name: <input type="text" name="name" value="<%= rs.getString("name") %>"><br><br>

Phone: <input type="text" name="phone" value="<%= rs.getString("phone") %>"><br><br>

Skills: <input type="text" name="skills" value="<%= rs.getString("skills") %>"><br><br>

<button type="submit">Update Profile</button>

</form>

<br>
<a href="dashboard.jsp">Back to Dashboard</a>

</body>
</html>