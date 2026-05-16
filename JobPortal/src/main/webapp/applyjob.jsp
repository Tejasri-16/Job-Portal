<!DOCTYPE html>
<html>
<head>
    <title>Apply Job</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="navbar">Apply Job</div>

<div class="container">
    <div class="apply-container">

        <h2>Apply Job</h2>

        <%
        String msg = request.getParameter("msg");
        if("applied".equals(msg)){
        %>
            <p style="color:green;"> Job Applied Successfully & Email Sent!</p>
        <%
        }
        %>

        <form action="ApplyJobServlet" method="post" enctype="multipart/form-data">

            <input type="text" name="jobTitle" placeholder="Enter Job Title" required><br><br>

            <input type="file" name="resume" required><br><br>

            <input type="submit" value="Apply">

        </form>

    </div>
</div>

</body>
</html>