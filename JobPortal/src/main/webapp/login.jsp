<%@ page contentType="text/html;charset=UTF-8" %>

<%
String msg = request.getParameter("msg");
%>

<!DOCTYPE html>
<html>
<head>
<title>Login</title>

<style>
body {
    margin: 0;
    padding: 0;
    font-family: Arial;
    background: #f0f2f5;

    display: flex;
    justify-content: center;
    align-items: center;
    height: 100vh;
}

.container {
    background: white;
    padding: 30px;
    border-radius: 10px;
    width: 300px;
    box-shadow: 0px 0px 10px rgba(0,0,0,0.2);
    text-align: center;
}

input {
    width: 90%;
    padding: 10px;
    margin: 10px 0;
}

button {
    width: 100%;
    padding: 10px;
    background: #3498db;
    color: white;
    border: none;
    cursor: pointer;
}

button:hover {
    background: #2980b9;
}

.success {
    color: green;
    margin-bottom: 10px;
}

.error {
    color: red;
    margin-bottom: 10px;
}
</style>
</head>

<body>

<div class="container">

<h2>Login</h2>

<!-- ✅ MESSAGE SECTION -->
<%
if ("register_success".equals(msg)) {
%>
    <p class="success">Registration Successful</p>
<%
} else if ("Invalid Credentials".equals(msg)) {
%>
    <p class="error">Invalid Email or Password</p>
<%
}
%>

<form action="LoginServlet" method="post">

    <input type="email" name="email" placeholder="Enter Email" required>

    <input type="password" name="password" placeholder="Enter Password" required>

    <button type="submit">Login</button>

</form>

<br>

<a href="register.jsp">Create Account</a>

</div>

</body>
</html>