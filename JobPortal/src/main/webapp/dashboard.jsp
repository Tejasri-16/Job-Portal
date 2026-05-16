<!DOCTYPE html>
<html>
<head>
    <title>Dashboard</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<div class="navbar">
    Job Portal Dashboard
</div>

<div class="container">

    <div class="card">
        <h2>Welcome <%= session.getAttribute("userEmail") %></h2>
    </div>

    <div class="card">
        <h3>Actions</h3>

        <div class="actions">
            <a href="addjob.jsp" class="btn">Add Job</a>
            <a href="applyjob.jsp" class="btn">Apply Job</a>
            <a href="viewjobs.jsp" class="btn">View Jobs</a>
            <a href="viewapplications.jsp" class="btn">View Applications</a>
            <a href="logout.jsp" class="btn logout">Logout</a>
        </div>
    </div>

</div>

</body>
</html>