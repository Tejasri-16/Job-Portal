<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
    <title>Applications</title>
    <link rel="stylesheet" href="style.css">
</head>
<body>

<div class="container">
    <div class="card">

        <h2>All Job Applications</h2>

        <table>
            <tr>
                <th>ID</th>
                <th>User Email</th>
                <th>Job Title</th>
                <th>Resume</th>
            </tr>

            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/job_portal", "root", "Tejasri@16");

                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM applications");

                    while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("email") %></td>
                <td><%= rs.getString("job_title") %></td>
                <td>
                    <a class="btn" href="resumes/<%= rs.getString("resume") %>" target="_blank">
                        View Resume
                    </a>
                </td>
            </tr>

            <%
                    }
                    con.close();
                } catch (Exception e) {
                    out.println(e);
                }
            %>

        </table>

        <a href="dashboard.jsp" class="back-btn">Back to Dashboard</a>

    </div>
</div>

</body>
</html>