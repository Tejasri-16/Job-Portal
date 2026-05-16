<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>View Jobs</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            background: #dce7f1;
            margin: 0;
        }

        /* CONTAINER */
        .container {
            width: 80%;
            margin: 40px auto;
        }

        /* CARD */
        .card {
            background: #fff;
            padding: 25px;
            border-radius: 10px;
            box-shadow: 0px 3px 12px rgba(0,0,0,0.2);
        }

        /* TITLE */
        .card h2 {
            text-align: center;
            margin-bottom: 20px;
        }

        /* TABLE */
        table {
            width: 100%;
            border-collapse: collapse;
        }

        /* HEADER */
        th {
            background: #3b82b1;
            color: white;
            padding: 12px;
        }

        /* DATA */
        td {
            padding: 10px;
            text-align: center;
            border-bottom: 1px solid #ccc;
        }

        /* HOVER */
        tr:hover {
            background: #f2f7fb;
        }

        /* BUTTON */
        .btn {
            background: #3b82b1;
            color: white;
            padding: 6px 12px;
            border-radius: 5px;
            text-decoration: none;
        }

        .btn:hover {
            background: #2f6d96;
        }

        /* BACK BUTTON */
        .back {
            display: block;
            text-align: center;
            margin-top: 20px;
            background: #3b82b1;
            padding: 10px;
            color: white;
            text-decoration: none;
            border-radius: 5px;
        }

        .back:hover {
            background: #2f6d96;
        }
    </style>

</head>
<body>

<div class="container">
    <div class="card">

        <h2>All Jobs</h2>

        <table>
            <tr>
                <th>ID</th>
                <th>Title</th>
                <th>Description</th>
                <th>Role</th>
                <th>Salary</th>
                <th>Apply</th>
            </tr>

            <%
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");

                    Connection con = DriverManager.getConnection(
                        "jdbc:mysql://localhost:3306/job_portal", "root", "Tejasri@16");

                    Statement st = con.createStatement();
                    ResultSet rs = st.executeQuery("SELECT * FROM jobs");

                    while (rs.next()) {
            %>

            <tr>
                <td><%= rs.getInt("id") %></td>
                <td><%= rs.getString("title") %></td>
                <td><%= rs.getString("description") %></td>
                <td><%= rs.getString("role") %></td>
                <td><%= rs.getString("salary") %></td>

                <td>
                    <a class="btn"
                       href="applyjob.jsp?title=<%= rs.getString("title") %>">
                        Apply
                    </a>
                </td>
            </tr>

            <%
                    }
                    con.close();
                } catch (Exception e) {
                    e.printStackTrace();
                }
            %>

        </table>

        <a href="dashboard.jsp" class="back">Back to Dashboard</a>

    </div>
</div>

</body>
</html>